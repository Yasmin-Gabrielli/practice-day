import { chromium } from "playwright";
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const browser = await chromium.launch({ executablePath: chrome, headless: true });
const page = await browser.newPage({ viewport:{width:512,height:512}, deviceScaleFactor:1 });
await page.goto("file:///C:/xampp/htdocs/2025/practice-day/assets/images/logos-practice-day/logo-practice-day.svg", {waitUntil:"load"});
await page.waitForTimeout(800);
await page.screenshot({path:"C:/xampp/htdocs/2025/practice-day/outputs/logo-check.png"});
await browser.close();
