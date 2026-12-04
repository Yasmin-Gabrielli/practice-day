import { execFileSync } from 'node:child_process';
const q = (s) => execFileSync('C:/xampp/mysql/bin/mysql.exe', ['-u','root','practice_day','-N','-B','--default-character-set=utf8mb4','-e',s], {encoding:'utf8'});
console.log('LIKE', q("SELECT id,nome FROM disciplinas WHERE nome LIKE 'Matem%' OR nome LIKE 'C_lculo%' ORDER BY criado_em DESC LIMIT 5"));
console.log('EXACT', q("SELECT id,nome FROM disciplinas WHERE nome='Matemática'"));
console.log('ALL', q("SELECT id,nome FROM disciplinas ORDER BY criado_em DESC LIMIT 10"));
