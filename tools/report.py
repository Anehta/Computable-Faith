"""Build the local study as navigable HTML and a paged PDF. See docs/研究稿.txt."""
from __future__ import annotations
from html import escape
from urllib.parse import quote
import argparse
import re
import figures
import project
from project import ROOT, DATA, ensure, read_json
from verify import VERIFY,manifest
from reader import SHORT
from corpus import read_corpus,cite

DOC=ROOT/"docs"
SRC=DOC/"研究稿.txt"
HTML=ROOT/"研究报告.html"
PDF=ROOT/"output/pdf/从我到邻舍.pdf"
READER="开始阅读.html#"
ROUTES=set("home case lab veil generate reports morning faith bible joint focus revision basis number proof archive topic results tests cup water".split())
LAYOUT="""() => [...document.querySelectorAll('section.sheet')].map(s=>{
 const f=s.querySelector('footer,.bottom').getBoundingClientRect(), r=s.getBoundingClientRect();
 const b=s.querySelector('.sheet-body,.book').getBoundingClientRect();
 const bottom=Math.round(r.bottom-f.bottom-13*96/25.4),space=Math.round(f.top-b.bottom);
 const room=bottom<0?bottom:space;
 const wide=[...s.querySelectorAll('p,.eq,.refs,.data,.base,table,h1,h2')].filter(
   e=>e.scrollWidth>e.clientWidth+1 || e.getBoundingClientRect().right>r.right-66).map(e=>e.innerText.slice(0,24));
 return {id:s.id,room,wide};
})"""


def blocks(s):
    """Consecutive table lines are a single block. Keep all other lines separate."""
    rows=[]
    for line in [*s,""]:
        if line.startswith("|"):
            rows.append(line[1:].split("|"))
        else:
            if rows:
                yield rows
                rows=[]
            if line:yield line


def write(p,s):
    p.parent.mkdir(parents=True,exist_ok=True)
    p.write_text(s,encoding="utf8",newline="\n")


def refs():
    return {k:(t,u) for k,t,u in (line.split("|") for line in
            (DOC/"参考资料.txt").read_text("utf8").splitlines() if line)}


class Study:
    def __init__(self):
        self.report=read_json(VERIFY/"result.json")
        ensure(self.report["status"]=="PASS" and read_json(VERIFY/"inputs.json")==manifest(),
               "Run verification after modifying the proof inputs.")
        self.names={t["name"][6:] for t in project.library()[0]}
        self.text=read_corpus()
        self.short=dict(zip(self.text["books"],SHORT,strict=True))
        self.cases={o["id"] for o in read_json(DATA/"经文命题.json")}
        self.numbers={o["id"] for o in read_json(DATA/"数字核对.json")["checks"]}
        self.focus={o["id"] for o in read_json(DATA/"精读索引.json")}
        self.bib=refs()
        self.pages=[]
        self.groups={}
        self.ids={"cover","toc","contents"}
        self.proofs=set()
        self.sources=set()
        for row in SRC.read_text("utf8").splitlines():
            s=row.strip()
            if not s or s.startswith("//"):continue
            if s.startswith("# "):
                parts=s[2:].split("|")
                ensure(len(parts) in (3,4),s)
                id,group,title=parts[:3]
                ensure(id not in self.ids and re.fullmatch(r"[a-z0-9-]+",id),id)
                self.ids.add(id)
                number=len(self.pages)+4
                self.pages.append(dict(id=id,group=group,title=title,number=number,
                                       style=parts[3] if len(parts)>3 else "",body=[]))
                self.groups.setdefault(group,[]).append(self.pages[-1])
            else:
                self.pages[-1]["body"].append(s)
        self.stats={"theorems":f'{self.report["theorems"]:,}',"modules":str(self.report["modules"]),
                    "safe":f'{self.report["kernel"]["REPLAYED_SAFE_CONSTANTS"]:,}',
                    "replay":f'{self.report["kernel"]["REPLAYED_THEOREM_CONSTANTS"]:,}',
                    "negative":str(len(self.report["rejected"])),
                    "pure":str(self.report["foundations"]["none"]),
                    "general":str(self.report["families"]["general"])}

    def link(self,x):
        if re.fullmatch(r"[\dA-Z]{3} \d+:\d+(-\d+)?",x):
            cite(self.text,x)
            b,k=x.split()
            return f'<a href="{READER}bible/{quote(x,safe="")}">{self.short[b]} {k}</a>'
        dest,rest=x.split(" ",1)
        label=escape(rest)
        if dest[0]=="#":
            ensure(dest[1:] in self.ids,dest)
            return f'<a href="{dest}">{label}</a>'
        key,_,value=dest.partition("/")
        ensure(key in ROUTES,dest)
        for routes,ids in [(["case","basis"],self.cases),(["focus"],self.focus),(["number"],self.numbers),
                           (["topic"],{str(i).zfill(2) for i in range(1,32)}),(["proof"],self.names)]:
            if key in routes and value:
                ensure(value in ids,value)
        return f'<a href="{READER}{dest}">{label}</a>'

    def rich(self,s):
        s=re.sub(r"\{\{(\w+)\}\}",lambda m:self.stats[m[1]],s)
        parts=re.split(r"(\[\[.*?\]\])",s)
        content="".join(self.link(v[2:-2]) if i%2 else escape(v) for i,v in enumerate(parts))
        return re.sub(r"\*\*(.*?)\*\*",r"<strong>\1</strong>",content)

    def bible(self,x):
        # The archive's brackets mark translator additions and remain intact here.
        return " ".join(escape(s) for _,s in cite(self.text,x))

    def source(self,keys):
        self.sources.update(keys)
        links=[f'<a href="{escape(self.bib[k][1])}">{escape(self.bib[k][0])}</a>' for k in keys]
        return '<p class="source">参读　'+"　".join(links)+"</p>"

    def table(self,rows):
        numeric=rows[0][0].startswith("~")
        if numeric:rows[0][0]=rows[0][0][1:]
        out=['<div class="data"><table'+(' class="nums"' if numeric else '')+'>']
        for i,row in enumerate(rows):
            ensure(len(row)==len(rows[0]),"Malformed row "+repr(row))
            tag="th" if i==0 else "td"
            if i==0:out.append("<thead>")
            if i==1:out.append("<tbody>")
            out.append("<tr>"+"".join(f"<{tag}>{self.rich(c)}</{tag}>" for c in row)+"</tr>")
            if i==0:out.append("</thead>")
        return "".join(out)+"</tbody></table></div>"

    def render(self,p):
        proofs=[]
        out=[]
        for line in blocks(p["body"]):
            if isinstance(line,list):
                out.append(self.table(line))
                continue
            k,_,s=line.partition(" ")
            if k=="@":
                proofs.extend(s.split())
            elif k=="=":
                out.append(self.source(s.split()))
            elif k==":":
                out.append(f'<blockquote class="quote">{self.bible(s)}<cite>{self.link(s)}</cite></blockquote>')
            elif k=="!":
                a,_,b=s.partition("|")
                ensure(b and len(b)>=15, "A readable paraphrase is required at "+p["id"])
                out.append(f'<div class="eq"><p class="plain">{self.rich(b)}</p><div class="formula">{self.rich(a)}</div></div>')
            elif k=="%":
                key,comment,*opts=s.split("|")
                out.append('<figure class="figure">'+figures.draw(key,opts)+
                           '<figcaption>'+self.rich(comment)+'</figcaption></figure>')
            elif k=="##":
                out.append("<h2>"+self.rich(s)+"</h2>")
            elif k in (">","?","~"):
                cls={">":"lead","?":"q","~":"more"}[k]
                out.append(f'<p class="{cls}">{self.rich(s)}</p>')
            else:
                out.append("<p>"+self.rich(line)+"</p>")
        return self.frame(**{**p,"body":"\n".join(out)},proofs=proofs)

    def frame(self,id,group,title,number,body,style="",proofs=()):
        anchors=[]
        for t in proofs:
            ensure(t in self.names,f"{id}: unknown theorem {t}")
            self.proofs.add(t)
            anchors.append(f'<a href="{READER}proof/{t}">{t}</a>')
        r='<div class="refs"><span>LEAN 4</span>'+"".join(anchors)+'</div>' if anchors else ""
        group=escape(group)
        return f"""<section id="{id}" class="sheet {style}">
        <header class="top"><a href="#cover"><i class="sign"></i>从「我」到邻舍</a><b>{group}</b></header>
        <div class="sheet-body"><h1>{escape(title)}</h1>
        {body}</div>
        <footer class="sheet-foot">{r}
        <div class="base"><a href="#toc">道与证明　/　目录</a><b>{number:02d}</b></div></footer>
        </section>"""

    def cover(self):
        return f"""<section class="sheet cover" id="cover">
        <div class="signature"><span><i class="sign"></i>道与证明</span><span>数学、经文与信仰</span></div>
        <h1>从<span>「我」</span>到邻舍</h1>
        <h2>基督教信仰的公理、模型与证明边界</h2>
        <p class="front">通读版　·　从一个人的疑问，到可以检验的推理</p>
        {figures.plate()}
        <p class="saying">{self.bible("1JN 4:11")}</p>
        <p class="book">约翰一书　四章十一节</p>
        <div class="bottom"><a href="#toc">进入目录</a><span>中文和合本　·　简体　·　六十六卷</span></div>
        </section>"""

    def toc(self,part):
        back=part==1
        entries=[(k,v) for k,v in self.groups.items() if (k.startswith(("三","四","五","附","结"))) == back]
        # Keep each thematic unit in one column. Long units may occupy a whole column.
        def cost(row):return len(row[1])+1.65
        total=sum(map(cost,entries))
        split=min(range(len(entries)+1),key=lambda j:abs(total/2-sum(map(cost,entries[:j]))))
        cols=[]
        for half in (entries[:split],entries[split:]):
            t=[]
            for k,items in half:
                links="".join('<a href="#{id}"><span>{title}</span><b>{number:02d}</b></a>'.format(**p) for p in items)
                t.append(f'<article><h2>{escape(k)}</h2>{links}</article>')
            cols.append('<div class="toc-col">'+"".join(t)+'</div>')
        text=('从共同前提出发，逐步检查哪些结论需要经文、解释、规范或信仰的支持。'
              if not back else '回到经文，逐条核对前提、证据与条件解。最后把分开的推导放在同一个模型里检验。')
        tail=('[[#contents 续读下页目录]]　·　[[home 打开互动阅读页]]' if not back else
              '[[#toc 返回上页目录]]　·　[[proof/Concordance.all_sheets 联合定理源码]]')
        body=f'<p class="lead">{text}</p><div class="toc">{"".join(cols)}</div><p class="more">{self.rich(tail)}</p>'
        return self.frame(["toc","contents"][part],"阅读次序　0"+str(part+1),
                          ["目录　｜　从主体到基督论","目录　｜　从经文到生活"][part],2+part,body)

    def build(self,compare=False):
        css=(DOC/"研究报告.css").read_text("utf8")
        items="\n".join([self.cover(),self.toc(0),self.toc(1),*(self.render(p) for p in self.pages)])
        count=len(self.pages)+3
        script="""const sheets=[...document.querySelectorAll(".sheet")],ix=document.querySelector(".sticky span");
        function mark(){
          const i=sheets.findIndex(s=>s.getBoundingClientRect().bottom>innerHeight*.32);
          ix.textContent="第 "+(i<0?sheets.length:i+1)+" 页 / "+sheets.length;
        }
        const btn=document.getElementById("math");
        btn.onclick=()=>{
          const at=sheets.find(s=>s.getBoundingClientRect().bottom>innerHeight*.32);
          const y=at?.getBoundingClientRect().top;
          const mode=document.body.classList.toggle("plain-only");
          btn.textContent=mode?"显示公式":"只读中文";
          btn.setAttribute("aria-pressed",String(mode));
          if(at)scrollBy({top:at.getBoundingClientRect().top-y,behavior:'instant'});
          mark();
        };
        addEventListener("scroll",mark,{passive:true});mark();"""
        text=f"""<!doctype html><html lang="zh-CN"><head><meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>从「我」到邻舍 · 道与证明</title><style>{css}</style></head>
        <body><nav class="sticky"><span></span><a href="#toc">目录上</a><a href="#contents">目录下</a>
        <button id="math" aria-pressed="false" type="button">只读中文</button>
        <a href="开始阅读.html">做实验</a><a href="output/pdf/从我到邻舍.pdf">读 PDF</a><a href="从存在出发/开始阅读.html">第二册</a></nav>
        <main>{items}</main><script>{script}</script></body></html>"""
        if compare:
            ensure(HTML.read_text(encoding="utf8")==text,"Rebuild the report after changing its sources")
        else:
            write(HTML,text)
        print(count,"pages;",len(self.proofs),"linked proofs;",len(self.sources),"reference links.","unused:",set(self.bib)-self.sources)
        return count


def open_page(c):
    p=c.new_page()
    p.emulate_media(media="print")
    p.goto(HTML.as_uri())
    p.evaluate("() => document.fonts.ready")
    return p


def check(p,trace):
    layout=p.evaluate(LAYOUT)
    failures=[d for d in layout if d["room"]<0 or d["wide"]]
    if trace:print(" ".join(f'{d["id"]}={d["room"]}' for d in layout))
    if failures:print("Out of bounds",failures)
    return not failures


def pdf(p):
    # Printed copies keep source names and internal destinations but omit local machine URLs.
    p.evaluate("""() => {
        document.querySelector('nav').remove();
        for (const a of document.querySelectorAll('a'))
          if(!/^(#|https:)/.test(a.getAttribute('href')))a.removeAttribute('href');
    }""")
    ensure(check(p,False),"Refusing to clip any page")
    payload=p.pdf(print_background=True,prefer_css_page_size=True,outline=True,tagged=True)
    PDF.parent.mkdir(parents=True,exist_ok=True)
    PDF.write_bytes(payload)
    print("PDF",PDF,len(payload),"bytes")


def run():
    ap=argparse.ArgumentParser()
    ap.add_argument("--pdf",action="store_true")
    ap.add_argument("--layout",action="store_true")
    args=ap.parse_args()
    Study().build()
    if args.layout or args.pdf:
        from localbrowser import chromium
        with chromium() as c:
            p=open_page(c)
            ok=check(p,args.layout)
            if args.pdf:
                ensure(ok,"Fix the flagged pages before printing")
                pdf(p)


if __name__=="__main__":run()
