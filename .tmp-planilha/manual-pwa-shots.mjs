import { chromium } from "playwright";
import fs from "node:fs";

const base = "http://localhost/2025/practice-day/public";
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const state = fs.existsSync(".tmp-planilha/state-C.json") ? ".tmp-planilha/state-C.json" : undefined;
const browser = await chromium.launch({ executablePath: chrome, headless: true });
const context = await browser.newContext({ storageState: state, viewport: { width: 1366, height: 1000 }, locale: "pt-BR", colorScheme: "light" });
const page = await context.newPage();
await page.goto(base + "/configuracoes", { waitUntil: "networkidle" });
await page.waitForTimeout(1500);
const card = page.locator("#pwa-install-card");
await card.scrollIntoViewIfNeeded();
await page.waitForTimeout(500);
await card.screenshot({ path: "outputs/manual-utilizacao/imagens/20-pwa-instalacao.png" });
console.log("card ok", await card.boundingBox());

await page.locator("[data-pwa-install-slot] button").first().click();
await page.waitForTimeout(600);
const dialog = page.locator(".pwa-dialog-backdrop");
if (await dialog.count()) {
  await dialog.screenshot({ path: "outputs/manual-utilizacao/imagens/21-pwa-instrucoes.png" });
  console.log("dialog ok", await dialog.boundingBox());
} else {
  console.log("dialog not shown");
}
await context.close();
await browser.close();
