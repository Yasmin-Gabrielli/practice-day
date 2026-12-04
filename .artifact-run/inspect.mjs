import fs from "node:fs/promises";
import { FileBlob, SpreadsheetFile } from "@oai/artifact-tool";

const inputPath = "../projeto-Practice-Day-arquivos/Plano_de_Testes_Practice_Day.xlsx";
const outputDir = "../.tmp-planilha";
await fs.mkdir(outputDir, { recursive: true });
const input = await FileBlob.load(inputPath);
const workbook = await SpreadsheetFile.importXlsx(input);

const overview = await workbook.inspect({
  kind: "workbook,sheet,table",
  maxChars: 16000,
  tableMaxRows: 50,
  tableMaxCols: 20,
  tableMaxCellChars: 180,
});
console.log(overview.ndjson);
for (const sheet of workbook.worksheets.items) {
  const used = sheet.getUsedRange();
  const address = used?.address ?? "A1";
  const region = await workbook.inspect({
    kind: "table",
    sheetId: sheet.name,
    range: address,
    include: "values,formulas",
    maxChars: 30000,
    tableMaxRows: 300,
    tableMaxCols: 30,
    tableMaxCellChars: 200,
  });
  console.log(`--- ${sheet.name} ${address} ---`);
  console.log(region.ndjson);
  const preview = await workbook.render({ sheetName: sheet.name, autoCrop: "all", scale: 1.5, format: "png" });
  await fs.writeFile(`${outputDir}/${sheet.name.replaceAll(/[^a-zA-Z0-9_-]/g, "_")}.png`, new Uint8Array(await preview.arrayBuffer()));
}
