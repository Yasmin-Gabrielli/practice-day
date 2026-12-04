import { chromium } from "playwright";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";

const base = "http://localhost/2025/practice-day/public";
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const state = JSON.parse(fs.readFileSync(".tmp-planilha/state-C.json", "utf8"));
const userDataDir = fs.mkdtempSync(path.join(os.tmpdir(), "pd-pwa-"));

const context = await chromium.launchPersistentContext(userDataDir, {
  executablePath: chrome,
  headless: true,
  viewport: { width: 1366, height: 900 },
  locale: "pt-BR"
});
if (state.cookies?.length) await context.addCookies(state.cookies);
const page = await context.newPage();
const errors = [];
page.on("pageerror", (e) => errors.push("pageerror: " + e.message));
page.on("console", (m) => { if (m.type() === "error") errors.push("console: " + m.text()); });

await page.goto(base + "/dashboard", { waitUntil: "networkidle" });
await page.waitForTimeout(3000);
const cdp = await context.newCDPSession(page);
await cdp.send("Page.enable");
const sw = await page.evaluate(async () => {
  const reg = await navigator.serviceWorker.getRegistration();
  return { controller: !!navigator.serviceWorker.controller, scope: reg?.scope || null, active: reg?.active?.state || null };
});
console.log("SW", JSON.stringify(sw));
try {
  const m = await cdp.send("Page.getAppManifest");
  console.log("MANIFEST", m.url, "errors=", JSON.stringify(m.errors || []));
} catch (e) { console.log("MANIFEST_ERR", e.message); }
try {
  const i = await cdp.send("Page.getInstallabilityErrors");
  console.log("INSTALLABILITY", JSON.stringify(i.installabilityErrors || i));
} catch (e) { console.log("INSTALLABILITY_ERR", e.message); }

const routes = ["/", "/dashboard", "/disciplinas", "/arquivos", "/favoritos", "/lixeira", "/biblioteca", "/scanner", "/planner", "/calendario", "/notas", "/pomodoro", "/estatisticas", "/notificacoes", "/configuracoes"];
const routeResults = [];
for (const route of routes) {
  const r = await page.goto(base + route, { waitUntil: "domcontentloaded", timeout: 30000 }).catch((e) => null);
  await page.waitForTimeout(250);
  routeResults.push({ route, status: r ? r.status() : "ERR", title: await page.title() });
}
console.log("ROUTES", JSON.stringify(routeResults, null, 2));

await page.goto(base + "/configuracoes", { waitUntil: "networkidle" });
await page.waitForTimeout(1000);
console.log("SETTINGS_CARD", await page.locator("#pwa-install-card").count(), "BUTTONS", await page.locator("[data-pwa-install-slot] button").count());
await page.locator("[data-pwa-install-slot] button").first().click();
await page.waitForTimeout(400);
console.log("DIALOG", await page.locator(".pwa-dialog").count(), "FOCUS", await page.evaluate(() => document.activeElement?.className || document.activeElement?.tagName));
await page.keyboard.press("Escape");
await page.waitForTimeout(300);
console.log("DIALOG_AFTER_ESC", await page.locator(".pwa-dialog").count());

await page.evaluate(() => window.dispatchEvent(new Event("offline")));
await page.waitForTimeout(400);
console.log("OFFLINE_CHIP", await page.locator("[data-pwa-offline]").count());
await page.evaluate(() => window.dispatchEvent(new Event("online")));
await page.waitForTimeout(400);
console.log("OFFLINE_CHIP_AFTER_ONLINE", await page.locator("[data-pwa-offline]").count());

console.log("ERRORS", JSON.stringify(errors, null, 2));
await context.close();
fs.rmSync(userDataDir, { recursive: true, force: true });
