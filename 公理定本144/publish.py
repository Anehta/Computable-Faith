"""Build the offline book and verify its printed A4 pages against the DOM."""
import argparse, json, sys, unicodedata, re
from pathlib import Path
from audit import H, P, R, EXPORT, REPLAY, WHOLE, check_export, check_log, counts, require
from records import BOOK, PDF, INPUT, OUT, CROSS, VERSE, join, write_csv
from layout import document
sys.path.insert(0,str(R/'认出基督/tools'))
from localbrowser import chromium
import pymupdf, pypdf
WORK=R/"tmp/pdfs/edition144"
def normal(text):
    return re.sub(r'\s+', '', unicodedata.normalize("NFKC",text))
def make(preview,screen):
    WORK.mkdir(parents=True,exist_ok=True)
    dest=WORK if preview else H
    html=dest/BOOK.name
    pdf=dest/PDF.name if preview else PDF
    if preview:
        out=(EXPORT if EXPORT.is_file() else WORK/"checktemp.log").read_text(encoding="utf-8-sig")
        stats={"modules":36,"total":676}
    else:
        out=EXPORT.read_text(encoding="utf-8")
        stats={}
        for name,file in [("modules",REPLAY),("total",WHOLE)]:
            content=file.read_text(encoding="utf-8")
            check_log(content,file==WHOLE)
            stats[name]=counts(content)["PROJECT_MODULES"]
    data=join(out)
    for target,rows in zip([INPUT,OUT,CROSS,VERSE],data[1:]):
        write_csv(dest/target.name,rows)
    html.write_text(document(data,stats,screen or not preview),encoding="utf-8",newline="\n")
    with chromium() as browser:
        page=browser.new_page()
        page.emulate_media(media='print')
        page.goto(html.resolve().as_uri(),wait_until='load')
        page.evaluate('() => document.fonts.ready')
        check=page.evaluate("""() => Array.from(document.querySelectorAll("article"),pg=>{
          const rect=e=>e.getBoundingClientRect();
          const at=k=>pg.querySelector(k);
          const body=at(".content"), outer=rect(pg), main=rect(body);
          const boxes=Array.from(body.querySelectorAll("p,td,th,h2,h3,b,aside,div"));
          return {id:pg.id,safe_mm:+((rect(at(".folio")).top-main.bottom)*25.4/96).toFixed(2),
             oversize:boxes.filter(v=>v.scrollWidth>v.clientWidth+2&&v.clientWidth>1||rect(v).right>outer.right+1).map(v=>v.innerText.slice(0,25)),
             text:pg.innerText};
          })""")
        print('页面底部剩余毫米',[v['safe_mm'] for v in check],flush=True)
        print('超宽',[(v['id'],v['oversize']) for v in check if v['oversize']])
        if not preview:
            require(len(check)==21 and all(v['safe_mm']>=3 and not v['oversize'] for v in check),'排版越界')
        buff=page.pdf(print_background=True,prefer_css_page_size=True,tagged=True,outline=True,format="A4")
    testpath=WORK/"validate.pdf"
    testpath.write_bytes(buff)
    reader=pypdf.PdfReader(testpath)
    errors=[]
    require(len(reader.pages)==21 and all(590<=float(p.mediabox.width)<=600 and 838<=float(p.mediabox.height)<=846 for p in reader.pages),'页数或尺寸不对')
    with pymupdf.open(testpath) as saved:
        require(len(saved)==len(check),'PDF 页数与网页不符')
        links=0
        glyphs=0
        for i,pg in enumerate(saved):
            a=normal(check[i]['text'])
            b=normal(pg.get_text())
            glyphs+=len(b)
            if a!=b:
                x=next((x for x,(c,d) in enumerate(zip(a,b)) if c!=d),min(len(a),len(b)))
                errors.append((i+1,len(a),len(b),x,a[max(x-8,0):x+21],b[max(x-8,0):x+21]))
            require('\ufffd' not in b and '\x00' not in b,'无效字符')
            if not preview:
                require(all(d[0]>=0 and d[1]>=0 and d[2]<=pg.rect.x1+1 and d[3]<=pg.rect.y1+1 for d in pg.get_text("blocks")),'文字边界超出页面')
            links+=len(pg.get_links())
        print('页数',len(saved),'文字比对差异',errors[:4],'链接数',links,'书签',len(saved.get_toc()),'核对字数',glyphs)
        if not preview:
            require(not errors and links>=30 and len(saved.get_toc())>=21,"PDF 校验失败")
            for q in ["144条公理","49项","46项"]:
                require(q in normal(saved[0].get_text()),q)
            summary={"pages":len(saved),"links":links,"bookmarks":len(saved.get_toc()),"text_chars":glyphs,
                "all_pages_text_identical_to_print_dom":not errors,"bottom_clearance_mm":[t["safe_mm"] for t in check],
                "overwide":sum(len(t["oversize"]) for t in check)}
            (H/"版面核验.json").write_text(json.dumps(summary,ensure_ascii=False,indent=2)+"\n",encoding="utf-8",newline="\n")
    pdf.parent.mkdir(parents=True,exist_ok=True)
    pdf.write_bytes(buff)
    print(pdf, len(buff))
if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--preview",action="store_true")
    parser.add_argument("--screen",action="store_true")
    args=parser.parse_args()
    make(args.preview,args.screen)
