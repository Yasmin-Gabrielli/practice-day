import fs from 'node:fs';
import path from 'node:path';
import { base, users, newBrowser, newPage, login, post, csrf, upload, disciplineId, userId, sqlQuote, queryOne } from './qa-lib.mjs';

const browser = await newBrowser();
const { context, page } = await newPage(browser, null);
await login(page, users.A);
console.log('url', page.url());
console.log('csrf', (await csrf(page)).slice(0, 10));
console.log('post', await post(page, '/disciplinas', { nome: 'Debug Upload', cor: '#123456', icone: 'bi-book' }));
console.log('did', disciplineId('Debug Upload'));
try {
  const r = await upload(context, page, 'Anotacoes.txt', { name: 'debug_upload.txt' });
  console.log('upload status', r.status());
} catch (e) { console.log('UPLOAD ERR', e); }
console.log('fid', queryOne(`SELECT id FROM arquivos WHERE nome_original='debug_upload.txt' LIMIT 1`));
await context.close();
await browser.close();
