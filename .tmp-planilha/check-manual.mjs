import fs from "node:fs";
import { chromium } from "playwright";
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const browser = await chromium.launch({ executablePath: chrome, headless: true });
const page = await browser.newPage({ viewport:{width:1366,height:900} });
await page.goto("file:///C:/xampp/htdocs/2025/practice-day/outputs/manual-utilizacao/Manual_de_Utilizacao_Practice_Day.html", {waitUntil:"load"});
const r = await page.evaluate(() => {
  const imgs=[...document.images];
  const hs=[...document.querySelectorAll("h1,h2,h3")].map(h=>h.tagName);
  return {
    lang: document.documentElement.lang,
    title: document.title,
    h1: document.querySelectorAll("h1").length,
    imgs: imgs.length,
    imgsSemAlt: imgs.filter(i=>!i.getAttribute("alt")).length,
    imgsQuebradas: imgs.filter(i=>!i.complete||i.naturalWidth===0).length,
    linksInternos: [...document.querySelectorAll('nav a[href^="#"]')].filter(a=>!document.querySelector(a.getAttribute("href"))).length,
    headings: hs.slice(0,8)
  };
});
console.log(JSON.stringify(r,null,2));
await page.screenshot({path:"C:/xampp/htdocs/2025/practice-day/outputs/manual-utilizacao/imagens/preview-manual.png", fullPage:false});
await browser.close();
