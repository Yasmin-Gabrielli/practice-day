'use strict';

/**
 * PracticeDay — Service Worker
 *
 * Estratégias:
 * - Navegação: rede primeiro, com página em cache como fallback e offline.html no final.
 * - CSS/JS/fontes: cache primeiro com atualização em segundo plano.
 * - Imagens: cache primeiro com limite de entradas.
 * - CDN do Bootstrap/Bootstrap Icons: cache em segundo plano para funcionar offline.
 *
 * As páginas autenticadas ficam em um cache separado, apagado no logout.
 */

const VERSION = '2026.12.11.3';
const CACHE_PREFIX = 'practice-day-';
const STATIC_CACHE = `${CACHE_PREFIX}static-${VERSION}`;
const PAGES_CACHE = `${CACHE_PREFIX}pages-${VERSION}`;
const RUNTIME_CACHE = `${CACHE_PREFIX}runtime-${VERSION}`;
const MAX_PAGES = 30;
const MAX_RUNTIME = 80;

const OFFLINE_URL = new URL('./offline.html', self.location).href;
const CDN_HOSTS = new Set(['cdn.jsdelivr.net']);

const CORE_ASSETS = [
  './offline.html',
  './manifest.webmanifest',
  './icons/app-icon.svg',
  './icons/icon-192.png',
  './icons/icon-512.png',
  './icons/icon-maskable-192.png',
  './icons/icon-maskable-512.png',
  './icons/apple-touch-icon.png',
  './icons/favicon-32.png',
  '../assets/css/app.css',
  '../assets/css/theme.css',
  '../assets/css/file-viewer.css',
  '../assets/css/pwa.css',
  '../assets/js/app.js',
  '../assets/js/global-search.js',
  '../assets/js/pwa.js',
  '../assets/js/book-covers.js',
  '../assets/js/pomodoro-timer.js',
  '../assets/js/file-viewer.js',
  '../assets/js/file-epub-reader.js',
  '../assets/js/camera-capture.js',
  '../assets/js/vendor/pdf.min.js',
  '../assets/js/vendor/pdf.worker.min.js',
  '../assets/js/vendor/jszip.min.js',
  '../assets/js/vendor/epub.min.js',
  '../assets/images/logos-practice-day/logo-practice-day.svg',
  '../assets/images/logos-practice-day/logo-practice-day.ico'
];

const CDN_ASSETS = [
  'https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css',
  'https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js',
  'https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css',
  'https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/fonts/bootstrap-icons.woff2',
  'https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/fonts/bootstrap-icons.woff'
];

const OFFLINE_FALLBACK_HTML = `<!doctype html>
<html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#2563eb"><title>Sem conexão | PracticeDay</title>
<style>body{margin:0;min-height:100vh;display:grid;place-items:center;background:#f6f8fb;color:#1e293b;font:18px/1.6 system-ui,-apple-system,"Segoe UI",Arial,sans-serif;padding:24px}main{max-width:560px;background:#fff;border:1px solid #dbe3ee;border-radius:20px;padding:36px;text-align:center;box-shadow:0 20px 60px rgba(15,23,42,.14)}h1{font-size:1.8rem;margin:0 0 12px}p{color:#55657a;margin:0 0 16px}button,a{display:inline-flex;align-items:center;justify-content:center;min-height:46px;padding:10px 18px;margin:4px;border-radius:10px;border:0;font:inherit;font-weight:700;text-decoration:none;cursor:pointer}button{background:#2563eb;color:#fff}a{background:#eef2ff;color:#1e40af}</style>
</head><body><main><h1>Você está sem conexão</h1><p>Verifique sua internet e tente novamente. As páginas já visitadas podem continuar disponíveis.</p><button onclick="location.reload()">Tentar novamente</button><a href="javascript:history.back()">Voltar</a></main></body></html>`;

self.addEventListener('install', (event) => {
  event.waitUntil((async () => {
    await precache();
    if (!self.registration.active) {
      await self.skipWaiting();
    }
  })());
});

self.addEventListener('activate', (event) => {
  event.waitUntil((async () => {
    const keep = new Set([STATIC_CACHE, PAGES_CACHE, RUNTIME_CACHE]);
    const keys = await caches.keys();
    await Promise.all(
      keys
        .filter((key) => key.startsWith(CACHE_PREFIX) && !keep.has(key))
        .map((key) => caches.delete(key))
    );
    await self.clients.claim();
  })());
});

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET') return;
  if (request.headers.has('range')) return;

  let url;
  try {
    url = new URL(request.url);
  } catch (_) {
    return;
  }

  if (url.origin === self.location.origin) {
    if (isDynamicRequest(url, request)) return;

    if (request.mode === 'navigate') {
      event.respondWith(networkFirstNavigation(request));
      return;
    }

    if (isStaticAsset(url)) {
      event.respondWith(staleWhileRevalidate(event, request, STATIC_CACHE, 120));
      return;
    }

    if (request.destination === 'image' || request.destination === 'font') {
      event.respondWith(cacheFirst(event, request, RUNTIME_CACHE, MAX_RUNTIME));
      return;
    }

    return;
  }

  if (CDN_HOSTS.has(url.hostname) && ['style', 'script', 'font', 'image'].includes(request.destination)) {
    event.respondWith(staleWhileRevalidate(event, request, STATIC_CACHE, 120));
  }
});

self.addEventListener('message', (event) => {
  const data = event.data || {};

  if (data.type === 'SKIP_WAITING') {
    event.waitUntil(self.skipWaiting());
    return;
  }

  if (data.type === 'CLEAR_PRIVATE_CACHES') {
    event.waitUntil((async () => {
      await Promise.all([caches.delete(PAGES_CACHE), caches.delete(RUNTIME_CACHE)]);
      if (event.ports && event.ports[0]) {
        event.ports[0].postMessage({ ok: true });
      }
    })());
    return;
  }

  if (data.type === 'WARM_ROUTES' && Array.isArray(data.urls)) {
    event.waitUntil(warmRoutes(data.urls));
    return;
  }

  if (data.type === 'GET_VERSION' && event.ports && event.ports[0]) {
    event.ports[0].postMessage({ version: VERSION });
  }
});

self.addEventListener('push', (event) => {
  let payload = {};
  try {
    payload = event.data ? event.data.json() : {};
  } catch (_) {
    payload = { body: event.data ? event.data.text() : '' };
  }

  const title = payload.title || 'PracticeDay';
  const options = {
    body: payload.body || 'Você tem uma novidade no PracticeDay.',
    icon: new URL('./icons/icon-192.png', self.location).href,
    badge: new URL('./icons/favicon-32.png', self.location).href,
    data: { url: payload.url || './' },
    tag: payload.tag || 'practice-day',
    renotify: false
  };

  event.waitUntil(self.registration.showNotification(title, options));
});

self.addEventListener('notificationclick', (event) => {
  event.notification.close();
  const target = new URL(event.notification.data && event.notification.data.url ? event.notification.data.url : './', self.location).href;

  event.waitUntil((async () => {
    const windows = await self.clients.matchAll({ type: 'window', includeUncontrolled: true });
    for (const client of windows) {
      if (client.url === target && 'focus' in client) {
        return client.focus();
      }
    }
    if (self.clients.openWindow) {
      return self.clients.openWindow(target);
    }
  })());
});

/**
 * Guarda no cache as paginas principais ja autenticadas (dashboard, Pomodoro,
 * planner etc.) para que continuem acessiveis mesmo sem conexao, mesmo que o
 * usuario ainda nao as tenha aberto depois de instalar o aplicativo.
 */
async function warmRoutes(urls) {
  const cache = await caches.open(PAGES_CACHE);

  await Promise.allSettled(urls.map(async (path) => {
    let absolute;
    try {
      absolute = new URL(String(path), self.location).href;
    } catch (_) {
      return;
    }

    try {
      if (await cache.match(absolute)) return;

      const request = new Request(absolute, {
        credentials: 'same-origin',
        redirect: 'follow'
      });
      const response = await fetchWithTimeout(request, 12000);

      if (shouldCachePage(request, response)) {
        await cache.put(request, response.clone());
      }
    } catch (_) {}
  }));

  await trimCache(PAGES_CACHE, MAX_PAGES);
}

async function precache() {
  const cache = await caches.open(STATIC_CACHE);

  await Promise.allSettled(CORE_ASSETS.map(async (path) => {
    const url = new URL(path, self.location).href;
    try {
      const response = await fetchWithTimeout(url, 12000);
      if (response && response.ok) {
        await cache.put(url, response);
      }
    } catch (_) {}
  }));

  await Promise.allSettled(CDN_ASSETS.map(async (url) => {
    try {
      const response = await fetchWithTimeout(url, 8000);
      if (response && (response.ok || response.type === 'opaque')) {
        await cache.put(url, response);
      }
    } catch (_) {}
  }));
}

async function fetchWithTimeout(input, timeout) {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), timeout);
  try {
    return await fetch(input, { signal: controller.signal });
  } finally {
    clearTimeout(timer);
  }
}

function isDynamicRequest(url, request) {
  const path = url.pathname;
  if (path.endsWith('/logout')) return true;
  if (path.endsWith('/notificacoes/feed')) return true;
  if (path.endsWith('/calendario/events')) return true;
  if (path.endsWith('/view') && request.headers.get('X-Requested-With') === 'XMLHttpRequest') return true;
  if (/\/(servir|download)(\/|$)/.test(path)) return true;
  return false;
}

function isStaticAsset(url) {
  return url.pathname.includes('/assets/')
    || url.pathname.includes('/icons/')
    || url.pathname.endsWith('/manifest.webmanifest');
}

function isCacheableResponse(response) {
  return Boolean(response) && (response.ok || response.type === 'opaque');
}

async function networkFirstNavigation(request) {
  try {
    const response = await fetch(request);

    if (isAuthPath(response.url)) {
      await Promise.all([caches.delete(PAGES_CACHE), caches.delete(RUNTIME_CACHE)]);
    } else if (shouldCachePage(request, response)) {
      const cache = await caches.open(PAGES_CACHE);
      await cache.put(request, response.clone());
      await trimCache(PAGES_CACHE, MAX_PAGES);
    }

    return response;
  } catch (_) {
    const exact = await caches.match(request);
    if (exact) return exact;

    const similar = await caches.match(request, { ignoreSearch: true });
    if (similar) return similar;

    const offline = await caches.match(OFFLINE_URL);
    if (offline) return offline;

    return new Response(OFFLINE_FALLBACK_HTML, {
      headers: { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'no-store' }
    });
  }
}

function isAuthPath(url) {
  try {
    return /\/(login|cadastro)\/?$/.test(new URL(url).pathname);
  } catch (_) {
    return false;
  }
}

function shouldCachePage(request, response) {
  if (!response || !response.ok || response.type !== 'basic') return false;
  if (response.redirected) return false;

  const type = response.headers.get('content-type') || '';
  if (!type.includes('text/html')) return false;

  let requestPath;
  let responsePath;
  try {
    requestPath = new URL(request.url).pathname;
    responsePath = new URL(response.url).pathname;
  } catch (_) {
    return false;
  }

  if (requestPath !== responsePath) return false;
  if (/\/(login|cadastro|logout)\/?$/.test(requestPath)) return false;
  if (requestPath.endsWith('/offline.html')) return false;

  return true;
}

function staleWhileRevalidate(event, request, cacheName, maxEntries) {
  const network = caches.open(cacheName).then(async (cache) => {
    const response = await fetch(request);
    if (isCacheableResponse(response)) {
      await cache.put(request, response.clone());
      await trimCache(cacheName, maxEntries);
    }
    return response;
  }).catch(() => null);

  event.waitUntil(network);

  event.respondWith((async () => {
    const cached = await caches.match(request);
    if (cached) return cached;

    const response = await network;
    return response || Response.error();
  })());
}

function cacheFirst(event, request, cacheName, maxEntries) {
  event.respondWith((async () => {
    const cached = await caches.match(request);
    if (cached) return cached;

    try {
      const response = await fetch(request);
      if (isCacheableResponse(response)) {
        const cache = await caches.open(cacheName);
        await cache.put(request, response.clone());
        await trimCache(cacheName, maxEntries);
      }
      return response;
    } catch (_) {
      return Response.error();
    }
  })());
}

async function trimCache(cacheName, maxEntries) {
  const cache = await caches.open(cacheName);
  const keys = await cache.keys();
  if (keys.length <= maxEntries) return;

  const remove = keys.slice(0, keys.length - maxEntries);
  await Promise.all(remove.map((key) => cache.delete(key)));
}
