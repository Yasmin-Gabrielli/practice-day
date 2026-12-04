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
    understood: 'Entendi'
  };

  const t = (key) => messages[key] || key;
  const DISMISS_KEY = 'practiceday_pwa_banner_dismissed_at';
  const isIOS = /iphone|ipad|ipod/i.test(navigator.userAgent)
    || (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1);

  let deferredPrompt = null;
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
    return t('browserHint');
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

    if (deferredPrompt) {
      const promptEvent = deferredPrompt;
      deferredPrompt = null;
      promptEvent.prompt();
      try {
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
    const labels = isIOS
      ? [t('iosStep1'), t('iosStep2'), t('iosStep3')]
      : [t('menuStep1'), t('menuStep2'), t('menuStep3')];
    labels.forEach((label) => steps.appendChild(makeElement('li', '', label)));
    dialog.appendChild(steps);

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

    slot.textContent = '';
    if (isStandalone()) {
      setStatus(t('installed'));
      return;
    }

    const button = makeElement('button', 'btn btn-primary');
    button.type = 'button';
    const icon = makeElement('i', 'bi bi-download');
    icon.setAttribute('aria-hidden', 'true');
    button.appendChild(icon);
    button.appendChild(document.createTextNode(' ' + t('install')));
    button.addEventListener('click', promptInstall);
    slot.appendChild(button);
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
    event.preventDefault();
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

  window.addEventListener('online', updateOnlineState);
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

    if (isIOS && !isStandalone()) {
      window.setTimeout(showInstallBanner, 1400);
    }
  });
})();
