import fs from 'node:fs/promises';
import { FileBlob, SpreadsheetFile } from '@oai/artifact-tool';

const inputPath = 'C:/xampp/htdocs/2025/practice-day/projeto-Practice-Day-arquivos/Plano_de_Testes_Practice_Day.xlsx';
const outputDir = 'C:/xampp/htdocs/2025/practice-day/outputs/01a240cc-dd9b-7e72-8828-a9a6e8922ef5';
const outputPath = `${outputDir}/Plano_de_Testes_Practice_Day_preenchido.xlsx`;

const results = [
  ['Falhou', 'O fluxo não atende ao resultado esperado: após cadastro, o controlador redireciona para Login, não para Dashboard. O uso de hash foi confirmado no código.', 'Cadastro não executado porque o banco local não está disponível.'],
  ['Bloqueado', 'O campo de e-mail usa validação HTML (type=email). A validação de duplicidade não pôde ser executada sem banco de dados.', 'Banco local indisponível para verificar e-mail duplicado.'],
  ['Bloqueado', 'Login com credenciais válidas não pôde ser concluído.', 'Banco local indisponível e não há conta de teste funcional.'],
  ['Bloqueado', 'Acesso direto a /dashboard sem sessão redirecionou para /login. O isolamento entre Usuários A e B não pôde ser validado.', 'Não há duas contas de teste utilizáveis sem banco de dados.'],
  ['Falhou', 'Não foi encontrada rota, tela ou fluxo de recuperação de senha por e-mail.', 'Requisito RF03 não implementado na navegação/rotas inspecionadas.'],
  ['Bloqueado', 'Criação e edição de disciplina não puderam ser executadas.', 'Banco local indisponível para autenticar e persistir a disciplina.'],
  ['Bloqueado', 'Obrigatoriedade de disciplina ao salvar itens não pôde ser exercitada.', 'Fluxo autenticado indisponível sem banco de dados.'],
  ['Falhou', 'A exclusão de pasta mantém arquivos na raiz, contrariando o esperado de remoção em cascata de arquivos e tarefas vinculados.', 'Constatado no controlador: mensagem informa que arquivos foram mantidos na raiz.'],
  ['Bloqueado', 'A estrutura de pastas/subpastas existe no código, mas não foi possível criar e navegar por ela.', 'Banco local indisponível para teste funcional autenticado.'],
  ['Bloqueado', 'Upload de PDF, EPUB, DOCX, TXT, PNG e JPG não pôde ser executado.', 'Fluxo autenticado e persistência de arquivos indisponíveis sem banco de dados.'],
  ['Bloqueado', 'Favoritar, listar favoritos e baixar arquivo não puderam ser executados.', 'Requer arquivo de teste persistido e sessão autenticada.'],
  ['Bloqueado', 'Exclusão para lixeira e restauração não puderam ser executadas.', 'Requer arquivo de teste e sessão autenticada.'],
  ['Falhou', 'Não foram encontradas opções nem rotas de compartilhamento por link ou versionamento sinalizadas como Em breve.', 'Recursos RF12 e RF30 não aparecem na interface/rotas inspecionadas.'],
  ['Bloqueado', 'A captura por câmera não pôde ser validada em dispositivo físico.', 'Câmera e respectiva permissão do navegador não foram disponibilizadas no ambiente.'],
  ['Bloqueado', 'OCR e exportação para PDF não puderam ser concluídos.', 'Requer imagem capturada e ambiente de OCR funcional com persistência.'],
  ['Bloqueado', 'Leitura e retomada de PDF/EPUB não puderam ser executadas.', 'Requer sessão, livros de teste e banco de dados funcional.'],
  ['Bloqueado', 'Criação de tarefa, recorrência, calendário e checklist não puderam ser executados.', 'Requer sessão autenticada e persistência em banco.'],
  ['Bloqueado', 'Não foi possível verificar lembrete de tarefa antes do vencimento.', 'Requer tarefa persistida, permissões de notificação e aguardar o horário configurado.'],
  ['Bloqueado', 'Notas e pesquisa global, incluindo OCR, não puderam ser validadas funcionalmente.', 'Requer dados de teste persistidos e sessão autenticada.'],
  ['Bloqueado', 'Temas, wallpaper, widgets, idioma e estatísticas não puderam ser alterados/validados.', 'Requer sessão autenticada e banco de dados funcional.'],
  ['Bloqueado', 'O histórico de arquivos existe em rota e interface, mas o registro cronológico de ações não pôde ser validado.', 'Requer ações persistidas por usuário autenticado.'],
  ['Falhou', 'Não há manifest, service worker nem uso de IndexedDB no projeto. O requisito de operação offline não foi atendido.', 'Busca estática não encontrou implementação de PWA/offline.'],
  ['Falhou', 'Não há implementação de sincronização pós-offline, backup em nuvem ou acesso multi-dispositivo.', 'Busca estática não encontrou PWA, sincronização ou integração de nuvem.'],
  ['Falhou', 'Não há implementação de sincronização offline nem política de resolução de conflitos entre dispositivos.', 'Busca estática não encontrou mecanismo de sincronização/conflitos.'],
  ['Falhou', 'Em 360x800, 768x1024 e 1920x1080 a tela de login não apresentou overflow horizontal. Porém, não há manifest/service worker e não foi possível testar Chrome, Edge, Firefox e Safari.', 'Responsividade parcial aprovada; PWA e compatibilidade cross-browser falharam.'],
  ['Bloqueado', 'A tela de login carregou sem overflow nas larguras testadas. Medição completa, teclado e leitor de tela não foram validados.', 'Não há acesso às telas autenticadas nem leitor de tela configurado no ambiente.'],
  ['Falhou', 'A verificação PHP não encontrou erros de sintaxe. A execução de tsc --noEmit falhou porque TypeScript/tsc não está instalado no projeto.', 'Não foi possível cumprir o critério de zero erros TypeScript; a revisão arquitetural não substitui esse build.'],
];

const input = await FileBlob.load(inputPath);
const workbook = await SpreadsheetFile.importXlsx(input);
const cases = workbook.worksheets.getItem('Casos de Teste');

for (let index = 0; index < results.length; index += 1) {
  const row = index + 2;
  const [status, outcome, evidence] = results[index];
  cases.getRange(`J${row}:N${row}`).values = [[
    status,
    outcome,
    'Yasmin Gabriélli da Come Silva',
    '04/12/2026',
    evidence,
  ]];
}

cases.getRange('K2:N28').format.wrapText = true;
cases.getRange('K2:N28').format.verticalAlignment = 'center';
cases.getRange('K2:K28').format.columnWidth = 48;
cases.getRange('L2:L28').format.columnWidth = 28;
cases.getRange('M2:M28').format.columnWidth = 16;
cases.getRange('N2:N28').format.columnWidth = 38;
cases.getRange('J2:N28').format.autofitRows();

workbook.recalculate();
const inspection = await workbook.inspect({
  kind: 'table',
  range: "Casos de Teste!I1:N28",
  include: 'values,formulas',
  tableMaxRows: 28,
  tableMaxCols: 6,
});
console.log(inspection.ndjson);

const preview = await workbook.render({
  sheetName: 'Casos de Teste',
  range: 'I1:N28',
  scale: 1,
  format: 'png',
});
await fs.mkdir(outputDir, { recursive: true });
await fs.writeFile(`${outputDir}/preview-casos-de-teste.png`, new Uint8Array(await preview.arrayBuffer()));

const output = await SpreadsheetFile.exportXlsx(workbook);
await output.save(outputPath);
console.log(outputPath);
