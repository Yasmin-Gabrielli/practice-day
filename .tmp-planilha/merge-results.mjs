import fs from "node:fs";
import path from "node:path";

const outDir = path.resolve("outputs", "execucao-2026-12-04");
const p1 = JSON.parse(fs.readFileSync(path.join(outDir, "resultados-parte1.json"), "utf8"));
const p2 = JSON.parse(fs.readFileSync(path.join(outDir, "resultados-parte2.json"), "utf8"));
const p3 = JSON.parse(fs.readFileSync(path.join(outDir, "resultados-parte3.json"), "utf8"));
const byId = new Map([...p1, ...p2, ...p3].map(r => [r.id, r]));

const c20 = byId.get("CT-020");
if (c20) {
  c20.status = "Falhou";
  c20.got = "Tema escuro aplicado (data-bs-theme=dark); idioma en-US; fonte grande (app-font-lg); cor primária #d97706; wallpaper salvo no banco e classe app-has-wallpaper aplicada, mas a variável CSS --app-wallpaper ficou vazia no runtime (background-image ausente); widget \"Arquivos\" ocultado; banco (modo_escuro=1, idioma=en-US, fonte=grande, wallpaper salvo); estatísticas carregam; tokens Material Design 3 encontrados: false";
  c20.obs = "Personalização visual majoritariamente aplicada, porém wallpaper não renderizou no DOM (bug de CSS/valor). A interface usa Bootstrap 5 e identidade própria, não Material Design 3. Estatísticas em evidência separada: CT-020-estatisticas.png";
}
const c27 = byId.get("CT-027");
if (c27) {
  c27.status = "Falhou";
  c27.got = "Com TypeScript local (node_modules/typescript/bin/tsc --noEmit --project tsconfig.json): código 0, sem erros. Porém o tsconfig inclui apenas assets/ts/**/*.ts e existe somente assets/ts/app.ts (stub com `export {}`); o JS real da aplicação em assets/js é vanilla e não é checado por TS. Camadas PHP presentes: Controllers, Services, Repositories, Validators, Helpers, Middleware, Config, Views, Public; não há camada Domain isolada formal.";
  c27.obs = "Compilação TS passa, mas a cobertura de tipagem é efetivamente nula (apenas stub). Arquitetura em camadas existe, porém sem Domain/Clean Architecture completa.";
}
const c22 = byId.get("CT-022");
if (c22) {
  c22.got = "Sem conexão simulada (context.setOffline): navegação para /planner falhou com net::ERR_INTERNET_DISCONNECTED; IndexedDB disponível no navegador=true, bancos do app=[]; service worker registrado=0; manifest ausente.";
}
const ordered = [];
for (let i=1;i<=27;i++) {
  const id = `CT-${String(i).padStart(3,'0')}`;
  const r = byId.get(id);
  if (!r) throw new Error('missing ' + id);
  ordered.push(r);
}
fs.writeFileSync(path.join(outDir, "resultados-finais.json"), JSON.stringify(ordered, null, 2));
console.log('ok', ordered.length);
for (const r of ordered) console.log(`${r.id}\t${r.status}\t${r.evidence}`);
