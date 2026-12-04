import fs from 'node:fs';
import fsp from 'node:fs/promises';
import path from 'node:path';
import crypto from 'node:crypto';
import { execFileSync } from 'node:child_process';
import { chromium } from 'playwright';

export const base = 'http://localhost/2025/practice-day/public';
export const chrome = 'C:/Program Files/Google/Chrome/Application/chrome.exe';
export const mysql = 'C:/xampp/mysql/bin/mysql.exe';
export const outDir = path.resolve('..', 'outputs', 'execucao-2026-12-04');
export const evidenceDir = path.join(outDir, 'evidencias');
export const fixtures = path.resolve('fixtures');
export const users = {
  A: { nome: 'QA Yasmin C', email: 'qa.c@practiceday.test', senha: 'Teste1234' },
  B: { nome: 'QA Yasmin D', email: 'qa.d@practiceday.test', senha: 'Teste1234' },
};

export const results = [];

export function sqlQuote(value) {
  return "'" + String(value).replaceAll("'", "''") + "'";
}

export function query(sql) {
  const out = execFileSync(mysql, ['-u', 'root', 'practice_day', '-N', '-B', '--default-character-set=utf8mb4', '-e', sql], { encoding: 'utf8' });
  return out.trim() === '' ? [] : out.trim().split(/\r?\n/).map((line) => line.split('\t'));
}

export function queryOne(sql) {
  return query(sql)[0]?.[0] ?? null;
}

export async function ensureDirs() {
  await fsp.mkdir(evidenceDir, { recursive: true });
}

export async function newBrowser() {
  return chromium.launch({
    executablePath: chrome,
    headless: true,
    args: ['--use-fake-ui-for-media-stream', '--use-fake-device-for-media-stream'],
  });
}

export async function newPage(browser, storageState) {
  const context = await browser.newContext(storageState ? { storageState } : {});
  const page = await context.newPage();
  page.setDefaultTimeout(15000);
  return { context, page };
}

export async function login(page, user = users.A) {
  await page.goto(base + '/login', { waitUntil: 'domcontentloaded' });
  if (!page.url().includes('/login')) return;
  await page.locator('#email').fill(user.email);
  await page.locator('#senha').fill(user.senha);
  await Promise.all([
    page.waitForNavigation({ waitUntil: 'domcontentloaded' }),
    page.locator('form.auth-form button[type=submit]').click(),
  ]);
  if (!page.url().includes('/dashboard')) throw new Error('Login falhou para ' + user.email);
}

export async function csrf(page) {
  return page.evaluate(() => document.querySelector('meta[name="csrf-token"]')?.content
    || document.querySelector('input[name="_csrf_token"]')?.value
    || '');
}

export async function post(page, pathname, fields = {}) {
  const token = fields._csrf_token ?? await csrf(page);
  const payload = { ...fields, _csrf_token: token };
  return page.evaluate(async ({ url, body }) => {
    const response = await fetch(url, {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
      body,
      redirect: 'follow',
    });
    const text = await response.text();
    return { status: response.status, url: response.url, text: text.slice(0, 30000) };
  }, { url: base + pathname, body: new URLSearchParams(payload).toString() });
}

export async function upload(context, page, fixtureName, { disciplinaId = '', pastaId = '', name = fixtureName } = {}) {
  const token = await csrf(page);
  const mime = {
    '.pdf': 'application/pdf',
    '.epub': 'application/epub+zip',
    '.docx': 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    '.txt': 'text/plain',
    '.png': 'image/png',
    '.jpg': 'image/jpeg',
    '.jpeg': 'image/jpeg',
  }[path.extname(fixtureName).toLowerCase()] || 'application/octet-stream';
  const response = await context.request.post(base + '/arquivos/upload', {
    multipart: {
      _csrf_token: token,
      disciplina_id: disciplinaId,
      pasta_id: pastaId,
      arquivo: { name, mimeType: mime, buffer: fs.readFileSync(path.join(fixtures, fixtureName)) },
    },
    maxRedirects: 5,
  });
  if (!response.ok()) throw new Error(`upload ${fixtureName} -> ${response.status()}`);
  return response;
}

export async function shot(page, id, suffix = '') {
  const file = path.join(evidenceDir, id + (suffix ? '-' + suffix : '') + '.png');
  await page.screenshot({ path: file, fullPage: true });
  return file;
}

export function record(id, status, got, evidence, obs = '') {
  results.push({ id, status, got, evidence: evidence ? path.basename(evidence) : '', obs });
  console.log(`[${id}] ${status} :: ${got}${obs ? ' :: ' + obs : ''}`);
}

export function userId(email = users.A.email) {
  return queryOne(`SELECT id FROM usuarios WHERE email = ${sqlQuote(email)} LIMIT 1`);
}

function matchByName(sql, index, wanted) {
  const rows = query(sql);
  const found = rows.find((row) => row[index] === wanted);
  return found?.[0] ?? null;
}

export function disciplineId(name, email = users.A.email) {
  return matchByName(`SELECT id, nome FROM disciplinas WHERE usuario_id = ${sqlQuote(userId(email))} ORDER BY criado_em DESC`, 1, name);
}

export function fileId(name, email = users.A.email) {
  return matchByName(`SELECT id, nome_original FROM arquivos WHERE usuario_id = ${sqlQuote(userId(email))} ORDER BY criado_em DESC`, 1, name);
}

export function taskId(title, email = users.A.email) {
  return matchByName(`SELECT id, titulo FROM tarefas WHERE usuario_id = ${sqlQuote(userId(email))} ORDER BY criado_em DESC`, 1, title);
}

export function noteId(title, email = users.A.email) {
  return matchByName(`SELECT id, titulo FROM notas WHERE usuario_id = ${sqlQuote(userId(email))} ORDER BY criado_em DESC`, 1, title);
}

export function folderId(name, discipline, email = users.A.email) {
  const did = disciplineId(discipline, email);
  if (!did) return null;
  return matchByName(`SELECT id, nome FROM pastas WHERE disciplina_id = ${sqlQuote(did)} ORDER BY criado_em DESC`, 1, name);
}

export async function createDiscipline(page, name, color = '#2563eb', icon = 'bi-book', email = users.A.email) {
  await post(page, '/disciplinas', { nome: name, cor: color, icone: icon });
  const id = disciplineId(name, email);
  if (!id) throw new Error('Disciplina não criada: ' + name);
  return id;
}

export async function createFolder(page, name, disciplineIdValue, parentId = '') {
  await post(page, '/arquivos/pastas', { nome: name, disciplina_id: disciplineIdValue, pasta_pai_id: parentId });
}

export async function createTask(page, fields) {
  await post(page, '/planner', fields);
  const id = taskId(fields.titulo);
  if (!id) throw new Error('Tarefa não criada: ' + fields.titulo);
  return id;
}

export async function createNote(page, fields) {
  await post(page, '/notas', fields);
  const id = noteId(fields.titulo);
  if (!id) throw new Error('Nota não criada: ' + fields.titulo);
  return id;
}

export async function duration(page, pathname) {
  const start = Date.now();
  const response = await page.goto(base + pathname, { waitUntil: 'load' });
  await page.waitForTimeout(300);
  return { ms: Date.now() - start, status: response?.status() ?? 0 };
}

export function sha256(buffer) {
  return crypto.createHash('sha256').update(buffer).digest('hex');
}
