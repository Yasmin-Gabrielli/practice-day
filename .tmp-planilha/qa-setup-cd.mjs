import fs from 'node:fs/promises';
import { chromium } from 'playwright';

const base = 'http://localhost/2025/practice-day/public';
const chrome = 'C:/Program Files/Google/Chrome/Application/chrome.exe';
const users = [
  { key: 'C', nome: 'QA Yasmin C', email: 'qa.c@practiceday.test', senha: 'Teste1234' },
  { key: 'D', nome: 'QA Yasmin D', email: 'qa.d@practiceday.test', senha: 'Teste1234' },
];

const browser = await chromium.launch({ executablePath: chrome, headless: true });
const out = {};
for (const user of users) {
  const context = await browser.newContext();
  const page = await context.newPage();
  await page.goto(base + '/cadastro', { waitUntil: 'domcontentloaded' });
  const body = await page.locator('body').innerText();
  if (body.includes('Criar conta')) {
    await page.fill('#nome', user.nome);
    await page.fill('#email', user.email);
    await page.fill('#senha', user.senha);
    await page.fill('#confirmacao_senha', user.senha);
    await Promise.all([
      page.waitForNavigation({ waitUntil: 'domcontentloaded' }),
      page.locator('form.auth-form button[type=submit]').click(),
    ]);
  }
  await page.goto(base + '/login', { waitUntil: 'domcontentloaded' });
  if (page.url().includes('/login')) {
    await page.fill('#email', user.email);
    await page.fill('#senha', user.senha);
    await Promise.all([
      page.waitForNavigation({ waitUntil: 'domcontentloaded' }),
      page.locator('form.auth-form button[type=submit]').click(),
    ]);
  }
  out[user.key] = { url: page.url(), body: (await page.locator('body').innerText()).slice(0, 120) };
  const cookies = await context.cookies();
  await fs.writeFile(`state-${user.key}.json`, JSON.stringify({ cookies, user }, null, 2));
  await context.close();
}
await browser.close();
console.log(JSON.stringify(out, null, 2));
