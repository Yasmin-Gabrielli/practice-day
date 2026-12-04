import fs from 'node:fs/promises';
import path from 'node:path';
import { PDFDocument, StandardFonts, rgb } from 'pdf-lib';
import JSZip from 'jszip';
import sharp from 'sharp';

const dir = path.resolve('fixtures');
await fs.mkdir(dir, { recursive: true });

// PDF with 20 pages
{
  const pdf = await PDFDocument.create();
  const font = await pdf.embedFont(StandardFonts.Helvetica);
  for (let i = 1; i <= 20; i++) {
    const page = pdf.addPage([595, 842]);
    page.drawText(`Practice Day - Apostila de Teste`, { x: 60, y: 760, size: 22, font, color: rgb(0.1, 0.2, 0.6) });
    page.drawText(`Pagina ${i} de 20`, { x: 60, y: 720, size: 16, font });
    page.drawText('Termodinamica e fundamentos de fisica.', { x: 60, y: 680, size: 13, font });
  }
  await fs.writeFile(path.join(dir, 'Resumo.pdf'), await pdf.save());
}

// EPUB with 20 chapters
{
  const zip = new JSZip();
  zip.file('mimetype', 'application/epub+zip', { compression: 'STORE' });
  zip.file('META-INF/container.xml', `<?xml version="1.0" encoding="UTF-8"?>
<container version="1.0" xmlns="urn:oasis:names:tc:opendocument:xmlns:container">
  <rootfiles><rootfile full-path="OEBPS/content.opf" media-type="application/oebps-package+xml"/></rootfiles>
</container>`);
  const chapters = [];
  for (let i = 1; i <= 20; i++) {
    chapters.push(`<item id="c${i}" href="chapter${i}.xhtml" media-type="application/xhtml+xml"/>`);
    zip.file(`OEBPS/chapter${i}.xhtml`, `<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml"><head><title>Capitulo ${i}</title></head>
<body><h1>Capitulo ${i}</h1><p>Conteudo de teste do capitulo ${i} sobre termodinamica.</p></body></html>`);
  }
  zip.file('OEBPS/content.opf', `<?xml version="1.0" encoding="UTF-8"?>
<package xmlns="http://www.idpf.org/2007/opf" version="3.0" unique-identifier="bookid">
 <metadata xmlns:dc="http://purl.org/dc/elements/1.1/">
  <dc:identifier id="bookid">urn:uuid:practiceday-test-epub</dc:identifier>
  <dc:title>Livro de Teste Practice Day</dc:title>
  <dc:language>pt-BR</dc:language>
  <dc:creator>Yasmin</dc:creator>
 </metadata>
 <manifest>${chapters.join('')}<item id="nav" href="nav.xhtml" media-type="application/xhtml+xml" properties="nav"/></manifest>
 <spine>${Array.from({length:20},(_,i)=>`<itemref idref="c${i+1}"/>`).join('')}</spine>
</package>`);
  zip.file('OEBPS/nav.xhtml', `<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE html><html xmlns="http://www.w3.org/1999/xhtml"><head><title>Sumario</title></head><body><nav epub:type="toc"><ol>${Array.from({length:20},(_,i)=>`<li><a href="chapter${i+1}.xhtml">Capitulo ${i+1}</a></li>`).join('')}</ol></nav></body></html>`);
  await fs.writeFile(path.join(dir, 'Livro_Teste.epub'), await zip.generateAsync({ type: 'nodebuffer', mimeType: 'application/epub+zip' }));
}

// DOCX minimal valid
{
  const zip = new JSZip();
  zip.file('[Content_Types].xml', `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
 <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
 <Default Extension="xml" ContentType="application/xml"/>
 <Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>
</Types>`);
  zip.file('_rels/.rels', `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
 <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>
</Relationships>`);
  zip.file('word/document.xml', `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body><w:p><w:r><w:t>Documento de teste Practice Day - Termodinamica.</w:t></w:r></w:p></w:body></w:document>`);
  await fs.writeFile(path.join(dir, 'Documento_Teste.docx'), await zip.generateAsync({ type: 'nodebuffer' }));
}

await fs.writeFile(path.join(dir, 'Anotacoes.txt'), 'Notas de teste Practice Day.\nConteudo sobre Termodinamica.\n', 'utf8');

await sharp({ create: { width: 900, height: 1200, channels: 3, background: { r: 250, g: 248, b: 240 } } })
  .composite([{ input: Buffer.from(`<svg width="900" height="1200"><text x="50" y="200" font-size="64" fill="#1e293b">Termodinamica</text><text x="50" y="300" font-size="40" fill="#334155">Practice Day - imagem de teste</text></svg>`), top: 0, left: 0 }])
  .png().toFile(path.join(dir, 'Imagem_Teste.png'));

await sharp({ create: { width: 1000, height: 700, channels: 3, background: { r: 220, g: 230, b: 245 } } })
  .jpeg({ quality: 90 }).toFile(path.join(dir, 'Foto_Teste.jpg'));

await sharp({ create: { width: 512, height: 512, channels: 3, background: { r: 37, g: 99, b: 235 } } })
  .png().toFile(path.join(dir, 'avatar.png'));

await sharp({ create: { width: 1600, height: 900, channels: 3, background: { r: 30, g: 41, b: 59 } } })
  .jpeg({ quality: 85 }).toFile(path.join(dir, 'wallpaper.jpg'));

console.log('fixtures ok');
