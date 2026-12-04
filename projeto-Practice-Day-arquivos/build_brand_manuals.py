from pathlib import Path
from reportlab.lib.colors import HexColor, white
from reportlab.lib.pagesizes import A4
from reportlab.lib.utils import ImageReader
from reportlab.pdfgen import canvas
from reportlab.pdfbase.pdfmetrics import stringWidth
from PIL import Image

ROOT = Path(__file__).resolve().parent
OUT = ROOT / 'output' / 'pdf'
OUT.mkdir(parents=True, exist_ok=True)
W, H = A4

def fit_image(c, path, x, y, w, h):
    im = ImageReader(str(path)); iw, ih = im.getSize(); s = min(w/iw, h/ih)
    nw, nh = iw*s, ih*s
    c.drawImage(im, x+(w-nw)/2, y+(h-nh)/2, nw, nh, mask='auto')

def text(c, s, x, y, size=10, color=HexColor('#172B4D'), font='Helvetica', leading=None):
    c.setFillColor(color); c.setFont(font, size)
    for line in s.split('\n'):
        c.drawString(x, y, line); y -= leading or size*1.42
    return y

def wrap(c, s, x, y, width, size=10, color=HexColor('#172B4D'), font='Helvetica', leading=None):
    leading = leading or size*1.45; c.setFont(font, size); c.setFillColor(color)
    words=s.split(); line=''
    for word in words:
        trial=(line+' '+word).strip()
        if stringWidth(trial,font,size) <= width: line=trial
        else: c.drawString(x,y,line); y-=leading; line=word
    if line: c.drawString(x,y,line); y-=leading
    return y

def header(c, brand, title, p, bg, accent):
    c.setFillColor(bg); c.rect(0, H-60, W, 60, fill=1, stroke=0)
    text(c, brand.upper(), 42, H-28, 10, accent, 'Helvetica-Bold')
    text(c, title, 42, H-45, 18, white, 'Helvetica-Bold')
    text(c, f'{p:02d}', W-58, 25, 9, HexColor('#64748B'))

def color_card(c, x,y, color, label, dark=False):
    c.setFillColor(HexColor(color)); c.roundRect(x,y,90,54,7,fill=1,stroke=0)
    c.setFillColor(HexColor('#FFFFFF') if dark else HexColor('#0F172A')); c.setFont('Helvetica-Bold',8); c.drawCentredString(x+45,y-13,label)

def logo_box(c, logo, x,y,w,h,bg=None):
    if bg:
        c.setFillColor(HexColor(bg)); c.roundRect(x,y,w,h,12,fill=1,stroke=0)
    fit_image(c,logo,x+10,y+10,w-20,h-20)

def line(c,x,y,w,color):
    c.setStrokeColor(HexColor(color)); c.setLineWidth(1); c.line(x,y,x+w,y)

def crop_logo(source, name, box):
    target = ROOT / 'tmp' / 'brand-assets' / name
    target.parent.mkdir(parents=True, exist_ok=True)
    Image.open(source).crop(box).save(target)
    return target

def practice():
    source=ROOT/'imagens_logo'/'identidade_visual_praticeDay.png'; logo=crop_logo(source,'practiceday-logo.png',(35,25,690,180)); c=canvas.Canvas(str(OUT/'Manual_da_Marca_PracticeDay.pdf'),pagesize=A4)
    navy='#0D1B2A'; blue='#1E88E5'; teal='#00B894'; pale='#F5F7FA'; gray='#6B7280'
    # cover
    c.setFillColor(HexColor(navy)); c.rect(0,0,W,H,fill=1,stroke=0)
    c.setFillColor(HexColor('#14395A')); c.circle(W-25,H-40,180,fill=1,stroke=0); c.setFillColor(HexColor(teal)); c.circle(W-5,30,150,fill=1,stroke=0)
    logo_box(c,logo,55,320,485,170,'#FFFFFF')
    text(c,'MANUAL DA MARCA',55,280,13,HexColor('#6EE7D8'),'Helvetica-Bold')
    text(c,'Identidade visual e aplicação',55,245,25,white,'Helvetica-Bold')
    text(c,'Versão 1.0  |  Agosto de 2026',55,218,11,HexColor('#CBD5E1'))
    text(c,'Organize. Estude. Evolua.',55,85,16,white,'Helvetica')
    c.showPage()
    # essence
    header(c,'PracticeDay','Essência da marca',2,navy,HexColor('#5EEAD4'))
    text(c,'O que a marca representa',42,700,20,HexColor(navy),'Helvetica-Bold')
    wrap(c,'PracticeDay é uma plataforma de apoio à jornada acadêmica. A marca deve transmitir clareza, acolhimento e movimento: organizar a rotina para que o estudante avance com segurança.',42,668,330,11,HexColor('#334155'))
    c.setFillColor(HexColor(pale)); c.roundRect(405,555,145,145,18,fill=1,stroke=0); fit_image(c,logo,419,570,117,115)
    labels=[('Organização','Estruturas simples para uma rotina possível.'),('Foco','Informação legível, hierarquia e respiro.'),('Evolução','Progresso visível e motivação contínua.')]
    yy=510
    for a,b in labels:
        c.setFillColor(HexColor(teal)); c.circle(52,yy+5,5,fill=1,stroke=0); text(c,a,70,yy+8,12,HexColor(navy),'Helvetica-Bold'); wrap(c,b,70,yy-12,410,10,HexColor(gray)); yy-=96
    c.showPage()
    # logo
    header(c,'PracticeDay','Logotipo e assinaturas',3,navy,HexColor('#5EEAD4'))
    text(c,'Assinatura preferencial',42,700,20,HexColor(navy),'Helvetica-Bold')
    wrap(c,'Use a assinatura horizontal colorida como padrão em interfaces, apresentações e materiais institucionais. O símbolo isolado é reservado a espaços muito reduzidos, como favicon e ícone de aplicativo.',42,670,500,11,HexColor('#334155'))
    logo_box(c,logo,42,445,500,165,'#FFFFFF'); line(c,42,420,500,'#CBD5E1')
    text(c,'Variações aprovadas',42,385,16,HexColor(navy),'Helvetica-Bold')
    for x,l in [(42,'Colorida'),(215,'Monocromática escura'),(390,'Negativa')]:
        c.setFillColor(HexColor('#F8FAFC') if x<390 else HexColor(navy)); c.roundRect(x,245,145,100,12,fill=1,stroke=0)
        fit_image(c,logo,x+18,268,109,50); text(c,l,x,225,9,HexColor(gray),'Helvetica-Bold')
    wrap(c,'Não redesenhe o símbolo, não altere proporções nem substitua suas cores institucionais.',42,165,500,10,HexColor('#B91C1C'),'Helvetica-Bold')
    c.showPage()
    # palette/type
    header(c,'PracticeDay','Cores e tipografia',4,navy,HexColor('#5EEAD4'))
    text(c,'Paleta principal',42,700,20,HexColor(navy),'Helvetica-Bold')
    for i,(co,la,da) in enumerate([(navy,'Azul profundo\n#0D1B2A',True),('#14395A','Azul base\n#14395A',True),(blue,'Azul acentuado\n#1E88E5',True),(teal,'Verde-esmeralda\n#00B894',True),('#0EA5A0','Turquesa\n#0EA5A0',True),('#F5F7FA','Fundo claro\n#F5F7FA',False)]):
        color_card(c,42+(i%3)*170,605-(i//3)*105,co,la,da)
    text(c,'Tipografia',42,445,20,HexColor(navy),'Helvetica-Bold')
    text(c,'Uma sans serif humanista e legível',42,408,17,HexColor(navy),'Helvetica-Bold')
    wrap(c,'A identidade visual utiliza formas limpas e contemporâneas. Para materiais digitais, adote Inter como família preferencial; Arial é a alternativa segura para documentos e ambientes sem fontes embarcadas.',42,377,475,11,HexColor('#334155'))
    text(c,'Títulos: Inter SemiBold  |  Texto: Inter Regular',42,285,12,HexColor(teal),'Helvetica-Bold')
    text(c,'A jornada fica mais leve quando a informação está no lugar certo.',42,232,15,HexColor(navy),'Helvetica')
    c.showPage()
    # rules/application
    header(c,'PracticeDay','Aplicação e acessibilidade',5,navy,HexColor('#5EEAD4'))
    text(c,'Área de proteção e tamanho mínimo',42,700,20,HexColor(navy),'Helvetica-Bold')
    logo_box(c,logo,42,525,250,110,'#F8FAFC'); c.setStrokeColor(HexColor(blue)); c.setDash(4,3); c.rect(32,515,270,130,fill=0,stroke=1); c.setDash()
    text(c,'Mantenha uma margem livre equivalente à altura do “P” ao redor da assinatura. Em digital, a largura mínima recomendada é 120 px para a assinatura e 32 px para o símbolo.',320,605,11,HexColor('#334155'),'Helvetica')
    text(c,'Contraste e uso digital',42,445,18,HexColor(navy),'Helvetica-Bold')
    wrap(c,'Use azul profundo para textos e fundos de alta presença. A marca colorida deve aparecer sobre fundos brancos ou muito claros; em fundos escuros, prefira a versão negativa. Nunca use o verde-esmeralda como cor exclusiva para textos pequenos.',42,415,500,11,HexColor('#334155'))
    text(c,'Evite',42,300,15,HexColor('#B91C1C'),'Helvetica-Bold')
    bad=['Aplicar sombras, contornos ou gradientes não previstos.','Distorcer, inclinar ou recortar o logotipo.','Usar a assinatura sobre imagens com baixo contraste.']
    yy=270
    for b in bad: text(c,'×',44,yy,17,HexColor('#DC2626'),'Helvetica-Bold'); wrap(c,b,65,yy+2,450,10,HexColor('#475569')); yy-=52
    c.showPage()
    # applications
    header(c,'PracticeDay','Direção de interface',6,navy,HexColor('#5EEAD4'))
    text(c,'Uma experiência clara e encorajadora',42,700,20,HexColor(navy),'Helvetica-Bold')
    wrap(c,'A interface deve combinar superfícies claras, cartões bem espaçados e chamadas de ação em azul. O verde funciona como sinal de progresso, sucesso e avanço.',42,670,500,11,HexColor('#334155'))
    c.setFillColor(HexColor('#F8FAFC')); c.roundRect(42,270,500,330,18,fill=1,stroke=0)
    c.setFillColor(HexColor(navy)); c.roundRect(62,290,115,290,12,fill=1,stroke=0); text(c,'PracticeDay',76,550,13,white,'Helvetica-Bold')
    for yy in [510,475,440,405]: c.setFillColor(HexColor('#254967')); c.roundRect(75,yy,88,18,5,fill=1,stroke=0)
    text(c,'Olá, estudante!',205,550,20,HexColor(navy),'Helvetica-Bold'); text(c,'Seu próximo passo está organizado.',205,525,11,HexColor(gray))
    for xx,co in [(205,blue),(320,teal),(435,'#14395A')]: c.setFillColor(HexColor('#FFFFFF')); c.roundRect(xx,420,95,72,10,fill=1,stroke=0); c.setFillColor(HexColor(co)); c.circle(xx+18,468,7,fill=1,stroke=0); text(c,'Progresso',xx+14,440,9,HexColor(gray),'Helvetica-Bold')
    c.setFillColor(HexColor(blue)); c.roundRect(205,350,150,35,8,fill=1,stroke=0); text(c,'Continuar estudo',226,363,10,white,'Helvetica-Bold')
    c.showPage()
    # reference
    header(c,'PracticeDay','Referência visual original',7,navy,HexColor('#5EEAD4'))
    text(c,'Painel de identidade fornecido',42,700,18,HexColor(navy),'Helvetica-Bold')
    fit_image(c,source,35,95,525,570)
    text(c,'Este manual organiza as diretrizes presentes no material de identidade visual fornecido.',42,62,9,HexColor(gray))
    c.save()

def sparklin():
    source=ROOT/'imagens_logo'/'identidade_visual_SparklinDev.png'; logo=crop_logo(source,'sparklin-logo.png',(250,45,675,385)); c=canvas.Canvas(str(OUT/'Manual_da_Marca_Sparklin_Dev.pdf'),pagesize=A4)
    black='#0B0B0F'; mid='#15151C'; purple='#6E3EFF'; lilac='#B17CFF'; pale='#F7F5FF'
    # cover
    c.setFillColor(HexColor(black)); c.rect(0,0,W,H,fill=1,stroke=0); c.setFillColor(HexColor('#241444')); c.circle(W-35,H-50,210,fill=1,stroke=0)
    logo_box(c,logo,45,300,505,205,black); text(c,'MANUAL DA MARCA',52,265,13,HexColor(lilac),'Helvetica-Bold'); text(c,'Código que cria. Ideias que brilham.',52,225,23,white,'Helvetica-Bold'); text(c,'Versão 1.0  |  Agosto de 2026',52,195,11,HexColor('#C4B5FD'))
    c.showPage()
    header(c,'Sparklin Dev','Essência da marca',2,black,HexColor(lilac))
    text(c,'Tecnologia com brilho próprio',42,700,20,HexColor(black),'Helvetica-Bold')
    wrap(c,'Sparklin Dev nasce da união entre tecnologia, criatividade e personalidade. A marca traduz soluções digitais precisas, originais e visualmente marcantes.',42,668,350,11,HexColor('#334155'))
    logo_box(c,logo,410,555,140,145,black)
    cards=[('Inspiração','A faísca central sinaliza ideias em movimento.'),('Precisão','Linhas angulares remetem à lógica e ao código.'),('Sofisticação','Espaço negativo e contraste criam presença.')]
    yy=510
    for a,b in cards:
        c.setFillColor(HexColor(purple)); c.circle(52,yy+5,5,fill=1,stroke=0); text(c,a,70,yy+8,12,HexColor(black),'Helvetica-Bold'); wrap(c,b,70,yy-12,420,10,HexColor('#475569')); yy-=96
    c.showPage()
    header(c,'Sparklin Dev','Logotipo e símbolo',3,black,HexColor(lilac))
    text(c,'Assinatura preferencial',42,700,20,HexColor(black),'Helvetica-Bold')
    wrap(c,'A versão horizontal é a assinatura de referência. O símbolo pode ser usado sozinho em avatares, favicons, app icons e pequenas assinaturas, desde que a marca já esteja identificada no contexto.',42,668,500,11,HexColor('#334155'))
    logo_box(c,logo,42,445,500,165,black)
    text(c,'Variações aprovadas',42,390,16,HexColor(black),'Helvetica-Bold')
    for x,bg,la in [(42,black,'Colorida sobre escuro'),(215,'#FFFFFF','Monocromática escura'),(390,'#2A2A36','Negativa')]:
        logo_box(c,logo,x,255,145,95,bg); text(c,la,x,235,9,HexColor('#64748B'),'Helvetica-Bold')
    wrap(c,'Não redesenhe o símbolo, não mude sua orientação e não aplique efeitos 3D, sombras ou contornos.',42,165,500,10,HexColor('#B91C1C'),'Helvetica-Bold')
    c.showPage()
    header(c,'Sparklin Dev','Cores e tipografia',4,black,HexColor(lilac))
    text(c,'Paleta principal',42,700,20,HexColor(black),'Helvetica-Bold')
    colors=[(black,'Preto espacial\n#0B0B0F',True),(mid,'Carvão\n#15151C',True),('#2A2A36','Grafite\n#2A2A36',True),(purple,'Roxo elétrico\n#6E3EFF',True),(lilac,'Lilás brilho\n#B17CFF',True),('#FFFFFF','Branco\n#FFFFFF',False)]
    for i,(co,la,da) in enumerate(colors): color_card(c,42+(i%3)*170,605-(i//3)*105,co,la,da)
    text(c,'Tipografia',42,445,20,HexColor(black),'Helvetica-Bold'); text(c,'Sora: precisa, moderna e expressiva',42,408,17,HexColor(black),'Helvetica-Bold')
    wrap(c,'Sora é a fonte institucional para títulos e textos digitais. Quando não estiver disponível, use Arial como alternativa operacional. Preserve pesos regulares para leitura e semibold para destaque.',42,377,475,11,HexColor('#334155'))
    text(c,'SORA  |  Títulos em SemiBold  |  Corpo em Regular',42,285,12,HexColor(purple),'Helvetica-Bold'); text(c,'Desenvolvemos soluções que fazem diferença.',42,232,15,HexColor(black),'Helvetica')
    c.showPage()
    header(c,'Sparklin Dev','Proteção e contraste',5,black,HexColor(lilac))
    text(c,'Área de proteção e tamanho mínimo',42,700,20,HexColor(black),'Helvetica-Bold')
    logo_box(c,logo,42,525,250,110,black); c.setStrokeColor(HexColor(purple)); c.setDash(4,3); c.rect(32,515,270,130,fill=0,stroke=1); c.setDash()
    wrap(c,'Mantenha uma área livre equivalente à altura do símbolo (x). Para digital, o símbolo não deve ser menor que 24 px. Em materiais impressos, use no mínimo 8 mm.',320,605,215,11,HexColor('#334155'))
    text(c,'Contraste e fundos',42,445,18,HexColor(black),'Helvetica-Bold')
    wrap(c,'O universo preferencial é escuro, com roxo elétrico como ponto de energia. Em fundo claro, use a versão escura. Sobre fotos, aplique apenas quando houver contraste suficiente ou use uma placa sólida.',42,415,500,11,HexColor('#334155'))
    text(c,'Evite',42,300,15,HexColor('#B91C1C'),'Helvetica-Bold')
    for i,b in enumerate(['Usar o roxo em textos longos ou pequenos sobre fundo escuro.','Aplicar a marca sobre fundos visuais concorrentes.','Alterar o espaçamento entre símbolo, nome e descritor DEV.']):
        y=270-i*52; text(c,'×',44,y,17,HexColor('#DC2626'),'Helvetica-Bold'); wrap(c,b,65,y+2,450,10,HexColor('#475569'))
    c.showPage()
    header(c,'Sparklin Dev','Direção de interface',6,black,HexColor(lilac))
    text(c,'Escuro, nítido e intencional',42,700,20,HexColor(black),'Helvetica-Bold')
    wrap(c,'Priorize grandes áreas escuras, tipografia branca e detalhes em roxo. A faísca pode aparecer como elemento gráfico sutil, com bastante espaço negativo.',42,670,500,11,HexColor('#334155'))
    c.setFillColor(HexColor(black)); c.roundRect(42,260,500,340,18,fill=1,stroke=0); logo_box(c,logo,70,505,135,54,black)
    text(c,'Desenvolvemos',70,445,25,white,'Helvetica-Bold'); text(c,'soluções que',70,412,25,white,'Helvetica-Bold'); text(c,'fazem diferença.',70,379,25,HexColor(lilac),'Helvetica-Bold')
    c.setFillColor(HexColor(purple)); c.roundRect(70,320,140,35,8,fill=1,stroke=0); text(c,'Vamos conversar',88,333,10,white,'Helvetica-Bold')
    c.setStrokeColor(HexColor('#3D2B66')); c.setLineWidth(7); c.circle(425,410,86,stroke=1,fill=0); c.setStrokeColor(HexColor(purple)); c.setLineWidth(2); c.line(390,410,460,410); c.line(425,375,425,445)
    c.showPage()
    header(c,'Sparklin Dev','Referência visual original',7,black,HexColor(lilac))
    text(c,'Painel de identidade fornecido',42,700,18,HexColor(black),'Helvetica-Bold'); fit_image(c,source,35,95,525,570); text(c,'Este manual organiza as diretrizes presentes no material de identidade visual fornecido.',42,62,9,HexColor('#64748B'))
    c.save()

practice(); sparklin()
