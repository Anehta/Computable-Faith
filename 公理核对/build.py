"""Build, print and audit the local supplement. Run with CPython, Playwright, PyMuPDF and pypdf."""
from pages import *
import sys, tempfile, unicodedata, difflib, subprocess, shutil, io
import pymupdf as fitz
from pypdf import PdfReader
sys.path.insert(0,str(ROOT/'认出基督/tools'))
from localbrowser import chromium

TEMP=ROOT/'tmp/pdfs/axiom-list'
TEMP.mkdir(exist_ok=True,parents=True)
out=TEMP/'review.pdf'
def generate():
    verify_inputs()
    write_csv()
    write_plain()
    js=lambda v: json.dumps(v,ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    opts=''.join(f'<option value="{k}">{v["title"]}</option>' for k,v in sets.items())
    s=read(HERE/'template.html')
    for k,v in dict(STYLE=read(HERE/'style.css'),PAGES='\n'.join(build_pages()),OPTIONS=opts,
                DATA=js(sets),HEADERS=js(headers),FIELDS=js(fields)).items():
        s=s.replace('__'+k+'__',v)
    assert '__PAGES__' not in s and '__DATA__' not in s
    HTML.write_text(s,encoding="utf-8",newline="\n")
    for path,key in [(CSV,"final"),(LITERAL,"literal"),(POOL,'catalogue')]:
        with path.open(encoding='utf-8-sig',newline='') as source:
            data=list(csv.reader(source))
        assert data[0]==headers and data[1:]==[[r[f] for f in fields] for r in sets[key]["rows"]]

def norm(s):
    return ''.join(unicodedata.normalize('NFKC',s).split()).replace('‐','-').replace('−','-')
def verify(condition,info):
    if not condition: raise ValueError(info)

def render(file,preview=False):
    with chromium() as browser:
        page=browser.new_page()
        errors=[]
        page.on('pageerror',lambda error:errors.append(str(error)))
        page.emulate_media(media='print')
        page.goto(HTML.resolve().as_uri())
        page.evaluate('document.fonts.ready')
        assert not errors,errors
        content=page.eval_on_selector_all('.sheet',"""els=>els.map(p=>{
        const box=p.getBoundingClientRect(),footer=p.querySelector('.folio').getBoundingClientRect(),main=p.querySelector('.content').getBoundingClientRect();
        return {id:p.id,gap:(footer.y-main.bottom)*25.4/96,over:p.scrollWidth-p.clientWidth,title:p.querySelector('h1,h2').innerText,text:p.innerText};})""")
        print('空白 mm',[(q['id'],round(q['gap'],1)) for q in content])
        assert len(content)==20
        if not preview:
            for q in content:
                verify(q["gap"]>=1.8 and q["over"]==0,(q["id"],q['gap'],q['over']))
        page.pdf(path=str(file),format='A4',prefer_css_page_size=True,print_background=True,tagged=True,outline=True)
    return content
def check(file,pages,preview=False):
    rd=PdfReader(file)
    result=[]
    with fitz.open(file) as doc:
        print('实际页数',len(doc),'书签',len(doc.get_toc()))
        if not preview:
            assert len(doc)==len(pages)==len(rd.pages)==20
        for i,pg in enumerate(doc):
            if i>=len(pages):break
            txt=pg.get_text()
            a,b=norm(pages[i]['text']),norm(txt)
            if a!=b:
                if preview:
                    j=next((j for j in range(min(len(a),len(b))) if a[j]!=b[j]),min(len(a),len(b)))
                    print('diff',i+1,j,'source',a[max(0,j-13):j+32],'pdf',b[max(0,j-13):j+32],len(a),len(b))
                else:
                    verify(a==b,('text',i+1,''.join(difflib.unified_diff([a],[b]))[:400]))
            links=[l for l in pg.get_links() if l['kind'] in (fitz.LINK_GOTO,fitz.LINK_NAMED)]
            if not preview:
                assert norm(pages[i]['title']) in norm(rd.pages[i].extract_text()),i+1
                assert all(0<=l['page']<len(doc) for l in links),i+1
                assert len(links)>=1,i+1
                assert 594<pg.rect.width<597 and 841<pg.rect.height<844
                for block in pg.get_text('blocks'):
                    assert 28<=block[0]<block[2]<=pg.rect.width-28 and 20<=block[1]<block[3]<=pg.rect.height-16,(i+1,block[:4])
            result.append({'page':i+1,'chars':len(b),'same':a==b,'links':len(links),'gap_mm':round(pages[i]['gap'],2)})
        if not preview:
            assert len(doc.get_toc())>=len(doc)
            fonts={font[0] for page in doc for font in page.get_fonts() if font[0]}
            for x in fonts:
                if doc.xref_get_key(x,'Subtype')[1]=='/Type3':
                    assert doc.xref_get_key(x,'CharProcs')[0] in ('dict','xref')
                    assert doc.xref_get_key(x,'ToUnicode')[0]=='xref'
                else:
                    assert doc.extract_font(x)[3],x
            print("内嵌字体",len(fonts))
    return result
def png(file,dpi=100):
    exe=shutil.which('pdftoppm')
    if exe:
        subprocess.run([exe,"-png","-r",str(dpi),str(file),str(TEMP/'check')],check=True)
    else:
        with fitz.open(file) as doc:
            for i,page in enumerate(doc):
                page.get_pixmap(dpi=dpi,alpha=False).save(TEMP/f'check-{i+1:02d}.png')
def interactive():
    with chromium() as browser:
        page=browser.new_page()
        errors=[]
        page.on('pageerror',lambda error:errors.append(str(error)))
        page.goto(HTML.resolve().as_uri())
        info={}
        assert page.locator("#group").input_value()=="final"
        for k in sets:
            page.select_option("#group",k)
            total=len(sets[k]["rows"])
            assert page.locator("#rows details").count()==total
            assert page.locator("#rows summary b").all_text_contents()==[r['id'] for r in sets[k]['rows']]
            assert page.locator("#rows .what").all_text_contents()==[r['plain'] for r in sets[k]['rows']]
            info[k]=total
        for group,expected in [('final',1),('literal',0),('catalogue',1)]:
            page.select_option('#group',group)
            page.fill('#q','113')
            assert page.locator("#rows details").count()==expected
        page.select_option('#group','broad')
        page.select_option('#rev','额外')
        assert page.locator("#rows details").count()==31
        page.click('#toggle')
        assert page.locator('#rows details[open]').count()==31
        with page.expect_download() as response:
            page.click('#save')
        csvData=list(csv.reader(io.StringIO(response.value.path().read_text(encoding='utf-8-sig'))))
        assert csvData[1:]==[[r[k] for k in fields] for r in extra]
        page.click('#reset')
        page.fill('#q','74')
        assert page.locator('#rows summary b').all_text_contents()==['74']
        page.select_option('#group','final')
        for k in ['#74','78','118']:
            page.fill('#q',k)
            assert not page.locator("#rows details").count()
        page.fill('#q','F07')
        assert page.locator('#rows details').count()==1
        page.click('#rows summary')
        assert '亲见' in page.locator('#rows details[open]').inner_text()
        page.click('#reset')
        # Compare the web page with the explicit fixed-set and two-slot formula.
        # Test all single removals/additions plus a deterministic sample of pairs and subsets.
        audit=page.evaluate("""()=>{
            const alphabet=sets.catalogue.rows.map(r=>r.id);
            const fixed=sets.literal.rows.map(r=>r.id).filter(k=>k!=="20"&&k!=="F10");
            let tests=0;
            function audit(sel){
              const result=answersFor(sel);
              const missing=fixed.filter(i=>!sel.has(i)).length+Number(!sel.has("20")&&!sel.has("46"))+Number(!sel.has("F10")&&!sel.has("74"));
              for(let j=0;j<2;++j){
                const total=missing+(j&&!sel.has("113")?1:0);
                if(result[j].count!==total||result[j].valid!==(total===0))throw Error("组合测试不一致 "+tests);
              }
              tests++;
            }
            for(const group of bundles)for(const xs of group){
              const c=new Set(xs);audit(c);
              for(const x of alphabet){const u=new Set(c);u.delete(x);audit(u);u.add(x);audit(u);}
            }
            for(let i=0;i<alphabet.length;i++)for(let j=i+1;j<alphabet.length;j++){
              const t=new Set(alphabet);t.delete(alphabet[i]);t.delete(alphabet[j]);audit(t);
            }
            for(let i=0;i<300;i++)audit(new Set(alphabet.filter((_,j)=>((j*53+17*i+7*i*j)%151)<(i%146))));
            return tests;
        }""")
        assert audit==8*(1+2*142)+142*141//2+300
        print('试删与组合核对',audit)
        page.click('#labView')
        assert page.locator('#lab').is_visible() and not page.locator('#app').is_visible()
        def checkLab(n,a,b):
            assert page.locator('#selection input:checked').count()==n
            assert page.locator('#results>div').evaluate_all("els=>els.map(e=>e.dataset.ok==='true')")==[a,b]
        checkLab(122,True,True)
        page.click('#drop113')
        checkLab(121,True,False)
        page.click('#alt20')
        page.click('#alt410')
        checkLab(121,True,False)
        assert page.locator('#selection input[value="46"]').is_checked()
        assert page.locator('#selection input[value="74"]').is_checked()
        page.fill('#querylab','F07')
        assert page.locator('#selection input').count()==1
        page.locator('#selection input').uncheck()
        page.click('#clearFilters')
        checkLab(120,False,False)
        assert 'F07' in page.locator('#anchor').inner_text()
        with page.expect_download() as response:
            page.click('#labDownload')
        output=list(csv.reader(io.StringIO(response.value.path().read_text(encoding='utf-8-sig'))))
        assert [r[0] for r in output[1:]]==[r["id"] for r in sets["plan011"]["rows"] if r["id"]!="F07"]
        page.select_option('#preset','catalogue')
        checkLab(142,True,True)
        page.select_option('#preset','empty')
        checkLab(0,False,False)
        assert page.locator('#labDownload').is_disabled()
        page.click('#restart')
        checkLab(122,True,True)
        for size in [1280,390,320]:
            page.set_viewport_size({'width':size,'height':920})
            assert page.evaluate("document.documentElement.scrollWidth <= window.innerWidth+1"),size
            page.screenshot(path=str(TEMP/f'lab-{size}.png'))
        page.click('#searchView')
        assert page.locator('#app').is_visible() and not page.locator('#lab').is_visible()
        page.set_viewport_size({'width':1280,'height':920})
        for size in [390,1280]:
            page.set_viewport_size({'width':size,'height':920})
            assert page.evaluate("document.documentElement.scrollWidth <= window.innerWidth")
            page.screenshot(path=str(TEMP/f'screen-{size}.png'))
        page.click('#readView')
        assert page.locator('#document').is_visible()
        page.locator('#p1 .index a[href="#p15"]').click()
        assert page.url.endswith('#p15') and page.locator("#p15").bounding_box()['y']<100
        page.click('#searchView')
        assert page.locator('#app').is_visible()
        page.set_viewport_size({'width':390,'height':920})
        page.locator('[data-target="p19"]').click()
        assert page.evaluate("document.documentElement.scrollWidth <= window.innerWidth+1")
        assert 0<=page.locator("#p19").bounding_box()['y']<=110
        assert not errors,errors
        return info

proofs=['Audit','Reverse','Coming','Refine','Scope','Bridge','Cases','Minimum','Routes','Closed','Witness']
def audit_lean():
    inputCounts=verify_inputs()
    print('版本一致',inputCounts)
    for script in proofs:
        raw=read(HERE/(script+'.lean'))
        assert not re.search(r'(?m)\b(sorry|admit|sorryAx|unsafe|axiom)\b',raw),script
    deps=re.findall(r"^'([^']+)' depends on axioms: \[([^\]]+)\]",lean,re.M)
    assert len(deps)==37 and len({x[0] for x in deps})==37
    assert 'Scope.Witness.independent' in lean and 'Scope.exactForm' in lean
    good={'propext','Classical.choice','Quot.sound'}
    assert all(set(o.split(', '))<=good for n,o in deps)
    runs={}
    checks={}
    for f in ['kernel','whole']:
        log=read(HERE/(f+'.log'))
        assert log.strip().endswith("KERNEL_REPLAY PASSED") and 'NEW_LOGICAL_AXIOMS 0' in log,f
        assert set(re.findall(r'^FOUNDATION (.+)$',log,re.M))==good
        mod=re.findall(r'^CHECKED_MODULE (\S+) (\d+) (\d+)$',log,re.M)
        numbers={k:int(v) for k,v in re.findall(r'^([A-Z_]+) (\d+)$',log,re.M)}
        assert numbers["PROJECT_MODULES"]==len(mod)==len(set(n for n,*_ in mod))
        assert sum(int(c) for _,c,_ in mod)==numbers["PROJECT_CONSTANTS"]
        assert numbers["REPLAYED_SAFE_CONSTANTS"]+numbers['REPLAY_SKIPPED']==numbers["PROJECT_CONSTANTS"]
        assert {'Audit','Coming','Reverse'}<={n for n,*_ in mod}
        if f=='kernel':assert set(proofs)=={n for n,*_ in mod}
        if f=='whole':
            assert set(proofs)<={n for n,*_ in mod}
            assert numbers['PROJECT_MODULES']>640
            assert numbers['REPLAYED_THEOREM_CONSTANTS']>10354
        runs[f]=numbers
        checks[f]={n:int(size) for n,size,_ in mod}
    assert all(checks["whole"][n]==size for n,size in checks['kernel'].items())
    return dict(inputs=inputCounts,dependencies=len(deps),runs=runs)
def issue(preview=False):
    generate()
    pages=render(out,preview)
    results=check(out,pages,preview)
    png(out,96)
    if preview: return
    assert all(norm(r['plain']) in norm(''.join(p['text'] for p in pages)) for r in rows('final')[1:])
    probe=interactive()
    meta=audit_lean()
    assert out.is_file()
    PDF.parent.mkdir(exist_ok=True,parents=True)
    shutil.copy2(out,PDF)
    assert digest(out)==digest(PDF)
    newFiles=[HERE/(n+'.lean') for n in proofs+['Export','Replay']]
    newFiles+=[HERE/n for n in ('inventory.py','verify.py','pages.py','build.py','style.css','template.html','kernel.log','whole.log','lean.txt')]
    newFiles+=[HTML,PDF,CSV,LITERAL,POOL,PLAIN,HERE/'公理清单.csv']
    newFiles+=[HERE/n for n in ('README.md','pack.py','复验.cmd')]
    newFiles+=[ROOT/p for p in ('认出基督/verification/inputs.json','认出基督/docs/问题.json','认出基督/tools/localbrowser.py',
        '少量公理与教义/docs/候选.txt','少量公理与教义/verification/全题方案.tsv',
        '少量公理与教义/verification/位格方案.tsv')]
    lines=[l.split('|') for l in read(PLAIN).splitlines() if re.match(r'^\| \d+ \|',l)]
    assert [int(l[1]) for l in lines]==list(range(1,123))
    assert [(l[2].strip(),l[3].strip(),l[4].strip()) for l in lines]==[(r['id'],r['kind'],r['plain']+'。') for r in rows('final')]
    meta.update({'date':DATE,'pdf':results,'interactive':probe,'selection_tests':8*(1+2*142)+142*141//2+300,
               'file_hashes':{f.relative_to(ROOT).as_posix():digest(f) for f in newFiles}})
    (HERE/'核对结果.json').write_text(json.dumps(meta,ensure_ascii=False,indent=2),encoding="utf-8")
    print('PASS',len(results),'pages',sum(r['links'] for r in results),'links',len(probe),'lists',PDF)
if __name__=='__main__':
    issue('--preview' in sys.argv)
