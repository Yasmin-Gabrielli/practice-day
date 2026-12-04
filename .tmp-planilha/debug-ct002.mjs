import {
  base, users, newBrowser, newPage, post, login, queryOne, sqlQuote,
} from './qa-lib.mjs';

const browser = await newBrowser();
const { context, page } = await newPage(browser, null);
await page.goto(base + '/cadastro', { waitUntil: 'domcontentloaded' });
const r = await post(page, '/cadastro', { nome: 'Inválido Teste', email: 'teste@', senha: 'Teste1234', confirmacao_senha: 'Teste1234' });
console.log('status', r.status, 'url', r.url);
console.log(r.text);
console.log('db', queryOne(`SELECT COUNT(*) FROM usuarios WHERE email='teste@'`));
await context.close();
await browser.close();
