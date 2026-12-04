import fs from 'node:fs/promises';
import { FileBlob, SpreadsheetFile } from '@oai/artifact-tool';

const inputPath = 'C:/xampp/htdocs/2025/practice-day/projeto-Practice-Day-arquivos/Plano_de_Testes_Practice_Day.xlsx';
const input = await FileBlob.load(inputPath);
const workbook = await SpreadsheetFile.importXlsx(input);

for (const name of ['Casos de Teste', 'Matriz Rastreabilidade']) {
  const sheet = workbook.worksheets.getItem(name);
  const used = sheet.getUsedRange(true);
  const addr = used.address;
  console.log('===', name, addr);
  const m = addr.match(/:?([A-Z]+)(\d+)$/);
  const rng = used.address;
  const vals = sheet.getRange(rng).values;
  for (let r = 0; r < vals.length; r++) {
    console.log(JSON.stringify(vals[r]));
  }
}
