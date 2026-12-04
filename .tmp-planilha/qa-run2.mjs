import fs from 'node:fs';
import fsp from 'node:fs/promises';
import path from 'node:path';
import {
  base, users, outDir, fixtures,
  ensureDirs, newBrowser, newPage, login, post, shot, record, results,
  query, queryOne, sqlQuote, userId, fileId, disciplineId,
  createDiscipline, createTask, createNote, sha256,
} from './qa-lib.mjs';

await ensureDirs();
const browser = await newBrowser();
const stateA = JSON.parse(fs.readFileSync('state-C.json', 'utf8'));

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

let scanId = '';

// CT-014 — câmera, detecção de bordas e renomeação
await test('CT-014', async () => {
  await withPage(stateA, async (page, context) => {
    const d = await createDiscipline(page, 'Química', '#0891b2', 'bi-droplet');
    await page.goto(base + '/scanner', { waitUntil: 'domcontentloaded' });
    await page.locator('[data-camera-open]').first().click();
    let cameraOk = false;
    try {
      await page.waitForFunction(() => {
        const v = document.querySelector('[data-camera-video]');
        return v && !v.hidden && v.videoWidth > 0;
      }, { timeout: 10000 });
      cameraOk = true;
      await page.locator('[data-camera-capture]').click();
      await page.waitForSelector('.scan-thumb img', { timeout: 10000 });
    } catch (_) {
      cameraOk = false;
    }
    let capturePath = 'câmera integrada';
    if (!cameraOk) {
      await page.locator('[data-camera-files]').setInputFiles(path.join(fixtures, 'Foto_Teste.jpg'));
      await page.waitForSelector('.scan-thumb img', { timeout: 10000 });
      capturePath = 'seleção de arquivo (câmera indisponível na automação)';
    }
    await page.fill('#scan-title', 'Quadro_Aula02');
    await page.selectOption('#scan-discipline', d);
    const bodyText = await page.locator('body').innerText();
    const borderUi = /borda|detec(ç|�)ão autom|recorte|perspectiva|crop/i.test(bodyText);
    await Promise.all([
      page.waitForNavigation({ waitUntil: 'domcontentloaded' }),
      page.locator('[data-scan-submit]').click(),
    ]);
    const savedBody = await page.locator('body').innerText();
    scanId = queryOne(`SELECT id FROM digitalizacoes WHERE usuario_id=${sqlQuote(userId())} AND titulo='Quadro_Aula02' ORDER BY criado_em DESC LIMIT 1`) || '';
    const fileRow = query(`SELECT nome_original, extensao, disciplina_id FROM arquivos WHERE usuario_id=${sqlQuote(userId())} AND nome_original LIKE 'Quadro_Aula02.%' ORDER BY criado_em DESC LIMIT 1`)[0] ?? [];
    const evidence = await shot(page, 'CT-014');
    const savedInDiscipline = fileRow[2] === d;
    const renamed = (fileRow[0] || '').startsWith('Quadro_Aula02.');
    const pass = cameraOk && borderUi && renamed && savedInDiscipline;
    record('CT-014', pass ? 'Passou' : 'Falhou',
      `Captura por ${capturePath}; imagem "${fileRow[0] || 'não localizada'}" salva na disciplina Química: ${savedInDiscipline}; renomeação aplicada: ${renamed}; detecção automática de bordas na interface: ${borderUi}; galeria exibe a imagem: ${savedBody.includes('Quadro_Aula02')}`,
      evidence,
      borderUi ? '' : 'Não existe detecção/recorte automático de bordas; a captura salva a foto inteira.');
  });
});

// CT-015 — OCR e exportação para PDF
await test('CT-015', async () => {
  await withPage(stateA, async (page, context) => {
    await page.goto(base + '/scanner', { waitUntil: 'domcontentloaded' });
    const body = await page.locator('body').innerText();
    const ocrUi = /ocr|reconhecimento de texto|extrair texto/i.test(body);
    const pdfUi = /exportar (como )?pdf|gerar pdf|salvar como pdf/i.test(body);
    const ocrGet = scanId ? await context.request.get(base + '/scanner/' + scanId + '/ocr', { maxRedirects: 0 }) : null;
    const ocrPost = scanId ? await context.request.post(base + '/scanner/' + scanId + '/ocr', { form: { _csrf_token: 'x' }, maxRedirects: 0 }) : null;
    const pdfPost = scanId ? await context.request.post(base + '/scanner/' + scanId + '/pdf', { form: { _csrf_token: 'x' }, maxRedirects: 0 }) : null;
    const ocrRows = queryOne(`SELECT COUNT(*) FROM conteudos_ocr co JOIN paginas_digitalizacao p ON p.id=co.pagina_digitalizacao_id JOIN digitalizacoes s ON s.id=p.digitalizacao_id WHERE s.usuario_id=${sqlQuote(userId())} AND co.texto_extraido IS NOT NULL AND co.texto_extraido <> ''`);
    const evidence = await shot(page, 'CT-015');
    const pass = ocrUi && pdfUi && ocrRows !== '0';
    record('CT-015', pass ? 'Passou' : 'Falhou',
      `Botão/área de OCR na tela: ${ocrUi}; opção "Exportar como PDF": ${pdfUi}; GET /scanner/{id}/ocr: HTTP ${ocrGet?.status() ?? 'n/a'}; POST OCR: HTTP ${ocrPost?.status() ?? 'n/a'}; POST PDF: HTTP ${pdfPost?.status() ?? 'n/a'}; textos OCR gravados no banco: ${ocrRows}`,
      evidence,
      'O fluxo do scanner apenas salva a imagem; o wrapper TesseractOcr existe no código, mas não é chamado e não há exportação PDF.');
  });
});

// CT-016 — leitura de EPUB e progresso persistido
await test('CT-016', async () => {
  const epubId = fileId('Livro_Teste.epub');
  const lib = await withPage(stateA, async (page) => {
    await post(page, `/biblioteca/${epubId}/adicionar`, {});
    await page.goto(base + '/biblioteca', { waitUntil: 'domcontentloaded' });
    const body = await page.locator('body').innerText();
    await page.goto(base + '/arquivos/visualizar/' + epubId, { waitUntil: 'domcontentloaded' });
    await page.waitForFunction(() => {
      const el = document.querySelector('[data-epub-location]');
      return el && el.textContent && !/preparando/i.test(el.textContent);
    }, { timeout: 30000 }).catch(() => {});
    await page.waitForSelector('[data-reader-next]', { timeout: 15000 });
    let clicks = 0;
    for (let i = 0; i < 14; i += 1) {
      await page.locator('[data-reader-next]').click();
      clicks += 1;
      await page.waitForTimeout(450);
    }
    await page.waitForTimeout(1500);
    const location = (await page.locator('[data-epub-location]').innerText().catch(() => '')) || '';
    const progressLabel = (await page.locator('[data-reader-progress-label]').innerText().catch(() => '')) || '';
    const evidence = await shot(page, 'CT-016');
    return { body, clicks, location, progressLabel, evidence };
  });
  const progressRow = query(`SELECT progresso_porcentagem, cfi, pagina_atual, total_paginas FROM biblioteca WHERE arquivo_id=${sqlQuote(epubId)} LIMIT 1`)[0] ?? [];
  const savedPercent = Number(progressRow[0] || 0);
  const reopen = await withPage(stateA, async (page) => {
    await page.goto(base + '/biblioteca', { waitUntil: 'domcontentloaded' });
    const shelfBody = await page.locator('body').innerText();
    await page.goto(base + '/arquivos/visualizar/' + epubId, { waitUntil: 'domcontentloaded' });
    await page.waitForFunction(() => {
      const el = document.querySelector('[data-epub-location]');
      return el && el.textContent && !/preparando/i.test(el.textContent);
    }, { timeout: 30000 }).catch(() => {});
    const progressLabel = (await page.locator('[data-reader-progress-label]').innerText().catch(() => '')) || '';
    const location = (await page.locator('[data-epub-location]').innerText().catch(() => '')) || '';
    const evidence = await shot(page, 'CT-016', 'reaberto');
    return { shelfBody, progressLabel, location, evidence };
  });
  const continueLabel = /continuar leitura/i.test(reopen.shelfBody);
  const pass = savedPercent >= 40 && continueLabel;
  record('CT-016', pass ? 'Passou' : 'Falhou',
    `Livro na estante: ${lib.body.includes('Livro_Teste')}; ${lib.clicks} avanços no leitor; localização: "${lib.location}"; progresso exibido: ${lib.progressLabel}; salvo no banco: ${savedPercent}% (CFI ${progressRow[1] ? 'presente' : 'ausente'}); ao reabrir a estante: ${continueLabel ? 'botão "Continuar leitura"' : 'sem botão "Continuar leitura"'}; leitor reabriu em ${reopen.progressLabel} / "${reopen.location}"`,
    reopen.evidence,
    savedPercent >= 40 ? '' : 'O progresso não chegou ao patamar esperado durante a automação.');
});

// CT-017 — tarefa completa, calendário e checklist
await test('CT-017', async () => {
  await withPage(stateA, async (page, context) => {
    const d = await createDiscipline(page, 'Algoritmos', '#2563eb', 'bi-cpu');
    const due = '2026-12-10T14:30';
    const task = await createTask(page, {
      titulo: 'Entregar Trabalho',
      disciplina_id: d,
      prioridade: 'alta',
      status: 'a_fazer',
      data_vencimento: due,
      descricao: 'Trabalho de algoritmos com entrega semanal.',
      recorrente: '1',
    });
    const pdf = fileId('Resumo.pdf');
    await post(page, `/planner/${task}/anexar`, { arquivo_id: pdf });
    await post(page, `/planner/${task}/checklist`, { descricao: 'Revisar introdução' });
    const item = queryOne(`SELECT id FROM listas_checagem_tarefa WHERE tarefa_id=${sqlQuote(task)} ORDER BY id DESC LIMIT 1`) || '';
    await post(page, `/planner/${task}/checklist/${item}/toggle`, { concluido: '1' });
    const taskRow = query(`SELECT status, recorrente, data_vencimento FROM tarefas WHERE id=${sqlQuote(task)}`)[0] ?? [];
    const checklistDone = queryOne(`SELECT concluido FROM listas_checagem_tarefa WHERE id=${sqlQuote(item)}`);
    const attachments = queryOne(`SELECT COUNT(*) FROM anexos_tarefa WHERE tarefa_id=${sqlQuote(task)}`);
    const eventsResponse = await context.request.get(base + '/calendario/events?start=2026-12-01&end=2026-12-31');
    let eventsText = '';
    try { eventsText = await eventsResponse.text(); } catch (_) {}
    const inCalendar = eventsText.includes('Entregar Trabalho') && eventsText.includes('2026-12-10');
    await page.goto(base + '/planner', { waitUntil: 'domcontentloaded' });
    const plannerBody = await page.locator('body').innerText();
    const evidence = await shot(page, 'CT-017');
    const recurrenceRule = queryOne(`SELECT COUNT(*) FROM information_schema.columns WHERE table_schema='practice_day' AND table_name='tarefas' AND column_name IN ('recorrencia','regra_recorrencia','frequencia')`);
    const weekly = recurrenceRule !== '0';
    const statusUpdatedByChecklist = taskRow[0] === 'concluido';
    const pass = inCalendar && weekly && statusUpdatedByChecklist;
    record('CT-017', pass ? 'Passou' : 'Falhou',
      `Tarefa listada no Planner: ${plannerBody.includes('Entregar Trabalho')}; anexos: ${attachments}; checklist concluído: ${checklistDone === '1'}; apareceu no Calendário (10/12/2026): ${inCalendar}; status após checklist: ${taskRow[0] === 'concluido' ? 'concluído automaticamente' : 'permaneceu "' + taskRow[0] + '"'}; regra de recorrência semanal armazenável: ${weekly} (apenas flag booleana recorrente=${taskRow[1]})`,
      evidence,
      'Só existe a flag "Tarefa recorrente", sem periodicidade semanal; concluir item do checklist não altera o status da tarefa.');
  });
});

// CT-018 — lembrete antes do vencimento
await test('CT-018', async () => {
  await withPage(stateA, async (page, context) => {
    const d = disciplineId('Física');
    const pad = (n) => String(n).padStart(2, '0');
    const dueDate = new Date(Date.now() + 5 * 60 * 1000);
    const due = `${dueDate.getFullYear()}-${pad(dueDate.getMonth() + 1)}-${pad(dueDate.getDate())}T${pad(dueDate.getHours())}:${pad(dueDate.getMinutes())}`;
    const task = await createTask(page, {
      titulo: 'Lembrete CT-018',
      disciplina_id: d,
      prioridade: 'media',
      status: 'a_fazer',
      data_vencimento: due,
      descricao: 'Tarefa para validar lembrete.',
    });
    const feedResponse = await context.request.get(base + '/notificacoes/feed');
    const feedText = await feedResponse.text();
    const inFeed = feedText.includes('Lembrete CT-018');
    await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
    await page.locator('[data-bs-target="#modal-notifications"]').click();
    await page.waitForSelector('#modal-notifications.show', { timeout: 10000 }).catch(() => {});
    await page.waitForTimeout(1200);
    const modalBody = await page.locator('#modal-notifications').innerText().catch(() => '');
    const env = await page.evaluate(() => ({
      permission: typeof Notification !== 'undefined' ? Notification.permission : 'API ausente',
      sw: 'serviceWorker' in navigator ? true : false,
    }));
    const swCount = await page.evaluate(async () => {
      if (!('serviceWorker' in navigator)) return 0;
      return (await navigator.serviceWorker.getRegistrations()).length;
    });
    const evidence = await shot(page, 'CT-018');
    const pass = inFeed && env.permission === 'granted' && swCount > 0;
    record('CT-018', pass ? 'Passou' : 'Falhou',
      `Tarefa com vencimento ${due.replace('T', ' ')}; item no feed interno: ${inFeed}; modal exibe o lembrete: ${modalBody.includes('Lembrete CT-018')}; permissão de notificação do navegador: ${env.permission}; service workers registrados: ${swCount}; suporte a serviceWorker: ${env.sw}`,
      evidence,
      'Não há Web Push/service worker nem solicitação de permissão; o aviso existe apenas como feed interno consultado ao abrir o sistema.');
  });
});

// CT-019 — notas rápidas e pesquisa global multicritério
await test('CT-019', async () => {
  await withPage(stateA, async (page, context) => {
    const d = disciplineId('Física');
    await createNote(page, {
      titulo: 'Nota Termodinâmica CT-019',
      conteudo: 'A primeira lei da termodinâmica trata da conservação de energia.',
      disciplina_id: d,
    });
    const pdf = fileId('Resumo.pdf');
    await post(page, '/arquivos/tags', { nome: 'prova', cor: '#dc2626' });
    const tagId = queryOne(`SELECT id FROM tags WHERE usuario_id=${sqlQuote(userId())} AND nome='prova' ORDER BY id DESC LIMIT 1`) || '';
    await post(page, `/arquivos/${pdf}/tags`, { 'tags[]': tagId });
    const tagLinked = queryOne(`SELECT COUNT(*) FROM tags_arquivo WHERE arquivo_id=${sqlQuote(pdf)} AND tag_id=${sqlQuote(tagId)}`);

    const search = async (q) => {
      await page.goto(base + '/busca?q=' + encodeURIComponent(q), { waitUntil: 'domcontentloaded' });
      return page.locator('body').innerText();
    };
    const byName = await search('Resumo');
    const byDiscipline = await search('Física');
    const byTag = await search('prova');
    const byOcr = await search('Termodinâmica');
    const ocrStored = queryOne(`SELECT COUNT(*) FROM conteudos_ocr co JOIN paginas_digitalizacao p ON p.id=co.pagina_digitalizacao_id JOIN digitalizacoes s ON s.id=p.digitalizacao_id WHERE s.usuario_id=${sqlQuote(userId())} AND co.texto_extraido IS NOT NULL AND co.texto_extraido <> ''`);
    const evidence = await shot(page, 'CT-019');
    const fileByName = byName.includes('Resumo');
    const discByName = byDiscipline.includes('Física');
    const noteByWord = byOcr.includes('Nota Termodinâmica CT-019');
    const tagFound = byTag.includes('Resumo');
    const pass = fileByName && discByName && tagFound && noteByWord && ocrStored !== '0';
    record('CT-019', pass ? 'Passou' : 'Falhou',
      `Busca por nome "Resumo": ${fileByName}; busca por disciplina "Física": ${discByName}; busca pela tag "prova" (vinculada=${tagLinked}): ${tagFound}; busca por "Termodinâmica" retorna a nota: ${noteByWord}; retorna documento com OCR: ${ocrStored !== '0'} (textos OCR no banco: ${ocrStored})`,
      evidence,
      'A busca cobre nome, disciplina, notas e tarefas, mas ignora tags, categorias e conteúdo OCR.');
  });
});

// CT-020 — personalização, widgets, idioma e estatísticas
await test('CT-020', async () => {
  await withPage(stateA, async (page, context) => {
    const token = await page.evaluate(() => document.querySelector('meta[name="csrf-token"]')?.content || '');
    const multipart = {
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
    };
    const response = await context.request.post(base + '/configuracoes', { multipart, maxRedirects: 5 });
    await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
    await page.waitForTimeout(500);
    const attrs = await page.evaluate(() => ({
      lang: document.documentElement.lang,
      theme: document.documentElement.getAttribute('data-bs-theme'),
      bodyClass: document.body.className,
      primary: getComputedStyle(document.documentElement).getPropertyValue('--bs-primary').trim(),
      wallpaper: getComputedStyle(document.documentElement).getPropertyValue('--app-wallpaper').trim(),
      filesWidget: !!document.querySelector('[data-widget-type="arquivos"]'),
      mdTokens: ['--md-sys-color-primary', '--md-ref-palette-primary40'].some((v) => getComputedStyle(document.documentElement).getPropertyValue(v).trim() !== ''),
    }));
    const db = query(`SELECT modo_escuro, cor_primaria, tamanho_fonte, idioma, papel_parede FROM configuracoes_usuario WHERE usuario_id=${sqlQuote(userId())} LIMIT 1`)[0] ?? [];
    await page.goto(base + '/estatisticas', { waitUntil: 'domcontentloaded' });
    const statsBody = await page.locator('body').innerText();
    const statsEvidence = await shot(page, 'CT-020', 'estatisticas');
    await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
    const evidence = await shot(page, 'CT-020');
    const widgetHidden = attrs.filesWidget === false && queryOne(`SELECT visivel FROM widgets_dashboard WHERE usuario_id=${sqlQuote(userId())} AND tipo_widget='arquivos'`) === '0';
    const settingsApplied = attrs.theme === 'dark' && attrs.lang === 'en-US' && attrs.bodyClass.includes('app-font-lg') && attrs.primary.toLowerCase() === '#d97706' && attrs.wallpaper.includes('wallpaper');
    const statsOk = /estat|statistic|produtiv|study|desempenho|performance/i.test(statsBody);
    const pass = settingsApplied && widgetHidden && statsOk && attrs.mdTokens;
    record('CT-020', pass ? 'Passou' : 'Falhou',
      `Tema escuro: ${attrs.theme}; idioma: ${attrs.lang}; fonte grande: ${attrs.bodyClass.includes('app-font-lg')}; cor primária aplicada: ${attrs.primary}; wallpaper aplicado: ${attrs.wallpaper.includes('wallpaper')}; widget "Arquivos" ocultado: ${widgetHidden}; banco (modo_escuro=${db[0]}, idioma=${db[3]}, fonte=${db[2]}, wallpaper=${db[4] ? 'salvo' : 'vazio'}); estatísticas carregam: ${statsOk}; tokens Material Design 3 encontrados: ${attrs.mdTokens}`,
      evidence,
      attrs.mdTokens ? '' : 'A interface usa Bootstrap 5 e identidade própria; não há design tokens/componentes Material Design 3. Estatísticas em evidência separada: ' + path.basename(statsEvidence));

    // Reverter preferências visuais para os testes seguintes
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
  });
});

// CT-021 — histórico global de ações
await test('CT-021', async () => {
  await withPage(stateA, async (page, context) => {
    await page.goto(base + '/dashboard', { waitUntil: 'domcontentloaded' });
    const dashBody = await page.locator('body').innerText();
    const sidebarHistory = /histórico/i.test(dashBody);
    const historyResponse = await context.request.get(base + '/historico', { maxRedirects: 0 });
    const pdf = fileId('Resumo.pdf');
    await page.goto(base + '/arquivos/' + pdf + '/historico', { waitUntil: 'domcontentloaded' });
    const fileHistoryBody = await page.locator('body').innerText();
    const rows = queryOne(`SELECT COUNT(*) FROM historico_arquivo WHERE usuario_id=${sqlQuote(userId())}`);
    const evidence = await shot(page, 'CT-021');
    const pass = sidebarHistory && historyResponse.status() !== 404 && rows !== '0' && !/não encontrado|404/i.test(fileHistoryBody);
    record('CT-021', pass ? 'Passou' : 'Falhou',
      `Seção "Histórico" no menu/tela: ${sidebarHistory}; GET /historico: HTTP ${historyResponse.status()}; histórico por arquivo acessível: ${rows} registro(s) em historico_arquivo; a tela por arquivo contém registros: ${!fileHistoryBody.toLowerCase().includes('não encontrado')}`,
      evidence,
      'Não existe seção global de histórico do usuário; há apenas histórico de ações por arquivo.');
  });
});

await fsp.writeFile(path.join(outDir, 'resultados-parte2.json'), JSON.stringify(results, null, 2), 'utf8');
await browser.close();
console.log('PARTE 2 CONCLUÍDA: ' + results.length + ' casos');
