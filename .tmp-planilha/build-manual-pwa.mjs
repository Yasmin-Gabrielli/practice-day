import { chromium } from "playwright";
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const html = "file:///C:/xampp/htdocs/2025/practice-day/outputs/manual-utilizacao/Manual_de_Utilizacao_Practice_Day.html";
const dir = "C:/xampp/htdocs/2025/practice-day/outputs/manual-utilizacao";
const browser = await chromium.launch({ executablePath: chrome, headless: true });
const page = await browser.newPage({ viewport: { width: 1366, height: 900 } });
await page.goto(html, { waitUntil: "load" });
await page.waitForTimeout(1200);
const r = await page.evaluate(() => {
  const imgs = [...document.images];
  return {
    lang: document.documentElement.lang,
    h1: document.querySelectorAll("h1").length,
    h2: document.querySelectorAll("h2").length,
    imgs: imgs.length,
    semAlt: imgs.filter(i => !i.getAttribute("alt")).length,
    quebradas: imgs.filter(i => !i.complete || i.naturalWidth === 0).map(i => i.getAttribute("src")),
    linksInternos: [...document.querySelectorAll('nav a[href^="#"]')].filter(a => !document.querySelector(a.getAttribute("href"))).map(a => a.getAttribute("href")),
    sections: [...document.querySelectorAll("main section[id]")].map(s => s.id)
  };
});
console.log(JSON.stringify(r, null, 2));
await page.screenshot({ path: dir + "/preview-manual.png" });
await page.pdf({ path: dir + "/Manual_de_Utilizacao_Practice_Day.pdf", format: "A4", printBackground: true, margin: { top: "12mm", right: "12mm", bottom: "12mm", left: "12mm" }, preferCSSPageSize: false });
await browser.close();
