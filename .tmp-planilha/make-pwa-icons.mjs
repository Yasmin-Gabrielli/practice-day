import fs from "node:fs";
import { chromium } from "playwright";
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const svg = fs.readFileSync("public/icons/app-icon.svg", "utf8");
const browser = await chromium.launch({ executablePath: chrome, headless: true });
for (const [name, size] of [["icon-192.png",192],["icon-512.png",512],["icon-maskable-192.png",192],["icon-maskable-512.png",512],["apple-touch-icon.png",180],["favicon-32.png",32],["favicon-16.png",16]]) {
  const page = await browser.newPage({ viewport: { width: size, height: size }, deviceScaleFactor: 1 });
  await page.setContent(`<!doctype html><html><head><style>html,body{margin:0;width:100%;height:100%;overflow:hidden;background:transparent}img{display:block;width:100%;height:100%}</style></head><body><img src="data:image/svg+xml;base64,${Buffer.from(svg).toString("base64")}" alt=""></body></html>`);
  await page.waitForTimeout(100);
  await page.screenshot({ path: `public/icons/${name}`, omitBackground: false });
  await page.close();
  console.log(name);
}
await browser.close();
