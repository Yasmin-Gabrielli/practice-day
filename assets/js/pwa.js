'use strict';

/*
 * PracticeDay — registro do PWA, instalação, atualização e status offline.
 * Funciona em todas as páginas que incluem o layout principal.
 */
(function () {
  const config = (window.APP_CONFIG && window.APP_CONFIG.pwa) || {};
  const isEnglish = (document.documentElement.lang || '').toLowerCase().startsWith('en');
  const messages = isEnglish ? {
    installTitle: 'Install PracticeDay',
    installText: 'Open it with one tap and use saved pages even without internet.',
    install: 'Install',
    dismiss: 'Not now',
    installed: 'App installed on this device.',
    ready: 'Ready to install in this browser.',
    iosHint: 'On iPhone or iPad, use Share → Add to Home Screen.',
    browserHint: 'If installation does not appear, open the browser menu and choose Install app or Add to Home Screen.',
    updateTitle: 'New version available',
    updateText: 'Update to use the latest PracticeDay improvements.',
    updateNow: 'Update now',
    offline: 'No connection — some features may not work.',
    dialogTitle: 'Install PracticeDay',
    dialogIntro: 'PracticeDay works like an app and can be opened directly from your home screen.',
    iosStep1: 'Tap the Safari Share button (the square with an arrow pointing up).',
    iosStep2: 'Scroll the options and tap “Add to Home Screen”.',
    iosStep3: 'Confirm by tapping “Add”.',
    menuStep1: 'Open your browser menu (three dots or the install icon).',
    menuStep2: 'Choose “Install app” or “Add to Home Screen”.',
    menuStep3: 'Confirm the installation.',
    desktopChromeStep1: 'Click the install icon in the address bar (a monitor with an arrow) or open the Chrome ⋮ menu.',
    desktopChromeStep2: 'Choose “Cast, save, and share” → “Install page as app” (older versions: “More tools” → “Create shortcut”).',
    desktopChromeStep3: 'Confirm “Install”. The shortcut will appear on your desktop and Start menu.',
    desktopEdgeStep1: 'Open the Edge ⋯ menu.',
    desktopEdgeStep2: 'Choose “Apps” → “Install this site as an app”.',
    desktopEdgeStep3: 'Confirm “Install”.',
    desktopSafariStep1: 'In Safari, open the “File” menu.',
    desktopSafariStep2: 'Choose “Add to Dock”.',
    desktopSafariStep3: 'Confirm the name and click “Add”.',
    desktopFirefoxHint: 'Firefox does not install PWAs. Open this site in Chrome or Edge and use the Install button.',
    desktopRetryHint: 'If the install option does not appear, reload the page once and click Install again.',
    desktopHint: 'On a computer, click the install icon in the address bar or use the browser menu to install.',
    firefoxStatus: 'Firefox does not install apps. Open this site in Chrome or Edge.',
    insecureHint: 'Automatic installation requires the site to be open on HTTPS or on localhost. If you are using a network address, use the browser menu to add the page to your home screen.',
    understood: 'Got it'
  } : {
    installTitle: 'Instale o PracticeDay',
    installText: 'Acesse com um toque e use as páginas salvas mesmo sem internet.',
    install: 'Instalar',
    dismiss: 'Agora não',
    installed: 'Aplicativo instalado neste dispositivo.',
    ready: 'Pronto para instalar neste navegador.',
    iosHint: 'No iPhone ou iPad, use Compartilhar → Adicionar à Tela de Início.',
    browserHint: 'Se a instalação não aparecer, abra o menu do navegador e escolha Instalar aplicativo ou Adicionar à tela inicial.',
    updateTitle: 'Nova versão disponível',
    updateText: 'Atualize para usar as melhorias mais recentes do PracticeDay.',
    updateNow: 'Atualizar agora',
    offline: 'Sem conexão — algumas funções podem não funcionar.',
    dialogTitle: 'Instalar o PracticeDay',
    dialogIntro: 'O PracticeDay funciona como um aplicativo e pode ser aberto direto da tela inicial.',
    iosStep1: 'Toque no botão Compartilhar do Safari (o ícone de quadrado com uma seta para cima).',
    iosStep2: 'Role as opções e toque em “Adicionar à Tela de Início”.',
    iosStep3: 'Confirme em “Adicionar”.',
    menuStep1: 'Abra o menu do seu navegador (três pontos ou ícone de instalação).',
    menuStep2: 'Escolha “Instalar aplicativo” ou “Adicionar à tela inicial”.',
    menuStep3: 'Confirme a instalação.',
    desktopChromeStep1: 'Clique no ícone de instalação na barra de endereço (um monitor com seta) ou abra o menu ⋮ do Chrome.',
    desktopChromeStep2: 'Escolha “Transmitir, salvar e compartilhar” → “Instalar página como app” (em versões antigas: “Mais ferramentas” → “Criar atalho”).',
    desktopChromeStep3: 'Confirme em “Instalar”. O atalho aparecerá na área de trabalho e no menu Iniciar.',
    desktopEdgeStep1: 'Abra o menu ⋯ do Edge.',
    desktopEdgeStep2: 'Escolha “Aplicativos” → “Instalar este site como um aplicativo”.',
    desktopEdgeStep3: 'Confirme em “Instalar”.',
    desktopSafariStep1: 'No Safari, abra o menu “Arquivo”.',
    desktopSafariStep2: 'Escolha “Adicionar ao Dock”.',
    desktopSafariStep3: 'Confirme o nome e clique em “Adicionar”.',
    desktopFirefoxHint: 'O Firefox não instala PWAs. Abra este site no Chrome ou no Edge e use o botão Instalar.',
    desktopRetryHint: 'Se a opção de instalação não aparecer, recarregue a página uma vez e clique em Instalar novamente.',
    desktopHint: 'No computador, clique no ícone de instalação da barra de endereço ou use o menu do navegador para instalar.',
    firefoxStatus: 'O Firefox não instala aplicativos. Abra este site no Chrome ou no Edge.',
    insecureHint: 'A instalação automática exige que o site esteja em HTTPS ou em localhost. Se estiver acessando por um endereço de rede, use o menu do navegador para adicionar a página à tela inicial.',
    understood: 'Entendi'
  };

  const t = (key) => messages[key] || key;
  const DISMISS_KEY = 'practiceday_pwa_banner_dismissed_at';
  const isIOS = /iphone|ipad|ipod/i.test(navigator.userAgent)
    || (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1);
  const userAgent = navigator.userAgent;
  const isAndroid = /android/i.test(userAgent);
  const isDesktop = !isIOS && !isAndroid;
  const isEdge = /Edg\//.test(userAgent) || /EdgA\//.test(userAgent) || /EdgiOS\//.test(userAgent);
  const isFirefox = /firefox\//i.test(userAgent) && !/seamonkey/i.test(userAgent);
  const isSafari = !isEdge && !isFirefox && /safari/i.test(userAgent)
    && !/chrome|chromium|crios|fxios/i.test(userAgent);

  let deferredPrompt = window.__pdInstallPrompt || null;
  let updateWorker = null;
  let reloading = false;

  function isStandalone() {
    return window.matchMedia('(display-mode: standalone)').matches || navigator.standalone === true;
  }

  function onReady(callback) {
    if (document.readyState === 'loading') {
      document.addEventListener('DOMContentLoaded', callback, { once: true });
    } else {
      callback();
    }
  }

  function makeElement(tag, className, text) {
    const element = document.createElement(tag);
    if (className) element.className = className;
    if (text !== undefined) element.textContent = text;
    return element;
  }

  function getRoot() {
    let root = document.querySelector('.pwa-ui');
    if (root) return root;

    root = makeElement('div', 'pwa-ui');
    root.setAttribute('aria-live', 'polite');
    document.body.appendChild(root);
    return root;
  }

  function setStatus(text) {
    document.querySelectorAll('[data-pwa-status]').forEach((element) => {
      element.textContent = text;
    });
  }

  function defaultStatus() {
    if (isStandalone()) return t('installed');
    if (deferredPrompt) return t('ready');
    if (isIOS) return t('iosHint');
    if (isDesktop && isFirefox) return t('firefoxStatus');
    if (isDesktop) return t('desktopHint');
    return t('browserHint');
  }

  function getInstallSteps() {
    if (isIOS) return [t('iosStep1'), t('iosStep2'), t('iosStep3')];
    if (isAndroid) return [t('menuStep1'), t('menuStep2'), t('menuStep3')];
    if (isSafari) return [t('desktopSafariStep1'), t('desktopSafariStep2'), t('desktopSafariStep3')];
    if (isFirefox) return [t('desktopFirefoxHint')];
    if (isEdge) return [t('desktopEdgeStep1'), t('desktopEdgeStep2'), t('desktopEdgeStep3')];
    return [t('desktopChromeStep1'), t('desktopChromeStep2'), t('desktopChromeStep3')];
  }

  function wasDismissed() {
    try {
      const timestamp = Number(window.localStorage.getItem(DISMISS_KEY) || 0);
      return timestamp > 0 && Date.now() - timestamp < 14 * 24 * 60 * 60 * 1000;
    } catch (_) {
      return false;
    }
  }

  function dismissBanner() {
    try {
      window.localStorage.setItem(DISMISS_KEY, String(Date.now()));
    } catch (_) {}
    document.querySelectorAll('[data-pwa-banner]').forEach((banner) => banner.remove());
  }

  function createBanner(title, text, actionLabel, onAction, onDismiss) {
    const banner = makeElement('section', 'pwa-banner');
    banner.setAttribute('role', 'region');
    banner.setAttribute('aria-label', title);

    if (config.iconUrl) {
      const image = makeElement('img', 'pwa-banner-icon');
      image.src = config.iconUrl;
      image.alt = '';
      image.width = 44;
      image.height = 44;
      image.decoding = 'async';
      banner.appendChild(image);
    }

    const copy = makeElement('div', 'pwa-banner-copy');
    copy.appendChild(makeElement('strong', 'pwa-banner-title', title));
    copy.appendChild(makeElement('span', 'pwa-banner-text', text));
    banner.appendChild(copy);

    const actions = makeElement('div', 'pwa-banner-actions');
    const action = makeElement('button', 'pwa-btn pwa-btn-primary', actionLabel);
    action.type = 'button';
    action.addEventListener('click', onAction);
    actions.appendChild(action);

    const close = makeElement('button', 'pwa-close', '×');
    close.type = 'button';
    close.setAttribute('aria-label', t('dismiss'));
    close.addEventListener('click', onDismiss);
    actions.appendChild(close);

    banner.appendChild(actions);
    return banner;
  }

  function showInstallBanner() {
    if (isStandalone() || wasDismissed()) return;
    if (document.querySelector('[data-pwa-install-slot]')) return;
    if (document.querySelector('[data-pwa-banner]')) return;

    const banner = createBanner(
      t('installTitle'),
      t('installText'),
      t('install'),
      promptInstall,
      dismissBanner
    );
    banner.dataset.pwaBanner = 'true';
    getRoot().appendChild(banner);
  }

  function removeInstallBanners() {
    document.querySelectorAll('[data-pwa-banner]').forEach((banner) => banner.remove());
  }

  async function promptInstall() {
    if (isStandalone()) {
      setStatus(t('installed'));
      return;
    }

    const promptEvent = deferredPrompt || window.__pdInstallPrompt;

    if (promptEvent) {
      deferredPrompt = null;
      window.__pdInstallPrompt = null;

      try {
        promptEvent.prompt();
        const choice = await promptEvent.userChoice;
        if (choice && choice.outcome === 'accepted') {
          removeInstallBanners();
          setStatus(t('installed'));
          return;
        }
      } catch (_) {}

      setStatus(defaultStatus());
      return;
    }

    openInstallInstructions();
  }

  function openInstallInstructions() {
    if (document.querySelector('.pwa-dialog-backdrop')) return;

    const previousFocus = document.activeElement;
    const backdrop = makeElement('div', 'pwa-dialog-backdrop');
    const dialog = makeElement('div', 'pwa-dialog');
    dialog.setAttribute('role', 'dialog');
    dialog.setAttribute('aria-modal', 'true');
    dialog.setAttribute('aria-labelledby', 'pwa-dialog-title');
    dialog.tabIndex = -1;

    const title = makeElement('h2', '', t('dialogTitle'));
    title.id = 'pwa-dialog-title';
    dialog.appendChild(title);
    dialog.appendChild(makeElement('p', '', t('dialogIntro')));

    const steps = document.createElement('ol');
    const labels = getInstallSteps();
    labels.forEach((label) => steps.appendChild(makeElement('li', '', label)));
    dialog.appendChild(steps);

    if (isDesktop && !isFirefox) {
      dialog.appendChild(makeElement('p', 'pwa-dialog-hint', t('desktopRetryHint')));
    }

    if (!window.isSecureContext) {
      dialog.appendChild(makeElement('p', 'pwa-dialog-hint', t('insecureHint')));
    }

    const actions = makeElement('div', 'pwa-dialog-actions');
    const closeButton = makeElement('button', 'pwa-btn pwa-btn-primary', t('understood'));
    closeButton.type = 'button';
    actions.appendChild(closeButton);
    dialog.appendChild(actions);
    backdrop.appendChild(dialog);

    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = 'hidden';

    function closeDialog() {
      document.removeEventListener('keydown', onKeyDown);
      document.body.style.overflow = previousOverflow;
      backdrop.remove();
      if (previousFocus && typeof previousFocus.focus === 'function') {
        previousFocus.focus();
      }
    }

    function onKeyDown(event) {
      if (event.key === 'Escape') {
        event.preventDefault();
        closeDialog();
        return;
      }

      if (event.key !== 'Tab') return;

      const focusable = dialog.querySelectorAll('button, [href], input, select, textarea, [tabindex]:not([tabindex="-1"])');
      if (focusable.length === 0) return;

      const first = focusable[0];
      const last = focusable[focusable.length - 1];
      if (event.shiftKey && document.activeElement === first) {
        event.preventDefault();
        last.focus();
      } else if (!event.shiftKey && document.activeElement === last) {
        event.preventDefault();
        first.focus();
      }
    }

    closeButton.addEventListener('click', closeDialog);
    backdrop.addEventListener('click', (event) => {
      if (event.target === backdrop) closeDialog();
    });
    document.addEventListener('keydown', onKeyDown);
    document.body.appendChild(backdrop);
    dialog.focus();
  }

  function showUpdate(worker) {
    if (!worker) return;
    updateWorker = worker;
    if (document.querySelector('[data-pwa-update]')) return;

    const banner = createBanner(
      t('updateTitle'),
      t('updateText'),
      t('updateNow'),
      () => {
        reloading = true;
        updateWorker.postMessage({ type: 'SKIP_WAITING' });
      },
      () => banner.remove()
    );
    banner.dataset.pwaUpdate = 'true';
    getRoot().appendChild(banner);
  }

  function renderSettingsSlot() {
    const slot = document.querySelector('[data-pwa-install-slot]');
    if (!slot) return;

    if (isStandalone()) {
      slot.textContent = '';
      setStatus(t('installed'));
      return;
    }

    let button = slot.querySelector('[data-pwa-install-action]');
    if (!button) {
      slot.textContent = '';
      button = makeElement('button', 'btn btn-primary btn-lg');
      button.type = 'button';
      button.dataset.pwaInstallAction = 'true';
      const icon = makeElement('i', 'bi bi-download');
      icon.setAttribute('aria-hidden', 'true');
      button.appendChild(icon);
      button.appendChild(document.createTextNode(' ' + t('install')));
      slot.appendChild(button);
    }

    if (!button.dataset.pwaBound) {
      button.dataset.pwaBound = 'true';
      button.addEventListener('click', promptInstall);
    }

    setStatus(defaultStatus());
  }

  function updateOnlineState() {
    onReady(() => {
      const root = getRoot();
      const existing = root.querySelector('[data-pwa-offline]');

      if (navigator.onLine) {
        if (existing) existing.remove();
        return;
      }

      if (existing) return;

      const chip = makeElement('div', 'pwa-offline');
      chip.dataset.pwaOffline = 'true';
      chip.setAttribute('role', 'status');
      const icon = makeElement('i', 'bi bi-wifi-off');
      icon.setAttribute('aria-hidden', 'true');
      chip.appendChild(icon);
      chip.appendChild(document.createTextNode(' ' + t('offline')));
      root.appendChild(chip);
    });
  }

  function clearPrivateCaches() {
    if (navigator.serviceWorker && navigator.serviceWorker.controller) {
      navigator.serviceWorker.controller.postMessage({ type: 'CLEAR_PRIVATE_CACHES' });
    }

    if (window.caches && typeof window.caches.keys === 'function') {
      window.caches.keys().then((keys) => {
        keys
          .filter((key) => key.includes('-pages-') || key.includes('-runtime-'))
          .forEach((key) => window.caches.delete(key));
      }).catch(() => {});
    }
  }

  async function warmOfflineRoutes() {
    const routes = Array.isArray(config.warmRoutes) ? config.warmRoutes : [];
    if (routes.length === 0 || !navigator.onLine || !('serviceWorker' in navigator)) return;

    try {
      const registration = await navigator.serviceWorker.ready;
      const worker = registration.active || navigator.serviceWorker.controller;
      if (worker) {
        worker.postMessage({ type: 'WARM_ROUTES', urls: routes });
      }
    } catch (_) {}
  }

  async function registerServiceWorker() {
    if (!('serviceWorker' in navigator) || !config.swUrl) return;

    try {
      const options = { updateViaCache: 'none' };
      if (config.scope) options.scope = config.scope;

      const registration = await navigator.serviceWorker.register(config.swUrl, options);

      if (registration.waiting && navigator.serviceWorker.controller) {
        showUpdate(registration.waiting);
      }

      registration.addEventListener('updatefound', () => {
        const worker = registration.installing;
        if (!worker) return;

        worker.addEventListener('statechange', () => {
          if (worker.state === 'installed' && navigator.serviceWorker.controller) {
            showUpdate(worker);
          }
        });
      });
    } catch (error) {
      if (window.console && console.warn) {
        console.warn('[PracticeDay PWA] Não foi possível registrar o service worker.', error);
      }
    }
  }

  window.addEventListener('beforeinstallprompt', (event) => {
    // No celular suprimimos a faixa automática; no desktop mantemos o
    // ícone nativo de instalação da barra de endereço.
    if (!isDesktop) {
      event.preventDefault();
    }
    window.__pdInstallPrompt = event;
    deferredPrompt = event;
    setStatus(t('ready'));
    onReady(() => {
      showInstallBanner();
      renderSettingsSlot();
    });
  });

  window.addEventListener('appinstalled', () => {
    deferredPrompt = null;
    removeInstallBanners();
    setStatus(t('installed'));
  });

  window.addEventListener('online', () => {
    updateOnlineState();
    warmOfflineRoutes();
  });
  window.addEventListener('offline', updateOnlineState);

  if ('serviceWorker' in navigator) {
    navigator.serviceWorker.addEventListener('controllerchange', () => {
      if (reloading) window.location.reload();
    });
  }

  document.addEventListener('submit', (event) => {
    const form = event.target;
    if (!(form instanceof HTMLFormElement)) return;

    let action = '';
    try {
      action = new URL(form.getAttribute('action') || form.action, window.location.href).pathname;
    } catch (_) {
      return;
    }

    if (/\/logout\/?$/.test(action)) {
      clearPrivateCaches();
    }
  }, true);

  onReady(() => {
    renderSettingsSlot();
    updateOnlineState();
    registerServiceWorker();
    warmOfflineRoutes();

    if (deferredPrompt) {
      showInstallBanner();
    }

    if (isIOS && !isStandalone()) {
      window.setTimeout(showInstallBanner, 1400);
    }
  });
})();
