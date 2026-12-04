import fs from 'node:fs/promises';
import { FileBlob, SpreadsheetFile } from '@oai/artifact-tool';

const inputPath = 'C:/xampp/htdocs/2025/practice-day/projeto-Practice-Day-arquivos/Plano_de_Testes_Practice_Day.xlsx';
const input = await FileBlob.load(inputPath);
const workbook = await SpreadsheetFile.importXlsx(input);
const names = [];
for (const sheet of workbook.worksheets.items) names.push(sheet.name);
console.log('SHEETS:', JSON.stringify(names));

for (const name of names) {
  const sheet = workbook.worksheets.getItem(name);
  const used = sheet.getUsedRange(true);
  console.log('\n===== SHEET:', name, 'RANGE:', used?.address ?? 'n/a', '=====');
  const inspection = await workbook.inspect({
    kind: 'table',
    range: `${name}!A1:Z80`,
    include: 'values,formulas',
    tableMaxRows: 80,
    tableMaxCols: 26,
  });
  console.log(inspection.ndjson);
}
