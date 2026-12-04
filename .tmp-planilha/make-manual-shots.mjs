import fs from "node:fs";
import path from "node:path";
import { chromium } from "playwright";

const base = "http://localhost/2025/practice-day/public";
const out = path.resolve("outputs", "manual-utilizacao", "imagens");
fs.mkdirSync(out, { recursive: true });
const state = JSON.parse(fs.readFileSync(".tmp-planilha/state-C.json","utf8"));
const chrome = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const shot = async (page,name,full=true)=>{ await page.screenshot({path:path.join(out,name), fullPage:full}); console.log(name); };

const browser = await chromium.launch({ executablePath: chrome, headless: true });
const context = await browser.newContext({ viewport:{width:1366,height:768}, locale:"pt-BR" });
await context.addCookies(state.cookies || []);
const page = await context.newPage();

await page.goto(base + "/login", {waitUntil:"domcontentloaded"}); await shot(page,"01-login.png");
await page.goto(base + "/dashboard", {waitUntil:"domcontentloaded"}); await shot(page,"02-dashboard.png");
await page.goto(base + "/disciplinas", {waitUntil:"domcontentloaded"}); await shot(page,"03-disciplinas.png");
try { await page.locator('button[data-bs-target="#new-discipline"]').first().click(); await page.waitForSelector('#new-discipline.show',{timeout:3000}); await shot(page,"04-nova-disciplina.png"); await page.keyboard.press('Escape'); } catch {}
await page.goto(base + "/arquivos", {waitUntil:"domcontentloaded"}); await shot(page,"05-arquivos.png");
try { await page.locator('button[data-bs-target="#upload-modal"]').first().click(); await page.waitForSelector('#upload-modal.show',{timeout:3000}); await shot(page,"06-upload-arquivo.png"); await page.keyboard.press('Escape'); } catch {}
await page.goto(base + "/favoritos", {waitUntil:"domcontentloaded"}); await shot(page,"07-favoritos.png");
await page.goto(base + "/lixeira", {waitUntil:"domcontentloaded"}); await shot(page,"08-lixeira.png");
await page.goto(base + "/biblioteca", {waitUntil:"domcontentloaded"}); await shot(page,"09-biblioteca.png");
await page.goto(base + "/scanner", {waitUntil:"domcontentloaded"}); await shot(page,"10-camera.png");
await page.goto(base + "/planner", {waitUntil:"domcontentloaded"}); await shot(page,"11-planner.png");
try { await page.locator('button[data-bs-target="#taskModal"]').first().click(); await page.waitForSelector('#taskModal.show',{timeout:3000}); await shot(page,"12-nova-tarefa.png"); await page.keyboard.press('Escape'); } catch {}
await page.goto(base + "/calendario", {waitUntil:"domcontentloaded"}); await page.waitForTimeout(1500); await shot(page,"13-calendario.png");
await page.goto(base + "/notas", {waitUntil:"domcontentloaded"}); await shot(page,"14-notas.png");
await page.goto(base + "/busca?q=Resumo", {waitUntil:"domcontentloaded"}); await shot(page,"15-busca.png");
await page.goto(base + "/estatisticas", {waitUntil:"domcontentloaded"}); await shot(page,"16-estatisticas.png");
await page.goto(base + "/notificacoes", {waitUntil:"domcontentloaded"}); await shot(page,"17-notificacoes.png");
await page.goto(base + "/configuracoes", {waitUntil:"domcontentloaded"}); await shot(page,"18-configuracoes.png");
await page.goto(base + "/pomodoro", {waitUntil:"domcontentloaded"}); await shot(page,"19-pomodoro.png");

const { execFileSync } = await import('node:child_process');
const epub = execFileSync('C:/xampp/mysql/bin/mysql.exe',['-u','root','practice_day','-N','-B','-e',"SELECT a.id FROM arquivos a WHERE a.nome_original='Livro_Teste.epub' AND a.usuario_id=(SELECT id FROM usuarios WHERE email='qa.c@practiceday.test') ORDER BY a.criado_em DESC LIMIT 1"],{encoding:'utf8'}).trim();
if (epub) { await page.goto(base + "/arquivos/visualizar/" + epub, {waitUntil:"domcontentloaded"}); await page.waitForTimeout(3000); await shot(page,"09b-leitor-epub.png"); }

await context.close(); await browser.close();
