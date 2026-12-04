import fs from 'node:fs/promises';
import { chromium } from 'playwright';

const base = 'http://localhost/2025/practice-day/public';
const chrome = 'C:/Program Files/Google/Chrome/Application/chrome.exe';
const users = [
  { key: 'A', nome: 'QA Yasmin A', email: 'qa.a@practiceday.test', senha: 'Teste1234' },
  { key: 'B', nome: 'QA Yasmin B', email: 'qa.b@practiceday.test', senha: 'Teste1234' },
];

const browser = await chromium.launch({ executablePath: chrome, headless: true });
const out = {};

for (const user of users) {
  const context = await browser.newContext();
  const page = await context.newPage();
  const failures = [];
  page.on('requestfailed', r => failures.push(`${r.method()} ${r.url()} :: ${r.failure()?.errorText}`));

  await page.goto(base + '/cadastro', { waitUntil: 'domcontentloaded' });
  const already = await page.locator('body').innerText();
  if (!already.includes('Criar conta')) throw new Error('cadastro page not loaded');

  await page.fill('#nome', user.nome);
  await page.fill('#email', user.email);
  await page.fill('#senha', user.senha);
  await page.fill('#confirmacao_senha', user.senha);
  await Promise.all([
    page.waitForNavigation({ waitUntil: 'domcontentloaded' }),
    page.locator('form.auth-form button[type=submit]').click(),
  ]);
  const urlAfter = page.url();
  const body = await page.locator('body').innerText();
  out[user.key] = { userId: null, urlAfter, flash: body.split('\n').filter(l => /conta|e-mail|senha|erro|inválid/i.test(l)).slice(0,8), failedRequests: failures.slice(0,10) };

  // login
  if (!urlAfter.includes('/login')) {
    await page.goto(base + '/login', { waitUntil: 'domcontentloaded' });
  }
  await page.fill('#email', user.email);
  await page.fill('#senha', user.senha);
  await Promise.all([
    page.waitForNavigation({ waitUntil: 'domcontentloaded' }),
    page.locator('form.auth-form button[type=submit]').click(),
  ]);
  out[user.key].afterLogin = page.url();
  const cookies = await context.cookies();
  await fs.writeFile(`state-${user.key}.json`, JSON.stringify({ cookies, user }, null, 2));
  await page.screenshot({ path: `shot-${user.key}-dashboard.png`, fullPage: false });
  const db = await page.evaluate(async () => {
    const r = await fetch('/2025/practice-day/public/scanner');
    return r.status;
  });
  out[user.key].authCheckStatus = db;
  await context.close();
}

await browser.close();
console.log(JSON.stringify(out, null, 2));
