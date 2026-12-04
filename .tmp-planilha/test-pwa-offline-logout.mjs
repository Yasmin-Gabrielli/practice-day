import { chromium } from "playwright";
const base = "http://localhost/2025/practice-day/public";
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const browser = await chromium.launch({ executablePath: chrome, headless: true });
const context = await browser.newContext({ viewport: { width: 1366, height: 900 }, locale: "pt-BR" });
const page = await context.newPage();
const errors = [];
page.on("pageerror", (e) => errors.push("pageerror: " + e.message));
page.on("console", (m) => { if (m.type() === "error") errors.push("console: " + m.text()); });

await page.goto(base + "/login", { waitUntil: "domcontentloaded" });
await page.locator("#email").fill("qa.c@practiceday.test");
await page.locator("#senha").fill("Teste1234");
await Promise.all([
  page.waitForNavigation({ waitUntil: "domcontentloaded" }),
  page.locator("form.auth-form button[type=submit]").click()
]);
await page.waitForTimeout(1500);
await page.reload({ waitUntil: "networkidle" });
await page.waitForTimeout(2500);
console.log("CONTROLLER", await page.evaluate(() => !!navigator.serviceWorker.controller));

for (const route of ["/dashboard", "/planner", "/notas", "/biblioteca"]) {
  await page.goto(base + route, { waitUntil: "networkidle" });
  await page.waitForTimeout(400);
}
const cacheInfo = await page.evaluate(async () => {
  const out = {};
  for (const key of await caches.keys()) {
    const cache = await caches.open(key);
    out[key] = (await cache.keys()).length;
  }
  return out;
});
console.log("CACHES_BEFORE", JSON.stringify(cacheInfo));

// Offline: visited page should load, unvisited should show offline page.
await page.goto(base + "/dashboard", { waitUntil: "networkidle" });
await page.waitForTimeout(600);
await context.setOffline(true);
await page.waitForTimeout(700);
console.log("OFFLINE_CHIP", await page.locator("[data-pwa-offline]").count());
let title1 = "";
try { await page.reload({ waitUntil: "domcontentloaded", timeout: 15000 }); } catch (_) {}
await page.waitForTimeout(500);
title1 = await page.title();
console.log("OFFLINE_VISITED", title1);

const page2 = await context.newPage();
let title2 = "";
try { await page2.goto(base + "/estatisticas", { waitUntil: "domcontentloaded", timeout: 15000 }); } catch (_) {}
await page2.waitForTimeout(500);
title2 = await page2.title();
console.log("OFFLINE_UNVISITED", title2);
await page2.close();
await context.setOffline(false);
await page.goto(base + "/dashboard", { waitUntil: "networkidle" });
await page.waitForTimeout(800);
console.log("ONLINE_CHIP", await page.locator("[data-pwa-offline]").count());

// Logout via sidebar form must clear private caches.
await Promise.all([
  page.waitForNavigation({ waitUntil: "domcontentloaded" }).catch(() => {}),
  page.evaluate(() => {
    const form = [...document.querySelectorAll("form")].find((f) => (f.getAttribute("action") || "").includes("logout"));
    if (form) form.requestSubmit ? form.requestSubmit() : form.submit();
  })
]);
await page.waitForTimeout(2000);
const after = await page.evaluate(async () => await caches.keys());
console.log("URL_AFTER_LOGOUT", page.url());
console.log("CACHES_AFTER_LOGOUT", JSON.stringify(after));
console.log("ERRORS", JSON.stringify(errors));
await context.close();
await browser.close();
