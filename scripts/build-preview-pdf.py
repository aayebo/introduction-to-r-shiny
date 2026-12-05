from reportlab.platypus import *
from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from pathlib import Path
import re,html,textwrap
p=Path(__file__).resolve().parents[1]; out=str(p/'editions/introduction-to-r-shiny.pdf')
for n,f in [('Body','DejaVuSerif.ttf'),('Bold','DejaVuSerif-Bold.ttf'),('Mono','DejaVuSansMono.ttf')]: pdfmetrics.registerFont(TTFont(n,'/usr/share/fonts/truetype/dejavu/'+f))
styles=getSampleStyleSheet(); body=ParagraphStyle('body',fontName='Body',fontSize=10,leading=15,spaceAfter=7); h1=ParagraphStyle('h1',fontName='Bold',fontSize=22,leading=27,textColor=colors.HexColor('#173451'),spaceAfter=18); h2=ParagraphStyle('h2',parent=h1,fontSize=14,leading=19,spaceBefore=12,spaceAfter=6,keepWithNext=True); h3=ParagraphStyle('h3',parent=h2,fontSize=11,leading=15); code=ParagraphStyle('code',fontName='Mono',fontSize=8,leading=11,backColor=colors.HexColor('#eef3f6'),spaceAfter=9,leftIndent=8,rightIndent=8)
def fmt(s):
 s=html.escape(s); s=re.sub(r'`([^`]+)`',r'<font name="Mono">\1</font>',s); s=re.sub(r'\*\*([^*]+)\*\*',r'<font name="Bold">\1</font>',s); s=re.sub(r'\[([^\]]+)\]\((https?://[^)]+)\)',r'<link href="\2" color="#287A94">\1</link>',s); return s
story=[Image(str(p/'images/cover.png'),width=480,height=640),PageBreak(),Paragraph('Contents',h1)]
md=(p/'offline-manuscript.md').read_text(); heads=re.findall(r'^# (.+)$',md,re.M); story.extend(Paragraph(fmt(x),ParagraphStyle('contents',parent=body,fontSize=9,leading=12,spaceAfter=3)) for x in heads); story.append(PageBreak()); lines=md.splitlines(); i=0; first=True
while i<len(lines):
 l=lines[i]; i+=1
 if not l.strip(): continue
 if l.startswith('```'):
  block=[]
  while i<len(lines) and not lines[i].startswith('```'):
   block.extend(textwrap.wrap(lines[i],width=91,replace_whitespace=False,drop_whitespace=False,subsequent_indent='    ') or [' ']); i+=1
  i+=1
  for j in range(0,len(block),35): story.append(Preformatted('\n'.join(block[j:j+35]),code))
 elif l.startswith('# '):
  if not first: story.append(PageBreak())
  first=False; story.append(Paragraph(fmt(l[2:]),h1))
 elif l.startswith('## '): story.append(Paragraph(fmt(l[3:]),h2))
 elif l.startswith('### '): story.append(Paragraph(fmt(l[4:]),h3))
 elif l.startswith('|'):
  rows=[l]
  while i<len(lines) and lines[i].startswith('|'): rows.append(lines[i]); i+=1
  data=[[Paragraph(fmt(c.strip()),body) for c in r.strip('|').split('|')] for r in rows if not re.fullmatch(r'[| :\-]+',r)]
  if data:
   t=Table(data,colWidths=[480/len(data[0])]*len(data[0]),repeatRows=1); t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e0edf2')),('VALIGN',(0,0),(-1,-1),'TOP'),('LINEBELOW',(0,0),(-1,-1),.25,colors.lightgrey)])); story.append(t)
 else: story.append(Paragraph(fmt(l),body))
def footer(c,d):
 if d.page>1: c.setFont('Body',8); c.setFillColor(colors.HexColor('#527FA5')); c.drawString(66,35,'Introduction to R Shiny'); c.drawRightString(546,35,str(d.page))
SimpleDocTemplate(out,pagesize=(612,792),rightMargin=66,leftMargin=66,topMargin=54,bottomMargin=54,title='Introduction to R Shiny',author='Abraham Ayebo').build(story,onFirstPage=footer,onLaterPages=footer)
