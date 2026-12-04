import { chromium } from "playwright";
import fs from "node:fs";

const base = "http://localhost/2025/practice-day/public";
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const state = fs.existsSync(".tmp-planilha/state-C.json") ? ".tmp-planilha/state-C.json" : undefined;
const browser = await chromium.launch({ executablePath: chrome, headless: true });
const context = await browser.newContext({ storageState: state, viewport: { width: 1366, height: 900 }, locale: "pt-BR" });
const page = await context.newPage();
const errors = [];
page.on("pageerror", (e) => errors.push("pageerror: " + e.message));
page.on("console", (m) => { if (m.type() === "error") errors.push("console: " + m.text()); });

await page.goto(base + "/dashboard", { waitUntil: "networkidle" });
await page.waitForTimeout(3500);

const sw = await page.evaluate(async () => {
  const reg = await navigator.serviceWorker.getRegistration();
  return {
    controller: !!navigator.serviceWorker.controller,
    scope: reg ? reg.scope : null,
    active: reg && reg.active ? reg.active.state : null,
    waiting: reg && reg.waiting ? reg.waiting.state : null,
    script: reg && reg.active ? reg.active.scriptURL : null
  };
});
console.log("SW", JSON.stringify(sw, null, 2));

const cacheInfo = await page.evaluate(async () => {
  const keys = await caches.keys();
  const out = {};
  for (const key of keys) {
    const cache = await caches.open(key);
    const reqs = await cache.keys();
    out[key] = reqs.map((r) => new URL(r.url).pathname);
  }
  return out;
});
console.log("CACHES", Object.fromEntries(Object.entries(cacheInfo).map(([k, v]) => [k, v.length])));
console.log("CORE_HAS_OFFLINE", Object.entries(cacheInfo).some(([k,v]) => k.includes("-static-") && v.some(p => p.endsWith("/offline.html"))));
console.log("CORE_HAS_CDN", Object.entries(cacheInfo).some(([k,v]) => k.includes("-static-") && v.some(p => p.includes("bootstrap"))));

const cdp = await context.newCDPSession(page);
await cdp.send("Page.enable");
try {
  const manifest = await cdp.send("Page.getAppManifest");
  console.log("MANIFEST_URL", manifest.url);
  console.log("MANIFEST_ERRORS", JSON.stringify(manifest.errors || []));
  console.log("MANIFEST_PARSED_OK", !!manifest.data && manifest.data.includes("Practice Day"));
} catch (e) { console.log("MANIFEST_CDP_ERROR", e.message); }
try {
  const installability = await cdp.send("Page.getInstallabilityErrors");
  console.log("INSTALLABILITY", JSON.stringify(installability.installabilityErrors || installability));
} catch (e) { console.log("INSTALLABILITY_CDP_ERROR", e.message); }

const manifestLink = await page.evaluate(() => document.querySelector('link[rel="manifest"]')?.href || null);
const themeMeta = await page.evaluate(() => document.querySelector('meta[name="theme-color"]')?.content || null);
console.log("LINK", manifestLink, "THEME", themeMeta);

await page.goto(base + "/configuracoes", { waitUntil: "networkidle" });
await page.waitForTimeout(1200);
const settings = await page.evaluate(() => ({
  card: !!document.querySelector('#pwa-install-card'),
  button: document.querySelector('[data-pwa-install-slot] button')?.textContent.trim() || null,
  status: document.querySelector('[data-pwa-status]')?.textContent.trim() || null
}));
console.log("SETTINGS", JSON.stringify(settings));

// Offline test on a page already visited.
await page.goto(base + "/dashboard", { waitUntil: "networkidle" });
await page.waitForTimeout(800);
await context.setOffline(true);
let offlineTitle = "";
try { await page.reload({ waitUntil: "domcontentloaded", timeout: 15000 }); } catch (e) {}
await page.waitForTimeout(800);
offlineTitle = await page.title();
const offlineText = (await page.locator("body").innerText()).slice(0, 200).replace(/\s+/g, " ");
console.log("OFFLINE_VISITED_TITLE", offlineTitle);
console.log("OFFLINE_VISITED_TEXT", offlineText);

// Offline test on a page never visited (should show offline.html).
const page2 = await context.newPage();
let deepTitle = "";
try { await page2.goto(base + "/estatisticas", { waitUntil: "domcontentloaded", timeout: 15000 }); } catch (e) {}
await page2.waitForTimeout(800);
deepTitle = await page2.title();
const deepText = (await page2.locator("body").innerText()).slice(0, 200).replace(/\s+/g, " ");
console.log("OFFLINE_UNVISITED_TITLE", deepTitle);
console.log("OFFLINE_UNVISITED_TEXT", deepText);

await context.setOffline(false);
await page2.close();
await page.waitForTimeout(300);
const onlineTitle = await (async () => { await page.goto(base + "/dashboard", { waitUntil: "domcontentloaded" }); return page.title(); })();
console.log("ONLINE_AGAIN_TITLE", onlineTitle);

// Private caches should be removable through the SW message.
await page.evaluate(() => navigator.serviceWorker.controller?.postMessage({ type: "CLEAR_PRIVATE_CACHES" }));
await page.waitForTimeout(1200);
const afterClear = await page.evaluate(async () => (await caches.keys()));
console.log("CACHES_AFTER_CLEAR", afterClear);

console.log("ERRORS", JSON.stringify(errors, null, 2));
await context.close();
await browser.close();
