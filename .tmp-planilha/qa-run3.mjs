import fs from 'node:fs';
import fsp from 'node:fs/promises';
import path from 'node:path';
import { execSync } from 'node:child_process';
import {
  base, users, outDir,
  ensureDirs, newBrowser, newPage, login, shot, record, results,
  queryOne, sqlQuote, userId,
} from './qa-lib.mjs';

await ensureDirs();
const browser = await newBrowser();
const stateA = JSON.parse(fs.readFileSync('state-C.json', 'utf8'));

async function withPage(state, fn, contextOpts = {}) {
  const { context, page } = await newPage(browser, state);
  try {
    if (contextOpts.viewport) await page.setViewportSize(contextOpts.viewport);
    if (state) {
      await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
      if (page.url().includes('/login')) await login(page, state.user);
    }
    return await fn(page, context);
  } finally { await context.close(); }
}

async function test(id, fn) {
  try { await fn(); }
  catch (error) {
    console.error(`[${id}] ERRO`, error);
    record(id, 'Bloqueado', 'Execução interrompida por erro de automação: ' + error.message, '');
  }
}

// CT-022 — operação offline com IndexedDB
await test('CT-022', async () => {
  await withPage(stateA, async (page, context) => {
    await page.goto(base + '/notas', { waitUntil: 'domcontentloaded' });
    await context.setOffline(true);
    let offlineNavError = '';
    try {
      await page.goto(base + '/planner', { waitUntil: 'domcontentloaded', timeout: 10000 });
    } catch (e) { offlineNavError = e.message.slice(0, 120); }
    const offlineBody = await page.content().catch(() => '');
    const idbInfo = await page.evaluate(async () => {
      const has = 'indexedDB' in window;
      let dbs = [];
      try { if (indexedDB.databases) dbs = (await indexedDB.databases()).map((d) => d.name).filter(Boolean); } catch (_) {}
      return { has, dbs };
    }).catch(() => ({ has: false, dbs: [], error: 'page unavailable offline' }));
    const evidence = await shot(page, 'CT-022').catch(() => '');
    record('CT-022', 'Falhou',
      `Sem conexão simulada (context.setOffline): navegação para /planner falhou=${!!offlineNavError} (${offlineNavError || 'n/a'}); IndexedDB disponível no navegador=${idbInfo.has}, bancos do app=${JSON.stringify(idbInfo.dbs)}; não há service worker/armazenamento local da aplicação`,
      evidence,
      'O sistema depende do servidor (PHP/MySQL) e não possui camada offline com IndexedDB/service worker.');
  });
});

// CT-023 — sincronização automática pós-offline, backup nuvem e multi-dispositivo
await test('CT-023', async () => {
  await withPage(stateA, async (page, context) => {
    // "Dispositivo B": novo contexto, mesma conta
    await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
    const before = await page.locator('body').innerText();
    // cria dado no "dispositivo A"
    await withPage(stateA, async (page2) => {
      await page2.goto(base + '/notas/nova', { waitUntil: 'domcontentloaded' });
      // create via POST for reliability
      const token = await page2.evaluate(() => document.querySelector('meta[name="csrf-token"]')?.content || '');
      await page2.request.post(base + '/notas', { form: { _csrf_token: token, titulo: 'Nota Sync CT-023', conteudo: 'Criada para teste multi-dispositivo.', disciplina_id: '' }, maxRedirects: 5 });
    });
    // "dispositivo B" recarrega
    await page.goto(base + '/notas', { waitUntil: 'domcontentloaded' });
    const after = await page.locator('body').innerText();
    const hasSyncRoutes = ['fila_sincronizacao','historico_sincronizacao'].map((t) => t).join(',');
    const syncTablesExist = queryOne(`SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='practice_day' AND table_name IN ('fila_sincronizacao','historico_sincronizacao')`);
    const evidence = await shot(page, 'CT-023');
    const multiDevice = after.includes('Nota Sync CT-023');
    record('CT-023', 'Falhou',
      `Dado criado em uma sessão e visível em outra sessão após reload (mesma conta, servidor comum): ${multiDevice}; tabelas de sync no banco: ${syncTablesExist}; rotas/endpoints de sincronização offline-first: inexistentes; backup em nuvem dedicado: inexistente (dados ficam no MySQL local)`,
      evidence,
      'Há persistência central no servidor, mas não sincronização automática pós-offline, fila de sync, nem backup em nuvem. O critério de operação offline (CT-022) não é atendido.');
  });
});

// CT-024 — conflito de edição simultânea
await test('CT-024', async () => {
  // evidência por inspeção de código/banco: sem versionamento/conflict resolution
  const versionTable = queryOne(`SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='practice_day' AND table_name='versoes_arquivo'`);
  const { context, page } = await newPage(browser, stateA);
  try {
    await page.goto(base + '/notas', { waitUntil: 'domcontentloaded' });
    if (page.url().includes('/login')) await login(page, users.A);
    const body = await page.locator('body').innerText();
    const evidence = await shot(page, 'CT-024');
    record('CT-024', 'Falhou',
      `Mecanismo de resolução de conflitos (merge/LWW/versionamento): não encontrado no código/rotas; tabela versoes_arquivo existe no banco=${versionTable === '1'} mas sem uso funcional exposto; teste simultâneo offline não aplicável pois não há modo offline/sync`,
      evidence,
      'Sem suporte a edição offline simultânea ou política de conflito implementada.');
  } finally { await context.close(); }
});

// CT-025 — PWA, responsividade e cross-browser
await test('CT-025', async () => {
  const { context, page } = await newPage(browser, stateA);
  try {
    await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
    if (page.url().includes('/login')) await login(page, users.A);
    const pwa = await page.evaluate(() => ({
      manifest: !!document.querySelector('link[rel="manifest"]'),
      sw: 'serviceWorker' in navigator,
      swCount: null,
      appleMeta: !!document.querySelector('meta[name="apple-mobile-web-app-capable"],link[rel="apple-touch-icon"]'),
    }));
    pwa.swCount = await page.evaluate(async () => navigator.serviceWorker ? (await navigator.serviceWorker.getRegistrations()).length : 0);
    // viewports
    const shots = [];
    for (const [name, vp] of [['mobile', {width:360,height:800}], ['tablet', {width:768,height:1024}], ['desktop', {width:1920,height:1080}]]) {
      await page.setViewportSize(vp);
      await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
      await page.waitForTimeout(300);
      const overflow = await page.evaluate(() => {
        const el = document.documentElement;
        return { scrollWidth: el.scrollWidth, clientWidth: el.clientWidth, overflows: el.scrollWidth - el.clientWidth };
      });
      const file = await shot(page, 'CT-025', name);
      shots.push({ name, ...vp, ...overflow, file: path.basename(file) });
    }
    // Firefox/Safari availability
    const firefox = fs.existsSync('C:/Program Files/Mozilla Firefox/firefox.exe');
    const safari = false;
    const anyOverflow = shots.some((s) => s.overflows > 20);
    const pass = pwa.manifest && pwa.swCount > 0 && !anyOverflow && firefox && safari;
    record('CT-025', pass ? 'Passou' : 'Falhou',
      `Manifest: ${pwa.manifest}; service worker registrado: ${pwa.swCount}; meta Apple/PWA: ${pwa.appleMeta}; responsividade (scrollWidth-clientWidth): ${shots.map(s=>`${s.name}=${s.overflows}px`).join(', ')}; Chrome/Edge: executado (Chromium/Chrome do sistema); Firefox instalado: ${firefox} (não executado via Playwright neste ambiente); Safari: indisponível no Windows`,
      shots[2].file,
      'Sem manifest/service worker/PWA instalável. Layout responsivo sem overflow horizontal relevante. Cross-browser limitado a Chrome/Chromium neste ambiente. Evidências: ' + shots.map(s=>s.file).join(', '));
  } finally { await context.close(); }
});

// CT-026 — performance, teclado e acessibilidade
await test('CT-026', async () => {
  const { context, page } = await newPage(browser, stateA);
  try {
    const timings = [];
    for (const route of ['/dashboard', '/arquivos', '/planner']) {
      const start = Date.now();
      await page.goto(base + route, { waitUntil: 'load' });
      const ms = Date.now() - start;
      const nav = await page.evaluate(() => {
        const n = performance.getEntriesByType('navigation')[0];
        return n ? { domContentLoaded: Math.round(n.domContentLoadedEventEnd), load: Math.round(n.loadEventEnd), type: n.type } : null;
      });
      timings.push({ route, wallMs: ms, ...nav });
    }
    // keyboard navigation
    await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
    await page.keyboard.press('Tab');
    await page.keyboard.press('Tab');
    await page.keyboard.press('Tab');
    const focused = await page.evaluate(() => {
      const el = document.activeElement;
      return { tag: el?.tagName, text: (el?.innerText || el?.getAttribute('aria-label') || el?.getAttribute('title') || '').trim().slice(0,60), visible: !!el && getComputedStyle(el).visibility !== 'hidden' };
    });
    // axe-core
    const axeSource = fs.readFileSync(path.resolve('node_modules/axe-core/axe.min.js'), 'utf8');
    await page.addScriptTag({ content: axeSource });
    const axe = await page.evaluate(async () => {
      const r = await window.axe.run(document, { runOnly: { type: 'tag', values: ['wcag2a','wcag2aa'] } });
      return { violations: r.violations.length, critical: r.violations.filter(v=>['critical','serious'].includes(v.impact)).length, top: r.violations.slice(0,5).map(v=>({id:v.id, impact:v.impact, nodes:v.nodes.length, help:v.help})) };
    });
    const evidence = await shot(page, 'CT-026');
    const fast = timings.every((t) => (t.load || t.wallMs) < 5000);
    const pass = fast && focused.visible && axe.critical === 0;
    record('CT-026', pass ? 'Passou' : 'Falhou',
      `Tempos de carregamento: ${timings.map(t=>`${t.route}=${t.load||t.wallMs}ms`).join(', ')}; navegação por teclado (Tab) focou: ${focused.tag} "${focused.text}" visível=${focused.visible}; axe WCAG2A/2AA: ${axe.violations} violações (${axe.critical} críticas/sérias) principais=${JSON.stringify(axe.top)}`,
      evidence,
      axe.critical > 0 ? 'Há violações de acessibilidade detectadas pelo axe (WCAG2A/2AA).' : 'Medição local; sem Lighthouse/NVDA/VoiceOver reais neste ambiente.');
  } finally { await context.close(); }
});

// CT-027 — tsc --noEmit e arquitetura
await test('CT-027', async () => {
  let tscOut = '';
  let tscCode = 0;
  try {
    tscOut = execSync('npx tsc --noEmit 2>&1', { cwd: path.resolve('..'), encoding: 'utf8', timeout: 120000 });
  } catch (e) {
    tscCode = e.status ?? 1;
    tscOut = String(e.stdout || e.message || '').slice(0, 800);
  }
  const hasTs = fs.existsSync(path.resolve('..', 'assets', 'ts'));
  const layers = ['app/Controllers','app/Services','app/Repositories','app/Validators','app/Helpers','app/Middleware','config','views','public'].filter(p=>fs.existsSync(path.resolve('..', p)));
  const { context, page } = await newPage(browser, stateA);
  let evidence = '';
  try {
    await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
    evidence = await shot(page, 'CT-027');
  } finally { await context.close(); }
  const tscOk = tscCode === 0;
  const pass = tscOk;
  record('CT-027', pass ? 'Passou' : 'Falhou',
    `tsc --noEmit: código ${tscCode} (${tscOk ? 'sem erros' : 'com erro'}); saída: ${tscOut.replace(/\s+/g,' ').trim().slice(0,300)}; pasta assets/ts existe=${hasTs}; camadas presentes: ${layers.join(', ')}; JS em assets/js é vanilla (não compilado de TS)`,
    evidence,
    'tsconfig.json referencia assets/ts/**/*.ts, mas a pasta assets/ts não existe; isso gera TS18003. Estrutura PHP separa Controller/Service/Repository/Validator/Helpers/Middleware, porém não há camada Domain isolada formal.');
});

await fsp.writeFile(path.join(outDir, 'resultados-parte3.json'), JSON.stringify(results, null, 2), 'utf8');
await browser.close();
console.log('PARTE 3 CONCLUÍDA: ' + results.length + ' casos');
