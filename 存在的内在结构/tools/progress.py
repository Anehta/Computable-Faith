"""Render the manually dated research record. No background processes."""
from pathlib import Path
from html import escape
import json
import argparse
from datetime import datetime

VOL=Path(__file__).resolve().parents[1]
ROOT=VOL.parent
LOG=VOL/"记录/进度.jsonl"
MD=ROOT/"研究进度.md"
HTML=ROOT/"研究进度.html"
KINDS=["已复验","已编译","反例","修订","研究中","已交付","待检验","复算通过"]
FIELDS=[("ask","想弄清什么"),("try","这次怎么做"),("get","得到了什么"),("edge","还不能说什么"),("next","接下来查什么")]

def load():
    data=[json.loads(s) for s in LOG.read_text("utf8").splitlines() if s.strip()]
    last=None
    for i,row in enumerate(data,1):
        d=datetime.fromisoformat(row["when"])
        assert row["id"]==i and d.tzinfo and (not last or d>=last)
        last=d
        assert row["kind"] in KINDS and all(row[k].strip() for k,_ in FIELDS)
        for label,path in row['links']:
            assert label and (ROOT/path).is_file() and (ROOT/path).resolve().is_relative_to(ROOT),path
    return data

def push(record):
    old=load() if LOG.exists() else []
    when=record.pop("when",None) or datetime.now().astimezone().isoformat(timespec="seconds")
    assert all((ROOT/f).is_file() for _,f in record['links'])
    assert record['kind'] in KINDS and all(record[k].strip() for k,_ in FIELDS)
    assert not old or datetime.fromisoformat(old[-1]['when'])<=datetime.fromisoformat(when)
    assert not any(row['title']==record['title'] for row in old)
    with LOG.open('a',encoding='utf8',newline='\n') as f:
        f.write(json.dumps(dict(id=len(old)+1,when=when,**record),ensure_ascii=False)+'\n')

def stamp(r):
    return datetime.fromisoformat(r['when']).strftime("%Y-%m-%d %H:%M:%S")

def render(check=False):
    d=load()
    phases=list(dict.fromkeys(x["phase"] for x in d))
    last=d[-1]
    intro='保留“至少有一样东西存在”。从第 38 条起，我们允许加入有理由的信仰前提，逐条查它能推出什么、付出了什么、能不能再少。'
    note='时间为北京时间。前两册按既有本机报告回填。已编译指相应模块通过 Lean 检查。已复验还要从空目录重新构建并重放安全声明。反例针对写下来的那一步推理。定理数不等于教义数。'
    md=['# 研究进度　从存在到基督','',intro,'',
        '[先读 17 页系统导读](output/pdf/我们的形式化系统.pdf)　·　[导读网页版](我们的形式化系统.html)　·　[三行 Lean 示例](tools/导读示例.lean)　·　[独立源码](output/pdf/导读证明.lean)　·　[导读核验](verification/导读核验.json)','',
        '[第五册读本](认出基督/开始阅读.html)　·　[第五册 PDF](output/pdf/认出基督.pdf)　·　[再来一章](认出基督/开始阅读.html#p65)　·　[离线研究台](认出基督/研究台.html)　·　[第五册核验](认出基督/verification/result.json)','',
        '**第五册要点**　原 22 题的 82 项清单看 268、273 和 279。对照 206、270、278 与 289 看四次循环检查。284 至 290 查三位一体、再来与时间。292 至 294 区分 9 项历史条件、27 项独立工作及另须接受的救恩判断。','',
        '[第四册离线阅读](少量公理与教义/开始阅读.html)　·　[第四册 PDF](output/pdf/少量公理与教义.pdf)　·　[第 57 页的方案](少量公理与教义/开始阅读.html#p57)　·　[第四册核验](少量公理与教义/verification/result.json)','',
        '**第四册要点**　先读第 60 条的创造条件和第 75 条的个人关系。第 89 至 90 条把三位有别与恰好三位分开，第 91 至 94 条在 85 个候选中核对最少数和删减反例。第 96 至 98 条从反面列清哪些项不能同弃，并给出手算下限的办法。','',
        '[第三册离线阅读](存在的内在结构/开始阅读.html)　·　[第三册 PDF](output/pdf/存在的内在结构.pdf)　·　[第三册核验](存在的内在结构/verification/result.json)','','**第三册要点**　314 条独立工程定理和 26 条跨册对照均通过空目录复验。仅从非空推出的完整教义为 0 条。第 21 条看“一位”，第 24 条看“三位”，第 15、18、19 条看“永远”，第 28 条看和基督的对照。','','[打开进度页](研究进度.html)　·　[原始记录](存在的内在结构/记录/进度.jsonl)','',
        f"更新于 {stamp(last)}。共 {len(d)} 条记录，最近的在前。",'','**这一轮的结果**　'+last["get"],'','**仍需查证**　'+last["next"],'',note,'']
    cards=[]
    for r in reversed(d):
        ident=f'{r["id"]:02d}'
        title=ident+'　'+r['title']
        meta=stamp(r)+'　·　'+r['phase']+'　·　'+r["kind"]
        md+=['## '+title,'',meta,'']
        sections=[]
        for key,label in FIELDS:
            md+=['**'+label+'**　'+r[key],'']
            sections.append(f'<dt>{label}</dt><dd>{escape(r[key])}</dd>')
        md+=['　·　'.join(f'[{a}]({p})' for a,p in r['links']),'']
        nav=''.join(f'<a href="{escape(p)}">{escape(a)}</a>' for a,p in r['links'])
        tone='rust' if r['kind'] in ('反例','修订') else ''
        cards.append(f'<article id="e{ident}" data-phase="{r["phase"]}" data-kind="{r["kind"]}"><div class="meta"><b class="{tone}">{r["kind"]}</b><span>{r["phase"]}　{stamp(r)}</span><a href="#e{ident}">№ {ident}</a></div><h2>{escape(r["title"])}</h2><dl>{"".join(sections)}</dl><div class="files">{nav}</div></article>')
    def opts(xs):return ''.join(f'<option>{escape(x)}</option>' for x in xs)
    template=(VOL/"记录/页面.html").read_text("utf8")
    values={'intro':intro,'note':note,'when':stamp(last),'count':str(len(d)),'most':escape(last['get']),'next':escape(last['next']),'phases':opts(phases),'kinds':opts([s for s in KINDS if s in {r["kind"] for r in d}]),'cards':'\n'.join(cards)}
    for k,v in values.items():template=template.replace('{{'+k+'}}',v)
    for p,content in [(MD,'\n'.join(md)),(HTML,template)]:
        if check:assert p.read_text("utf8")==content,p
        else:p.write_text(content,encoding="utf8",newline="\n")
    print("Progress",len(d),stamp(last),last['title'])

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--check",action="store_true")
    render(ap.parse_args().check)
