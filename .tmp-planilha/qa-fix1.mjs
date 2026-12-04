import fs from 'node:fs';
import path from 'node:path';
import {
  base, users, outDir, newBrowser, newPage, post, upload, shot, record, results,
  query, queryOne, sqlQuote, fileId, createDiscipline,
} from './qa-lib.mjs';

const existing = JSON.parse(fs.readFileSync(path.join(outDir, 'resultados-parte1.json'), 'utf8'));
const browser = await newBrowser();
const stateC = JSON.parse(fs.readFileSync('state-C.json', 'utf8'));
const stateD = JSON.parse(fs.readFileSync('state-D.json', 'utf8'));

async function withPage(state, fn) {
  const { context, page } = await newPage(browser, state);
  try {
    if (state) {
      await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
      if (page.url().includes('/login')) {
        const { login } = await import('./qa-lib.mjs');
        await login(page, state.user);
      }
    }
    return await fn(page, context);
  } finally { await context.close(); }
}

// CT-002
await withPage(null, async (page) => {
  await page.goto(base + '/cadastro', { waitUntil: 'domcontentloaded' });
  await page.fill('#nome', 'Duplicado Teste');
  await page.fill('#email', users.A.email);
  await page.fill('#senha', 'Teste1234');
  await page.fill('#confirmacao_senha', 'Teste1234');
  await Promise.all([
    page.waitForNavigation({ waitUntil: 'domcontentloaded' }),
    page.locator('form.auth-form button[type=submit]').click(),
  ]);
  const duplicateBody = await page.locator('body').innerText();
  const duplicateBlocked = /já (está|existe)|cadastrado|utilizado|e-mail.*uso/i.test(duplicateBody) && queryOne(`SELECT COUNT(*) FROM usuarios WHERE email=${sqlQuote(users.A.email)}`) === '1';
  const invalid = await post(page, '/cadastro', { nome: 'Inválido Teste', email: 'teste@', senha: 'Teste1234', confirmacao_senha: 'Teste1234' });
  const invalidBlocked = /inválid|informe um e-mail|válido/i.test(invalid.text) && queryOne(`SELECT COUNT(*) FROM usuarios WHERE email='teste@'`) === '0';
  const evidence = await shot(page, 'CT-002');
  record('CT-002', duplicateBlocked && invalidBlocked ? 'Passou' : 'Falhou',
    `E-mail duplicado bloqueado: ${duplicateBlocked}; e-mail inválido bloqueado: ${invalidBlocked}; mensagem do formato inválido: ${(invalid.text.match(/Informe um e-mail[^<]{0,80}/i)?.[0] || 'não localizada').trim()}`,
    evidence);
});

// CT-004
const bDiscipline = await withPage(stateD, async (page, context) => {
  const id = await createDiscipline(page, 'Disciplina Privada B', '#7c3aed', 'bi-book', users.B.email);
  await upload(context, page, 'Resumo.pdf', { disciplinaId: id, name: 'Privado_B.pdf' });
  return id;
});
const bFile = fileId('Privado_B.pdf', users.B.email);
const unauth = await withPage(null, async (page) => {
  const response = await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
  const evidence = await shot(page, 'CT-004', 'sem-login');
  return { status: response?.status(), url: page.url().replace(base, ''), evidence };
});
const cross = await withPage(stateC, async (page) => {
  const r1 = await page.goto(base + '/disciplinas/' + bDiscipline, { waitUntil: 'domcontentloaded' });
  const dStatus = r1?.status();
  const r2 = await page.goto(base + '/arquivos/visualizar/' + bFile, { waitUntil: 'domcontentloaded' });
  const fStatus = r2?.status();
  const evidence = await shot(page, 'CT-004');
  return { dStatus, fStatus, evidence };
});
const pass = unauth.url.includes('/login') && [403, 404].includes(cross.dStatus) && [403, 404].includes(cross.fStatus);
record('CT-004', pass ? 'Passou' : 'Falhou',
  `Sem login: HTTP ${unauth.status}, redirecionado para ${unauth.url}; Usuário C na disciplina do D: HTTP ${cross.dStatus}; arquivo do D: HTTP ${cross.fStatus}`,
  cross.evidence);

const byId = new Map(results.map((r) => [r.id, r]));
const merged = existing.map((r) => byId.get(r.id) ?? r);
fs.writeFileSync(path.join(outDir, 'resultados-parte1.json'), JSON.stringify(merged, null, 2), 'utf8');
console.log('Correções aplicadas.');
await browser.close();
