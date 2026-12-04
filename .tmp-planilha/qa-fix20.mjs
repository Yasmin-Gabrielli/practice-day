import fs from 'node:fs';
import path from 'node:path';
import {
  base, users, outDir, fixtures, newBrowser, newPage, login, shot,
} from './qa-lib.mjs';

const browser = await newBrowser();
const state = JSON.parse(fs.readFileSync('state-C.json', 'utf8'));
const { context, page } = await newPage(browser, state);
await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
if (page.url().includes('/login')) await login(page, users.A);

const token = await page.evaluate(() => document.querySelector('meta[name="csrf-token"]')?.content || '');
await context.request.post(base + '/configuracoes', {
  multipart: {
    _csrf_token: token,
    nome: users.A.nome,
    email: users.A.email,
    tema_modo: 'escuro',
    cor_primaria: '#d97706',
    cor_secundaria: '#ffffff',
    tamanho_fonte: 'grande',
    idioma: 'en-US',
    animacoes_ativas: '1',
    'widget_visivel[resumo]': '1',
    'widget_visivel[notas]': '1',
    'widget_visivel[tarefas]': '1',
    'widget_visivel[disciplinas]': '1',
    notificacoes_lembretes_tarefas: '1',
    notificacoes_eventos_calendario: '1',
    papel_parede_arquivo: { name: 'wallpaper.jpg', mimeType: 'image/jpeg', buffer: fs.readFileSync(path.join(fixtures, 'wallpaper.jpg')) },
  },
  maxRedirects: 5,
});

await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
await page.waitForTimeout(600);
const info = await page.evaluate(() => ({
  bodyClass: document.body.className,
  bodyWallpaper: getComputedStyle(document.body).getPropertyValue('--app-wallpaper').trim(),
  bodyBackground: getComputedStyle(document.body).backgroundImage,
  htmlTheme: document.documentElement.getAttribute('data-bs-theme'),
  lang: document.documentElement.lang,
}));
const evidence = await shot(page, 'CT-020', 'wallpaper');
console.log(JSON.stringify({ info, evidence }, null, 2));

// Reverter
const revertToken = await page.evaluate(() => document.querySelector('meta[name="csrf-token"]')?.content || '');
await context.request.post(base + '/configuracoes', {
  multipart: {
    _csrf_token: revertToken,
    nome: users.A.nome,
    email: users.A.email,
    tema_modo: 'claro',
    cor_primaria: '#2563eb',
    cor_secundaria: '#ffffff',
    tamanho_fonte: 'médio',
    idioma: 'pt-BR',
    animacoes_ativas: '1',
    'widget_visivel[resumo]': '1',
    'widget_visivel[notas]': '1',
    'widget_visivel[tarefas]': '1',
    'widget_visivel[disciplinas]': '1',
    'widget_visivel[arquivos]': '1',
    notificacoes_lembretes_tarefas: '1',
    notificacoes_eventos_calendario: '1',
    remover_papel_parede: '1',
  },
  maxRedirects: 5,
});

const file = path.join(outDir, 'resultados-parte2.json');
const results = JSON.parse(fs.readFileSync(file, 'utf8'));
const target = results.find((r) => r.id === 'CT-020');
if (target) {
  target.got = target.got.replace('wallpaper aplicado: false', `wallpaper aplicado: ${info.bodyWallpaper.includes('wallpaper') && info.bodyClass.includes('app-has-wallpaper')}`);
  target.got += `; body.app-has-wallpaper=${info.bodyClass.includes('app-has-wallpaper')}; background-image=${info.bodyBackground.includes('url') ? 'presente' : 'ausente'}`;
  target.evidence = path.basename(evidence);
}
fs.writeFileSync(file, JSON.stringify(results, null, 2), 'utf8');
console.log('CT-020 atualizado.');
await context.close();
await browser.close();
