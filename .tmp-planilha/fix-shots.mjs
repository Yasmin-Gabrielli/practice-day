import fs from "node:fs";
import path from "node:path";
import { chromium } from "playwright";

const base = "http://localhost/2025/practice-day/public";
const out = path.resolve("outputs", "manual-utilizacao", "imagens");
const state = JSON.parse(fs.readFileSync(".tmp-planilha/state-C.json","utf8"));
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const browser = await chromium.launch({ executablePath: chrome, headless: true });
const context = await browser.newContext({ viewport:{width:1366,height:768}, locale:"pt-BR" });
await context.addCookies(state.cookies || []);
const page = await context.newPage();

await page.goto(base + "/arquivos", {waitUntil:"domcontentloaded"});
await page.locator('button[data-bs-target="#modal-upload"]').first().click();
await page.waitForSelector('#modal-upload.show',{timeout:5000});
await page.screenshot({path:path.join(out,"06-upload-arquivo.png"), fullPage:true});
console.log('ok1');
await page.keyboard.press('Escape');

await page.goto(base + "/planner", {waitUntil:"domcontentloaded"});
await page.locator('button[data-bs-target="#modal-nova-tarefa"]').first().click();
await page.waitForSelector('#modal-nova-tarefa.show',{timeout:5000});
await page.screenshot({path:path.join(out,"12-nova-tarefa.png"), fullPage:true});
console.log('ok2');

await context.close(); await browser.close();
