"""Write the local text, CSV and offline printable edition. Preview stays under tmp."""
import argparse, csv, json, re, sys, unicodedata
from pathlib import Path
from audit import H,P,R,check_export,check_log,EXPORT,REPLAY,require,sha
from layout import doc,rows,PDF,HTML,CSV
sys.path.insert(0,str(R/'认出基督/tools'))
from localbrowser import chromium
import pymupdf, pypdf
WORK=R/'tmp/pdfs/axiom-list/tally'
def normal(text):
    return re.sub(r'\s+', '', unicodedata.normalize("NFKC",text))
def make(preview):
    WORK.mkdir(parents=True,exist_ok=True)
    if preview:
        export,log=WORK/'export.log',WORK/'replay.log'
        pdf,html,csvfile=WORK/'sample.pdf',WORK/'sample.html',WORK/'sample.csv'
    else:
        export,log=EXPORT,REPLAY
        pdf,html,csvfile=PDF,HTML,CSV
    groups,names=check_export(export.read_text(encoding='utf-8-sig'))
    check_log(log.read_text(encoding='utf-8-sig'))
    table=list(rows(groups,names))
    require(len(table)==44 and sum(r[4]=="是" for r in table)==41 and sum(r[5]=="是" for r in table)==38,'行数不对')
    with csvfile.open('w',encoding='utf-8-sig',newline='') as f:
        w=csv.writer(f)
        w.writerow('序号 主题 中文短释 处理 计入41项 计入最少38项 依据或重复来源 Lean目标 详细说明'.split())
        w.writerows(table)
    with csvfile.open(encoding='utf-8-sig',newline='') as f:
        require(list(csv.reader(f))[1:]==table,'回读表格不一致')
    html.write_text(doc(table),encoding='utf-8',newline='\n')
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
        print('页面底部剩余毫米',[(v['id'],v['safe_mm'],v['oversize']) for v in check],flush=True)
        if not preview:
            require(len(check)==4 and all(v['safe_mm']>=3 and not v['oversize'] for v in check),'排版越界')
        buff=page.pdf(print_background=True,prefer_css_page_size=True,tagged=True,outline=True,format="A4")
    pdf.parent.mkdir(parents=True,exist_ok=True)
    testpath=WORK/'validate.pdf'
    testpath.write_bytes(buff)
    reader=pypdf.PdfReader(testpath)
    require(len(reader.pages)==4 and all(590<=float(p.mediabox.width)<=600 and 838<=float(p.mediabox.height)<=846 for p in reader.pages),'页数或尺寸不对')
    errors=[]
    with pymupdf.open(testpath) as saved:
        require(len(saved)==len(check),'PDF页数和HTML不一致')
        for i,pg in enumerate(saved):
            a=normal(check[i]['text'])
            b=normal(pg.get_text())
            if a!=b:
                x=next((x for x,(c,d) in enumerate(zip(a,b)) if c!=d),min(len(a),len(b)))
                errors.append((i+1,len(a),len(b),x,a[max(x-9,0):x+22],b[max(x-9,0):x+22]))
            require('\ufffd' not in b and '\x00' not in b,'无效字符')
            require(all(d[0]>=0 and d[1]>=0 and d[2]<=pg.rect.x1+.3 and d[3]<=pg.rect.y1+.3 for d in pg.get_text("blocks")),'越出纸张')
        alltext=normal(''.join(p.get_text() for p in saved))
        for _,label,summary,*_ in table:
            if normal(summary) not in alltext: errors.append(('目标短释不全',label))
        print('页面正文比对',errors[:7] if errors else "4 页与网页一致，44 个目标均完整。",flush=True)
        print('页数',len(saved),'规范化字符数',len(alltext),'文件字节',len(buff),flush=True)
    if not preview: require(not errors,'文字核验失败')
    pdf.write_bytes(buff)
    if not preview:
        require(sha(pdf)==sha(testpath),'最终 PDF 写入异常')
        package=[*sorted(H.glob("*.lean")),*sorted(H.glob("*.py")),H/"目标短释.txt",H/"复验.cmd",
                 H/"README.md",EXPORT,REPLAY,HTML,CSV,PDF,P/"核对结果.json"]
        payload={"version":"2026-12-29","inputs":122,"projected":44,"counted":41,"minimum_subset":38,
           "minimum_inputs_41":121,"minimum_inputs_with_beneficiary":122,"A0_only":0,
           "groups":groups,"pages":len(check),"page_gaps_mm":[v["safe_mm"] for v in check],
           "sha256":{str(path.relative_to(R).as_posix()):sha(path) for path in package}}
        (H/"核对结果.json").write_text(json.dumps(payload,ensure_ascii=False,indent=2)+'\n',encoding="utf-8",newline="\n")
    print(pdf)
if __name__=='__main__':
    q=argparse.ArgumentParser()
    q.add_argument('--preview',action='store_true')
    make(q.parse_args().preview)
