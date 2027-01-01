"""Index cards for the optional source guide at the end of the third PDF."""
from collections import defaultdict
from html import escape
from pathlib import Path
from verify import ensure, ROOT

def organise(proofs,articles):
    groups = defaultdict(list)
    for k in sorted(proofs, key=lambda k: proofs[k]["line"]):
        groups[Path(proofs[k]["path"]).stem].append(k)
    titles={p["sid"]:(p["num"],p["title"]) for p in articles}
    pages=[]
    seen=set()
    for raw in (ROOT/"docs/查阅顺序.txt").read_text("utf8").splitlines():
        link,title,source,caption=raw.split("|")
        n,title_back=titles[link]
        no=len(articles)+4+len(pages)
        block={"sid":"ref"+str(no),"title":title,"ch":7,"num":no,"lead":caption,
               "back":link,"page":n,"backtitle":title_back,"names":[]}
        for tag in source.split():
            subject,_,scope=tag.partition(":")
            ensure(groups[subject],subject)
            l,r=map(int,scope.split("-")) if scope else (1,len(groups[subject]))
            for k in groups[subject][l-1:r]:
                ensure(k not in seen,k)
                seen.add(k)
                proofs[k]["anchor"]="note"+str(len(seen))
                proofs[k]["bookpage"]=no
                proofs[k]["topic"]=title
                block["names"].append(k)
        pages.append(block)
    ensure(set(proofs)==seen,set(proofs)-seen)
    return pages


def directory(groups):
    s='<blockquote class="intro">每条定理都有一句中文解释。想核对某一句，再按主题来这里找。点正文页脚的英文名，也能直接跳到那条解释。</blockquote>'
    s+='<div class="lookupgrid">'
    for col in [groups[:20],groups[20:]]:
        s+='<div>'
        for p in col:
            s+=f'<a href="#{p["sid"]}"><span>{escape(p["title"])}</span><b>{p["num"]}</b></a>'
        s+='</div>'
    s+='</div><aside>查阅页把每条证明的要点压成一句话，有时要连同页首给出的条件一起读。完整前提和源代码可在离线阅读页的“查证明”中找到。文件名旁的数字是源码行号。</aside>'
    return s


def page(info,proofs):
    head=f'<blockquote class="intro">{escape(info["lead"])}</blockquote>'
    buf=['<div class="entries">']
    for k in info["names"]:
        e=proofs[k]
        sub=e["path"].rsplit("/",1)[-1]
        display=k.replace(".",".<wbr>",1) if len(k)>26 else k
        plain=e["plain"]
        split=max(0,len(plain)-6)
        while split and plain[split] in "。，！？、”）0123456789":split-=1
        buf.append(f'<article class="entry" id="{e["anchor"]}">'
                   f'<div><a href="#proof/{k}" data-proof="{k}">{display}</a>'
                   f'<span>{sub}　{e["line"]}</span></div>'
                   f'<p>{escape(plain[:split])}<span class="tail">{escape(plain[split:])}</span></p></article>')
    buf.append('</div>')
    nav=f'<div class="back"><a href="#{info["back"]}">回正文　{info["page"]:02d}　{escape(info["backtitle"])}</a><a href="#lookup">查阅目录</a></div>'
    return head+"".join(buf),nav
