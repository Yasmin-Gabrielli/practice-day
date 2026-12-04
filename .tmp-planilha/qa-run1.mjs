import fs from 'node:fs';
import fsp from 'node:fs/promises';
import path from 'node:path';
import {
  base, chrome, users, outDir, evidenceDir, fixtures,
  ensureDirs, newBrowser, newPage, login, post, upload, shot, record, results,
  query, queryOne, sqlQuote, userId, disciplineId, fileId, taskId, noteId, folderId,
  createDiscipline, createFolder, createTask, createNote, sha256,
} from './qa-lib.mjs';

await ensureDirs();
const browser = await newBrowser();
const stateA = JSON.parse(fs.readFileSync('state-C.json', 'utf8'));
const stateB = JSON.parse(fs.readFileSync('state-D.json', 'utf8'));

async function withPage(state, fn) {
  const { context, page } = await newPage(browser, state);
  try {
    if (state) {
      await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
      if (page.url().includes('/login')) await login(page, state.user);
    }
    return await fn(page, context);
  } finally { await context.close(); }
}

async function test(id, fn) {
  try {
    await fn();
  } catch (error) {
    console.error(`[${id}] ERRO`, error);
    try {
      const { context, page } = await newPage(browser, stateA);
      await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
      const file = await shot(page, id, 'erro');
      record(id, 'Bloqueado', 'Execução interrompida por erro de automação: ' + error.message, file);
      await context.close();
    } catch (_) {
      record(id, 'Bloqueado', 'Execução interrompida por erro: ' + error.message, '');
    }
  }
}

// CT-001 — cadastro de novo usuário
await test('CT-001', async () => {
  const email = `qa.ct001.${Date.now()}@practiceday.test`;
  const senha = 'Teste1234';
  await withPage(null, async (page) => {
    await page.goto(base + '/cadastro', { waitUntil: 'domcontentloaded' });
    await page.fill('#nome', 'QA CT001');
    await page.fill('#email', email);
    await page.fill('#senha', senha);
    await page.fill('#confirmacao_senha', senha);
    await Promise.all([
      page.waitForNavigation({ waitUntil: 'domcontentloaded' }),
      page.locator('form.auth-form button[type=submit]').click(),
    ]);
    const finalUrl = page.url();
    const body = await page.locator('body').innerText();
    const hash = queryOne(`SELECT CONCAT(LEFT(senha_hash,7),'|',LENGTH(senha_hash)) FROM usuarios WHERE email=${sqlQuote(email)}`);
    const evidence = await shot(page, 'CT-001');
    const pass = finalUrl.includes('/dashboard') && String(hash).startsWith('$2y$10$|60');
    record('CT-001', pass ? 'Passou' : 'Falhou',
      `Conta criada; hash ${hash}; redirecionamento final: ${finalUrl.replace(base, '')}; aviso: ${body.includes('Conta criada') ? 'Conta criada. Entre com seu e-mail e senha.' : 'não localizado'}`,
      evidence,
      pass ? '' : 'Critério previa redirecionamento ao Dashboard; o sistema redireciona para /login.');
  });
});

// CT-002 — duplicidade e formato inválido
await test('CT-002', async () => {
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
    const invalid = await post(page, '/cadastro', { nome: 'Inválido Teste', email: 'teste@', senha: 'Teste1234', confirmacao_senha: 'Teste1234' });
    const duplicateBlocked = /já (está|existe)|cadastrado|utilizado|e-mail.*uso/i.test(duplicateBody);
    const invalidBlocked = /inválid|informe um e-mail|válido/i.test(invalid.text);
    const evidence = await shot(page, 'CT-002');
    record('CT-002', duplicateBlocked && invalidBlocked ? 'Passou' : 'Falhou',
      `E-mail duplicado bloqueado: ${duplicateBlocked}; e-mail inválido bloqueado: ${invalidBlocked}; mensagem inválida: ${invalid.text.replace(/<[^>]+>/g, ' ').match(/E-mail[^<]{0,120}/i)?.[0]?.trim() || 'não localizada'}`,
      evidence);
  });
});

// CT-003 — login válido
await test('CT-003', async () => {
  await withPage(null, async (page) => {
    await login(page, users.A);
    const body = await page.locator('body').innerText();
    const evidence = await shot(page, 'CT-003');
    const pass = page.url().includes('/dashboard') && body.includes(users.A.nome);
    record('CT-003', pass ? 'Passou' : 'Falhou', `Login efetuado; URL: ${page.url().replace(base, '')}; nome do usuário visível: ${body.includes(users.A.nome)}`, evidence);
  });
});

// CT-004 — acesso sem autenticação e a dados de terceiros
await test('CT-004', async () => {
  const bDiscipline = await withPage(stateB, async (page, context) => {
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

  const cross = await withPage(stateA, async (page) => {
    const r1 = await page.goto(base + '/disciplinas/' + bDiscipline, { waitUntil: 'domcontentloaded' });
    const dStatus = r1?.status();
    const r2 = await page.goto(base + '/arquivos/visualizar/' + bFile, { waitUntil: 'domcontentloaded' });
    const fStatus = r2?.status();
    const evidence = await shot(page, 'CT-004');
    return { dStatus, fStatus, evidence };
  });

  const pass = unauth.url.includes('/login') && [403, 404].includes(cross.dStatus) && [403, 404].includes(cross.fStatus);
  record('CT-004', pass ? 'Passou' : 'Falhou',
    `Sem login: HTTP ${unauth.status}, redirecionado para ${unauth.url}; Usuário A na disciplina do B: HTTP ${cross.dStatus}; arquivo do B: HTTP ${cross.fStatus}`,
    cross.evidence);
});

// CT-005 — recuperação de senha
await test('CT-005', async () => {
  await withPage(null, async (page) => {
    await page.goto(base + '/login', { waitUntil: 'domcontentloaded' });
    const body = await page.locator('body').innerText();
    const response = await page.request.get(base + '/recuperar-senha', { maxRedirects: 0 });
    const evidence = await shot(page, 'CT-005');
    const hasLink = /esqueci|recuperar|recuperação/i.test(body);
    record('CT-005', hasLink || response.status() === 200 ? 'Passou' : 'Falhou',
      `Link de recuperação na tela de login: ${hasLink}; GET /recuperar-senha: HTTP ${response.status()}`,
      evidence,
      'Não existe rota/tela de recuperação de senha no sistema.');
  });
});

// CT-006 — criar e editar disciplina
await test('CT-006', async () => {
  await withPage(stateA, async (page) => {
    await page.goto(base + '/disciplinas', { waitUntil: 'domcontentloaded' });
    await page.locator('button[data-bs-target="#new-discipline"]').first().click();
    await page.locator('#new-discipline.show').waitFor();
    await page.fill('#new-discipline #nome', 'Matemática');
    await page.locator('#new-discipline button[type=submit]').click();
    await page.waitForLoadState('domcontentloaded');
    const id = disciplineId('Matemática');
    await post(page, `/disciplinas/${id}/editar`, { nome: 'Cálculo I', cor: '#2563eb', icone: 'bi-calculator' });
    await page.goto(base + '/disciplinas/' + id, { waitUntil: 'domcontentloaded' });
    const body = await page.locator('body').innerText();
    const evidence = await shot(page, 'CT-006');
    const pass = body.includes('Cálculo I') && !!id;
    record('CT-006', pass ? 'Passou' : 'Falhou', `Disciplina criada como "Matemática" e editada para "Cálculo I": ${body.includes('Cálculo I')}; ID ${id}`, evidence);
  });
});

// CT-007 — vínculo obrigatório com disciplina
await test('CT-007', async () => {
  await withPage(stateA, async (page, context) => {
    await upload(context, page, 'Resumo.pdf', { name: 'SemDisciplina_CT007.pdf' });
    const task = await createTask(page, { titulo: 'Tarefa sem disciplina CT-007', disciplina_id: '', prioridade: 'media', status: 'a_fazer', descricao: 'Teste de vínculo obrigatório', data_vencimento: '' });
    const note = await createNote(page, { titulo: 'Nota sem disciplina CT-007', conteudo: 'Nota criada sem disciplina durante o teste.', disciplina_id: '' });
    const f = fileId('SemDisciplina_CT007.pdf');
    const fileNull = queryOne(`SELECT disciplina_id IS NULL FROM arquivos WHERE id=${sqlQuote(f)}`) === '1';
    const taskNull = queryOne(`SELECT disciplina_id IS NULL FROM tarefas WHERE id=${sqlQuote(task)}`) === '1';
    const noteNull = queryOne(`SELECT disciplina_id IS NULL FROM notas WHERE id=${sqlQuote(note)}`) === '1';
    await page.goto(base + '/arquivos', { waitUntil: 'domcontentloaded' });
    const body = await page.locator('body').innerText();
    const evidence = await shot(page, 'CT-007');
    const pass = !(fileNull && taskNull && noteNull);
    record('CT-007', pass ? 'Passou' : 'Falhou',
      `Arquivo, tarefa e nota foram salvos sem disciplina (disciplina nula: arquivo=${fileNull}, tarefa=${taskNull}, nota=${noteNull}); item visível em /arquivos: ${body.includes('SemDisciplina_CT007')}`,
      evidence,
      'O sistema não exige disciplina; os selects possuem a opção "Sem disciplina".');
  });
});

// CT-008 — exclusão de disciplina com impacto em cascata
await test('CT-008', async () => {
  await withPage(stateA, async (page, context) => {
    const d = await createDiscipline(page, 'História', '#b45309');
    await upload(context, page, 'Resumo.pdf', { disciplinaId: d, name: 'Historia_Arquivo1.pdf' });
    await upload(context, page, 'Anotacoes.txt', { disciplinaId: d, name: 'Historia_Arquivo2.txt' });
    const task = await createTask(page, { titulo: 'Tarefa História CT-008', disciplina_id: d, prioridade: 'alta', status: 'a_fazer', descricao: '', data_vencimento: '' });
    await page.goto(base + '/disciplinas/' + d, { waitUntil: 'domcontentloaded' });
    await page.locator('button[data-bs-target="#delete-discipline"]').click();
    await page.locator('#delete-discipline.show').waitFor();
    const modalText = await page.locator('#delete-discipline .modal-body').innerText();
    const evidence = await shot(page, 'CT-008');
    await page.locator('#delete-discipline button[type=submit]').click();
    await page.waitForLoadState('domcontentloaded');
    const f1 = fileId('Historia_Arquivo1.pdf');
    const f2 = fileId('Historia_Arquivo2.txt');
    const filesRemain = queryOne(`SELECT COUNT(*) FROM arquivos WHERE id IN (${sqlQuote(f1)},${sqlQuote(f2)}) AND disciplina_id IS NULL`);
    const taskRemains = queryOne(`SELECT disciplina_id IS NULL FROM tarefas WHERE id=${sqlQuote(task)}`);
    const dExists = queryOne(`SELECT COUNT(*) FROM disciplinas WHERE id=${sqlQuote(d)}`);
    const warnsCascade = /serão apagados|serão removidos|excluídos em cascata/i.test(modalText) && !/não serão apagados/i.test(modalText);
    const pass = warnsCascade && filesRemain === '0' && taskRemains !== '1';
    record('CT-008', pass ? 'Passou' : 'Falhou',
      `Modal informa: "${modalText.replace(/\s+/g, ' ').trim().slice(0, 220)}"; após excluir: disciplina existe=${dExists}, arquivos mantidos sem disciplina=${filesRemain}/2, tarefa mantida sem disciplina=${taskRemains === '1'}`,
      evidence,
      'O comportamento é o oposto do esperado: os itens permanecem no perfil sem disciplina.');
  });
});

// CT-009 — pastas e subpastas (categorias)
await test('CT-009', async () => {
  await withPage(stateA, async (page) => {
    const d = await createDiscipline(page, 'Física', '#0891b2');
    await createFolder(page, '1º Semestre', d);
    const root = folderId('1º Semestre', 'Física');
    await createFolder(page, 'Listas', d, root);
    const sub = folderId('Listas', 'Física');
    await page.goto(base + '/arquivos?disciplina=' + d, { waitUntil: 'domcontentloaded' });
    const rootVisible = (await page.locator('body').innerText()).includes('1º Semestre');
    await page.goto(base + '/arquivos?pasta=' + root, { waitUntil: 'domcontentloaded' });
    const subVisible = (await page.locator('body').innerText()).includes('Listas');
    const body = await page.locator('body').innerText();
    const categoryUi = /categoria/i.test(body);
    const evidence = await shot(page, 'CT-009');
    const pass = rootVisible && subVisible && categoryUi;
    record('CT-009', pass ? 'Passou' : 'Falhou',
      `Pasta raiz "1º Semestre" visível: ${rootVisible}; subpasta "Listas" visível: ${subVisible}; interface de categorias encontrada: ${categoryUi}`,
      evidence,
      'Pastas e subpastas funcionam, mas não existe módulo de categorias (apenas tags).');
  });
});

// CT-010 — upload dos seis formatos
await test('CT-010', async () => {
  await withPage(stateA, async (page, context) => {
    const d = disciplineId('Física');
    for (const f of ['Resumo.pdf', 'Livro_Teste.epub', 'Documento_Teste.docx', 'Anotacoes.txt', 'Imagem_Teste.png', 'Foto_Teste.jpg']) {
      await upload(context, page, f, { disciplinaId: d });
    }
    const count = queryOne(`SELECT COUNT(DISTINCT nome_original) FROM arquivos WHERE usuario_id=${sqlQuote(userId())} AND disciplina_id=${sqlQuote(d)} AND nome_original IN ('Resumo.pdf','Livro_Teste.epub','Documento_Teste.docx','Anotacoes.txt','Imagem_Teste.png','Foto_Teste.jpg') AND excluido=0`);
    await page.goto(base + '/arquivos?disciplina=' + d, { waitUntil: 'domcontentloaded' });
    const body = await page.locator('body').innerText();
    const found = ['Resumo', 'Livro', 'Documento', 'Anotacoes', 'Imagem', 'Foto'].filter((term) => body.includes(term));
    const evidence = await shot(page, 'CT-010');
    record('CT-010', count === '6' ? 'Passou' : 'Falhou', `Arquivos distintos gravados: ${count}/6; formatos visíveis na interface: ${found.join(', ')}`, evidence);
  });
});

// CT-011 — favoritar e baixar
await test('CT-011', async () => {
  await withPage(stateA, async (page, context) => {
    const f = fileId('Resumo.pdf');
    await page.goto(base + '/arquivos?disciplina=' + disciplineId('Física'), { waitUntil: 'domcontentloaded' });
    const card = page.locator('article.file-card', { hasText: 'Resumo' }).first();
    await card.locator('button[title="Favoritar arquivo"]').click();
    await page.waitForLoadState('domcontentloaded');
    await page.goto(base + '/favoritos', { waitUntil: 'domcontentloaded' });
    const favBody = await page.locator('body').innerText();
    const download = await context.request.get(base + '/arquivos/' + f + '/download');
    const bodyBuffer = await download.body();
    const original = fs.readFileSync(path.join(fixtures, 'Resumo.pdf'));
    const matches = sha256(bodyBuffer) === sha256(original);
    const evidence = await shot(page, 'CT-011');
    const pass = favBody.includes('Resumo') && download.status() === 200 && matches;
    record('CT-011', pass ? 'Passou' : 'Falhou', `Favorito listado: ${favBody.includes('Resumo')}; download HTTP ${download.status()}; bytes ${bodyBuffer.length}/${original.length}; hash idêntico: ${matches}`, evidence);
  });
});

// CT-012 — lixeira e restauração
await test('CT-012', async () => {
  await withPage(stateA, async (page, context) => {
    const d = await createDiscipline(page, 'Biologia', '#15803d');
    await upload(context, page, 'Resumo.pdf', { disciplinaId: d, name: 'Aula01.pdf' });
    const f = fileId('Aula01.pdf');
    await post(page, `/arquivos/${f}/excluir`, {});
    const trash = queryOne(`SELECT excluido FROM arquivos WHERE id=${sqlQuote(f)}`);
    await page.goto(base + '/lixeira', { waitUntil: 'domcontentloaded' });
    const trashBody = await page.locator('body').innerText();
    const evidence = await shot(page, 'CT-012');
    await post(page, `/lixeira/${f}/restaurar`, {});
    const restored = query(`SELECT excluido, disciplina_id FROM arquivos WHERE id=${sqlQuote(f)}`)[0] ?? [];
    await page.goto(base + '/arquivos?disciplina=' + d, { waitUntil: 'domcontentloaded' });
    const restoredBody = await page.locator('body').innerText();
    const [excluido, disc] = restored;
    const pass = trash === '1' && trashBody.includes('Aula01') && excluido === '0' && disc === d && restoredBody.includes('Aula01');
    record('CT-012', pass ? 'Passou' : 'Falhou', `Na lixeira: ${trashBody.includes('Aula01')} (flag excluido=${trash}); após restaurar: flag=${excluido}, disciplina preservada=${disc === d}; visível novamente em Biologia: ${restoredBody.includes('Aula01')}`, evidence);
  });
});

// CT-013 — compartilhamento e versionamento (escopo futuro)
await test('CT-013', async () => {
  await withPage(stateA, async (page) => {
    const f = fileId('Resumo.pdf');
    await page.goto(base + '/arquivos?disciplina=' + disciplineId('Física'), { waitUntil: 'domcontentloaded' });
    const card = page.locator('article.file-card', { hasText: 'Resumo' }).first();
    await card.locator('button[data-bs-toggle="dropdown"]').click();
    await page.waitForTimeout(400);
    const body = await page.locator('body').innerText();
    const hasShare = /compartilhar/i.test(body);
    const hasVersion = /vers(ã|õ)es|versionamento/i.test(body);
    const hasSoon = /em breve/i.test(body);
    const evidence = await shot(page, 'CT-013');
    const pass = (hasShare || hasVersion) && hasSoon;
    record('CT-013', pass ? 'Passou' : 'Falhou',
      `Opção "Compartilhar": ${hasShare}; opção de "Versões/Versionamento": ${hasVersion}; sinalização "Em breve": ${hasSoon}; histórico de ações por arquivo existe: ${body.includes('histórico')}`,
      evidence,
      'Compartilhamento e versionamento não aparecem nem como placeholders; há apenas histórico de ações do arquivo.');
  });
});

await fsp.writeFile(path.join(outDir, 'resultados-parte1.json'), JSON.stringify(results, null, 2), 'utf8');
await browser.close();
console.log('PARTE 1 CONCLUÍDA: ' + results.length + ' casos');
