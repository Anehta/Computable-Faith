"""Exercise the real HTML build in a clean offline Chromium profile.

Use --all to check all reading editions and every detail route. Requires
Playwright and chromium-headless-shell. Only transient test files are created.
"""
from __future__ import annotations
from pathlib import Path
import argparse
import json
import re
import sys
import tempfile
import corpus
import library

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0,str(ROOT/"认出基督"/"tools"))
from localbrowser import chromium

HTML = ROOT/"index.html"
URL = HTML.as_uri()
act = lambda name: '[data-act="'+name+'"]'


def exercise(all_editions=False):
    pages = 0
    problems = []
    network = []
    info = json.loads((HERE/"source"/"languages.json").read_bytes())
    selected = list(info) if all_editions else [k for k in "zh-Hans zh-Hant en fr es ar he sw ta ja ko hi ur yo am bo".split() if k in info]
    with chromium() as browser, tempfile.TemporaryDirectory(prefix="credo-reader-") as scratch:
        tab = browser.new_page()
        tab.set_default_timeout(10000)
        tab.on("pageerror", lambda exc: problems.append(str(exc)[:400]))
        tab.on("console", lambda m: problems.append(m.text[:300]) if m.type in ('error','warning') else None)
        tab.on("request", lambda r: network.append(r.url[:200]) if re.match('https?://',r.url) else None)

        def ready(address):
            nonlocal pages
            tab.wait_for_function("a=>document.getElementById('main').dataset.ready===a",arg=address)
            pages+=1
            result = tab.evaluate("""() => {
              const root=document.documentElement, main=document.querySelector('main')
              const ids=Array.from(document.querySelectorAll('[id]'),n=>n.id)
              const bad=Array.from(document.querySelectorAll('main a[href^="#"]')).filter(n=>/undefined|null/.test(n.hash))
              const heading=main.querySelector('h1')?.textContent?.trim()
              return [root.lang,root.dir,root.scrollWidth,root.clientWidth,
                      Boolean(heading),new Set(ids).size===ids.length,bad.length]
            }""")
            code=address.split('/')[0]
            if not (result[0]==code and result[1]==('rtl' if info[code]["rtl"] else 'ltr')
                    and result[2] <= result[3]+1 and all(result[4:6]) and not result[6]):
                why=tab.evaluate("""() => Array.from(document.querySelectorAll('header *,main *,footer *'))
                  .filter(n=>!n.closest('nav,.tablewrap,.book-tabs,.tags,pre') &&
                         (n.getBoundingClientRect().right>innerWidth+1||n.getBoundingClientRect().left< -1))
                  .slice(0,5).map(n=>[n.tagName,n.className?.toString(),Math.round(n.getBoundingClientRect().width)])""")
                problems.append([address,result,why])
        def go(address):
            tab.evaluate("a=>{location.hash=a}",address)
            ready(address)
        def size(width,height=840):
            tab.set_viewport_size({"width":width,"height":height})
        def click(selector):
            tab.locator(selector).first.click()
        def read(selector):
            return tab.locator(selector).first.inner_text().strip()
        def expect(selector,value):
            result=read(selector)
            if result!=value:
                raise AssertionError((selector,result,value))
        def change(lang,compare=False):
            click('#header '+act('compare' if compare else 'language'))
            tab.locator('#language-find').fill(lang)
            click('#options [data-id="'+lang+'"]')
            tab.locator("dialog").wait_for(state="hidden")

        tab.add_init_script("Object.defineProperty(navigator,'languages',{value:['zh-CN','fr-FR']})")
        tab.goto(URL)
        ready('en/home')
        change('fr')
        ready('fr/home')
        tab.goto('about:blank')
        tab.goto(URL)
        ready('fr/home')
        go('en/home')
        families=tab.evaluate("""async()=>{const all=Array.from(document.fonts)
          await Promise.all(all.map(f=>f.load()))
          return all.filter(f=>f.status==='loaded').length}""")
        assert families==len(json.loads((HERE/'fonts/catalog.json').read_bytes()))
        expect('#love-count','49')
        for tag, name in [('yue','約翰福音'),('yue-Hans','约翰福音'),('nan-Hant','約翰福音'),
                          ('sr-Latn','Jovan'),('uz-Cyrl','Юҳанно'),('az-Cyrl','Јәһја'),
                          ('ka','იოანე'),('ps','یوحنا'),('kaa-Latn','Yuxan'),
                          ('djk','Yohanisi'),('iu','ᔪᐊᓇᓯᐅᑉ'),('syr','ܝܘܚܢܢ')]:
            go(tag + '/home')
            assert name in read('main [data-ref="JHN 13:34"]'), (tag,name)
        go('nus/home')
        assert '↔ English' in read('main .other[lang="en"]')
        go('zh-Hans/home')
        click('#love-toggle')
        expect('#love-count','48')
        click(act('loveTrial'))
        ready('zh-Hans/trial')
        expect('#total-guaranteed','48 / 49')
        assert tab.locator('[data-q="52"].uncertain').count()==1
        change('en')
        ready('en/trial')
        expect('#total-guaranteed','48 / 49')
        assert not tab.is_checked('[data-change=inputs][value=L03]')
        click(act('none'))
        expect('#total-guaranteed','41 / 49')
        click(act('all'))
        expect('#total-guaranteed','49 / 49')
        click('[data-change=inputs][value=G02]')
        expect('#total-guaranteed','42 / 49')
        assert tab.locator('#same-result .status.open').count()==1
        click('#swap')
        click('#trial-result [data-q="52"] '+act('only'))
        expect('#total-additional','13 / 22')
        go('en/title')
        for name,num,success in [('simeon',16,2),('signs',20,1),('unique',22,2),('all',24,2)]:
            click('[data-act=preset][data-id="'+name+'"]')
            expect('#title-count',str(num)+' / 24')
            assert tab.locator('#title-result [data-title] .status.ok').count()==success
        click('[data-change=title][value=A0]')
        assert not tab.locator('#title-result [data-title] .status.ok').count()
        go('en/c/C01')
        assert tab.locator('#case-result .status.ok').count()
        click('[data-change=assumption]')
        assert tab.locator('#case-result .status.open').count()
        change('ar')
        ready('ar/c/C01')
        assert not tab.locator('[data-change=assumption]').first.is_checked()
        assert tab.locator('#case-result .status.open').count()
        change('zh-Hans',compare=True)
        assert tab.locator('main .other[lang="zh-Hans"]').count()>0
        click(act('caseReset'))
        assert tab.locator('#case-result .status.ok').count()
        click('#header '+act('compare'))
        click(act('clearCompare'))
        go('ar/c/R09')
        assert tab.locator('#case-result .status.open').count()
        go('en/c')
        tab.locator('#query').fill('R09')
        assert tab.locator('#results a[href="#en/c/R09"]').count()
        click(act('clearSearch'))
        go('en/page/2-3')
        assert tab.locator('a.book-page-link').count()==33
        link='a.book-page-link[href="#en/page/2-7"]'
        assert 'three chairs' in read(link)
        click(link)
        ready('en/page/2-7')
        assert 'three chairs' in read('h1')
        # In book V a printed question number and a premise number refer
        # to different indexes. Check both paths, including the table cells.
        go('en/page/5-124')
        assert tab.locator('a.book-cross-link').count()==23
        click('a.book-cross-link[href="#en/page/5-130"]')
        ready('en/page/5-130')
        assert tab.locator('td a.book-cross-link').count()==42
        expect('td a.book-cross-link[href="#en/page/5-125"]','01')
        click('a.book-cross-link[href="#en/page/5-124"]')
        ready('en/page/5-124')
        go('zh-Hans/page/5-196')
        assert tab.locator('a.book-cross-link').count()==19
        assert tab.locator('a.book-cross-link').all_text_contents().count("19")==1
        go('ar/page/5-205')
        expect('a.book-cross-link[href="#ar/page/5-258"]','64')
        click('a.book-cross-link[href="#ar/page/5-258"]')
        ready('ar/page/5-258')
        go('zh-Hans/page/1')
        assert tab.locator('.shelf-item').count()==69
        tab.fill('#volume-query','4')
        assert tab.locator('.shelf-item').count()==1
        click('.shelf-item')
        ready('zh-Hans/page/1-4')
        assert '如果世界里有两个我' in read('h1')
        assert '一杯水' in read('.volume-text')
        assert tab.locator('a.original-link[href$="#opening"]').count()==1
        change('en')
        ready('en/page/1-4')
        assert 'Who should drink it?' in read('.volume-text')
        assert not tab.locator('.volume-text .en').count()
        click('[data-ref="MAT 22:39"]')
        assert tab.locator('dialog .verses').count()
        assert tab.locator('dialog a[href="#en/page/1-4"]').count()
        tab.keyboard.press('Escape')
        go('en/bible')
        assert tab.locator('#results .book-ref').count()==tab.evaluate("JSON.parse(document.getElementById('edition').textContent).refs")
        change('es',compare=True)
        tab.fill('#query','Juan 13:34')
        click('#results [data-ref="JHN 13:34"]')
        for target in ('first','p/L03','c/J15'):
            assert tab.locator('dialog a.related[href="#en/'+target+'"]').count()==1,target
        tab.keyboard.press('Escape')
        click('#header '+act('compare'))
        click(act('clearCompare'))
        tab.fill('#query','1CO 15:3-4')
        click('#results a.tag[href="#en/first/2"]')
        ready('en/first/2')
        go('en/bible')
        tab.fill('#query','ACT 8:37')
        click('#results [data-ref="ACT 8:37"]')
        assert '译本脚注' in tab.locator('dialog .note-only').text_content()
        assert not tab.locator('dialog .verses').count()
        click('dialog a[href*="/page/"]')
        tab.locator('main .volume-text').wait_for()
        assert tab.locator('main [data-ref="ACT 8:37"]').count()
        go('en/page/1-4')
        change('zh-Hant')
        ready('zh-Hant/page/1-4')
        tab.select_option('#jump-page','5')
        ready('zh-Hant/page/1-5')
        change('zh-Hans',compare=True)
        assert tab.locator('.volume-text .other').count()
        click('#header '+act('compare'))
        click(act('clearCompare'))
        partial=tab.evaluate("""()=>Object.values(JSON.parse(document.getElementById('catalog').textContent))
                  .filter(m=>m.stats.c>0&&m.stats.c<265).map(m=>[m.id,m.stats.c]).slice(0,1)""")
        if partial:
            code,count=partial[0]
            go(code+'/c')
            click('[data-change="translated"]')
            assert tab.locator('.entry-list a.entry').count()==count
            click(act('clearSearch'))
            assert tab.locator('.entry-list a.entry').count()==265
        for i,setting in enumerate(('cup','reveal','king','exception','testimony'),1):
            go('en/books/'+str(i))
            before=read('#book-activity')
            click('#testimony' if i==5 else '#toggle-'+setting)
            assert before!=read('#book-activity'),i
        go('en/home')
        click('[data-ref="JHN 13:34"]')
        assert tab.locator('#versions a[href*="/engwebp/JHN13.htm#V34"]').count()
        metadata=json.loads((HERE/"source"/"passages.json").read_bytes())
        def passage(key):
            tab.wait_for_function("id=>document.querySelector('#passage-copy .code')?.textContent===id",arg=key)
            rows=json.loads((HERE/'verses'/(key+'.json')).read_bytes())
            value=rows.get("JHN 13:34","")
            view=tab.locator('#passage-copy .scripture-copy')
            if not value:
                assert not view.count()
            else:
                line=tab.locator('#passage-copy .scripture-copy p').text_content()
                assert line=="34 "+value,key
                assert view.get_attribute("dir")==("rtl" if metadata[key]["rtl"] else "ltr"),key
            credit=metadata[key]
            if credit.get('notice'):
                assert tab.locator('#passage-copy .bible-credit summary bdi').text_content()==credit['copyright'],key
                assert tab.locator('#passage-copy .bible-notice pre').text_content()==credit['notice'],key
                assert tab.locator('#passage-copy a[href="'+credit['licenseUrl']+'"]').count()==1,key
                if key in ('benobcv','hin2017','mni','aab','ydd'):
                    click('#passage-copy .bible-credit summary')
            else:
                assert 'Public Domain' in read('#passage-copy .credit'),key
            assert tab.evaluate("()=>document.querySelector('dialog').scrollWidth<=document.querySelector('dialog').clientWidth+1")
        passage('engwebp')
        size(350)
        bible_ids=tab.locator('#passage-version option').evaluate_all("items=>items.map(o=>o.value).filter(Boolean)")
        assert len(bible_ids)==len(json.loads((HERE/"source"/"passages.json").read_bytes()))
        # Reject a mismatched language pack, clear the previous reading and allow a retry.
        pack=tab.locator('#verses-deu1912')
        expected=pack.get_attribute('data-sha256')
        assert expected and len(expected)==64
        pack.evaluate("el=>el.dataset.sha256='0'.repeat(64)")
        tab.select_option('#passage-version','deu1912')
        tab.wait_for_function("()=>document.querySelector('#passage-copy .code')?.textContent==='credo/packs/verses-deu1912.js'")
        assert not tab.locator('#passage-copy .scripture-copy').count()
        pack.evaluate("(el,hash)=>el.dataset.sha256=hash",expected)
        tab.select_option('#passage-version','engwebp')
        passage('engwebp')
        tab.select_option('#passage-version','deu1912')
        passage('deu1912')
        for book in (bible_ids if all_editions else ['spaRV1909','arb-vd','grcbyz','hboWLC','hin2017','benobcv','mni','ydd']):
            tab.select_option('#passage-version',book)
            passage(book)
        tab.select_option('#passage-version','engwebp')
        passage('engwebp')
        size(1180)
        click('dialog '+act('myFile'))
        secret="CREDo_TEST_DO_NOT_EXPORT"
        sample='JHN 13:34 '+secret+' <b id="injected">literal</b>\nJHN 13:35 second'
        tab.locator('#file-input').set_input_files({"name":"sample.vpl","mimeType":"text/plain","buffer":sample.encode()})
        tab.locator('dialog .verses').first.wait_for()
        assert secret in read('dialog .verses')
        assert not tab.locator('#injected').count()
        tab.keyboard.press("Escape")
        go('en/bible')
        tab.locator('#query').fill('JHN 13:34')
        click('#results [data-ref="JHN 13:34"]')
        assert secret in read('dialog .verses')
        click('dialog '+act('bibleSelect'))
        tab.locator('#language-find').fill('eng')
        click('#options [data-id="eng"]')
        assert secret in read('dialog .verses')
        tab.keyboard.press("Escape")
        click('main '+act('bibleSelect'))
        click(act('autoBible'))
        go('en/first')
        # A file stays in its own labelled reading. Its markup remains inert.
        tab.wait_for_function("()=>document.querySelector('#picture-scripture')?.dataset.edition==='file'")
        assert secret in read('.opening-reading blockquote') and not tab.locator('#injected').count()
        go('en/first/eng')
        assert tab.locator('.scenes svg').count()==2
        click('.picture-lesson '+act('bibleSelect'))
        tab.locator('#language-find').fill('spa')
        click('#options [data-id="spa"]')
        ready('en/first/spa')
        def intro(key,ref):
            tab.wait_for_function("key=>document.querySelector('#picture-scripture')?.dataset.edition===key",arg=key)
            assert tab.locator('.opening-reading [data-ref]').get_attribute('data-ref')==ref
            sample=json.loads((HERE/'verses'/(key+'.json')).read_bytes())
            rows=tab.locator('.opening-reading .verses p').evaluate_all("els=>els.map(p=>p.textContent)")
            assert all(t.endswith(sample[k]) for k,t in zip(corpus.expand(ref),rows,strict=True)),key
            assert secret not in read('.opening-reading')
            assert tab.locator('.opening-reading .verses').get_attribute('dir')==('rtl' if metadata[key]['rtl'] else 'ltr')
        intro('spaRV1909','JHN 13:34')
        click('[data-ref="JHN 13:34"]')
        assert tab.locator('dialog a[href^="https://"]').count()
        tab.keyboard.press("Escape")
        for i,action in enumerate(('#toggle-reveal','#toggle-king','#toggle-exception','#testimony'),2):
            click(f'.picture-tabs a[data-picture="{i}"]')
            ready('en/first/spa/'+str(i))
            intro('spaRV1909',['1CO 15:3-4','LUK 1:32-33','JHN 1:3','LUK 24:39'][i-2])
            assert tab.locator(f'.picture-tabs [aria-current=page][data-picture="{i}"]').count()==1
            before=read('#picture-activity')
            click(action)
            assert before!=read('#picture-activity'),i
            assert tab.evaluate('document.activeElement.id')==action[1:]
            click(action)
            assert before==read('#picture-activity')
        change('ar')
        ready('ar/first/spa/5')
        click('.picture-lesson '+act('bibleSelect'))
        tab.locator('#language-find').fill('eng')
        click('#options [data-id="eng"]')
        ready('ar/first/eng/5')
        intro('engwebp','LUK 24:39')
        click('.opening-reading [data-ref]')
        tab.select_option('#passage-version','hin2017')
        ready('ar/first/hin/5')
        intro('hin2017','LUK 24:39')
        tab.keyboard.press('Escape')
        click('#header '+act('display'))
        with tab.expect_download() as saved:
            click(act('save'))
        picture_copy=Path(scratch)/'picture.html'
        saved.value.save_as(picture_copy)
        assert secret.encode() not in picture_copy.read_bytes()
        study=browser.new_page()
        study.on("pageerror",lambda exc:problems.append(str(exc)[:200]))
        study.goto(picture_copy.as_uri())
        study.wait_for_function("()=>document.querySelector('#picture-scripture')?.dataset.edition==='hin2017'")
        assert study.locator('main').get_attribute('data-ready')=='ar/first/hin/5'
        assert study.locator('.opening-reading .bible-notice pre').text_content()==metadata['hin2017']['notice']
        study.close()
        go('en/page/1-56')
        assert tab.locator('.quote-links [data-ref]').evaluate_all('els=>els.map(el=>el.dataset.ref)')==['GEN 5:27','GEN 7:6']
        assert tab.locator('.quote-links').first.inner_text().startswith('Machine translation')
        go('zh-Hans/page/1-4')
        assert tab.locator('.quote-links [data-ref="MAT 22:39"]').count()==1
        assert not tab.locator('.quote-links>span').count()
        go('fr/review')
        tab.fill('#review-query','pL03')
        target='textarea[data-propose="pL03"]'
        before=tab.input_value(target)
        test='CREDo_REVIEW_EXAMPLE'
        tab.fill(target,test)
        expect('#edits-count','1')
        with tab.expect_download() as proposal:
            click(act('saveProposal'))
        sample=Path(scratch)/'example.json'
        proposal.value.save_as(sample)
        submitted=json.loads(sample.read_bytes())
        assert submitted['lang']=='fr' and submitted['schema']=='credo-proposal-1'
        assert len(submitted['changes'])==1 and submitted['changes'][0]['text']==test
        assert submitted['changes'][0]['prior']==before and submitted['changes'][0]['key']=='pL03'
        assert secret.encode() not in sample.read_bytes()
        click(act('reviewReset'))
        expect('#edits-count','0')
        assert tab.input_value(target)==before
        tab.locator('#open-proposal').set_input_files(sample)
        tab.wait_for_function("()=>document.querySelector('#edits-count').textContent==='1'")
        assert tab.input_value(target)==test
        go('fr/page/1-4')
        click('a[href="#fr/review/1-4"]')
        ready('fr/review/1-4')
        assert tab.input_value('#review-query')=='@1-4'
        assert '如果世界里有两个我' in tab.locator('#review-rows').text_content()
        draft=tab.locator('textarea[data-propose^="v."]').first
        before=draft.input_value()
        book_key=draft.get_attribute('data-propose')
        draft.fill(test+'BOOK')
        expect('#edits-count','2')
        with tab.expect_download() as pair:
            click(act('saveProposal'))
        mixed=Path(scratch)/'mixed.json'
        pair.value.save_as(mixed)
        changes=json.loads(mixed.read_bytes())['changes']
        assert len(changes)==2 and changes[-1]['key']==book_key
        assert changes[-1]['prior']==before and changes[-1]['text']==test+'BOOK'
        click(act('reviewReset'))
        expect('#edits-count','1')
        tab.locator('#open-proposal').set_input_files(mixed)
        tab.wait_for_function("()=>document.querySelector('#edits-count').textContent==='2'")
        assert draft.input_value()==test+'BOOK'
        click('.check-text details summary')
        tab.fill('#new-language','qaa')
        click(act('beginProposal'))
        expect('#edits-count','0')
        tab.fill('#review-query','pL03')
        assert not tab.input_value(target)
        tab.fill(target,test+'2')
        expect('#edits-count','1')
        # A new right-to-left guide with French prompts and Hindi Scripture.
        # Keep imported verses and unrelated proposals out of the group copy.
        go('fr/review/lesson1')
        assert tab.locator('#draft-button').is_disabled()
        assert tab.locator('#review-filter').input_value()=='lesson1'
        assert tab.locator('.local-original[lang="fr"]').count()
        tab.fill('#draft-name','كتب <test>')
        tab.select_option('#draft-dir','rtl')
        tab.select_option('#draft-version','hin2017')
        special='تجربة </script><b id="injected"> & "'
        tab.fill('textarea[data-propose="loveTitle"]',special)
        tab.fill('textarea[data-propose="loveCall"]','عبارة')
        expect('#draft-count','2 / 92')
        for number in [2,3,4,5,1]:
            click(f'.draft-lessons button[data-id="lesson{number}"]')
            assert tab.locator('#review-filter').input_value()=='lesson'+str(number)
        with tab.expect_download() as group:
            click('#draft-button')
        proof=Path(scratch)/'proof.html'
        assert group.value.suggested_filename=='Credo-qaa-hin2017-draft.html'
        group.value.save_as(proof)
        proof_bytes=proof.read_bytes()
        assert test.encode() not in proof_bytes and secret.encode() not in proof_bytes
        assert proof_bytes.count(b'</script>')==2
        sample_group=browser.new_page()
        sample_group.set_viewport_size({"width":320,"height":790})
        sample_group.on("request",lambda r: network.append(r.url[:200]) if r.url!=proof.as_uri() and not r.url.startswith("data:") else None)
        sample_group.on("pageerror",lambda exc:problems.append(str(exc)[:200]))
        sample_group.goto(proof.as_uri())
        sample_group.wait_for_function("()=>document.querySelector('main').dataset.ready==='qaa+fr/first/hin2017'")
        assert sample_group.locator('html').get_attribute('dir')=='rtl'
        assert sample_group.locator('h1').text_content()==special and not sample_group.locator('#injected').count()
        assert sample_group.locator('.group-proof').count()==1 and sample_group.locator('.study-card .other[lang=fr]').count()
        assert sample_group.locator('.study-card .english').count()
        assert sample_group.locator('.bible-notice pre').text_content()==metadata['hin2017']['notice']
        exported=sample_group.evaluate("()=>JSON.parse(document.getElementById('booklet').textContent)")
        assert set(exported["guides"])=={'fr','qaa','en'} and set(exported['versions'])=={'hin2017'}
        assert exported["guides"]["qaa"]["native"]=='كتب <test>'
        assert set(exported["guides"]["qaa"]["text"])=={'loveTitle','loveCall'}
        expected=json.loads((ROOT/'together.html').read_bytes().split(b'id="booklet" type="application/json">',1)[1].split(b'</script>',1)[0])
        assert exported['versions']['hin2017']==expected['versions']['hin2017']
        assert exported['fonts']==expected['fonts'] and exported['credit']==expected['credit']
        for n in [2,3,4,5]:
            sample_group.locator(f'.picture-tabs a[data-picture="{n}"]').click()
            sample_group.wait_for_function("n=>document.querySelector('main').dataset.ready==='qaa+fr/first/hin2017/'+n",arg=n)
            assert sample_group.evaluate("document.documentElement.scrollWidth<=innerWidth+1")
        sample_group.close()
        go('fr/p/L03')
        change('ar',compare=True)
        go('fr/home')
        click('[data-ref="JHN 13:34"]')
        tab.select_option('#passage-version','hin2017')
        passage('hin2017')
        tab.keyboard.press('Escape')
        click('#header '+act('display'))
        with tab.expect_download() as downloaded:
            click(act('save'))
        copy = Path(scratch)/"read.html"
        downloaded.value.save_as(copy)
        assert secret.encode() not in copy.read_bytes()
        assert test.encode() not in copy.read_bytes()
        assert not any(s.encode() in copy.read_bytes() for s in ('كتب <test>',special))
        assert b'pack-ar"' in copy.read_bytes()
        assert b'pack-fr"' in copy.read_bytes()
        assert b'pack-de"' not in copy.read_bytes()
        assert b'data-sha256="' not in copy.read_bytes()
        assert b'id="pages-ar">H4sI' in copy.read_bytes()
        assert b'id="pages-fr">H4sI' in copy.read_bytes()
        assert b'id="verses-arb-vd">H4sI' in copy.read_bytes()
        assert b'id="verses-hin2017">H4sI' in copy.read_bytes()
        assert b'id="verses-deu1912"' not in copy.read_bytes()
        little=browser.new_page()
        little.on("request",lambda r: network.append(r.url[:200]) if r.url!=copy.as_uri() and not r.url.startswith("data:") else None)
        little.on("pageerror",lambda exc:problems.append(str(exc)[:200]))
        little.goto(copy.as_uri())
        little.wait_for_function("()=>document.querySelector('main').dataset.ready==='fr/home'")
        little.locator('[data-ref="JHN 13:34"]').first.click()
        little.wait_for_function("()=>document.querySelector('#passage-copy .code')?.textContent==='hin2017'")
        assert little.locator('#passage-copy .bible-notice pre').text_content()==metadata['hin2017']['notice']
        little.keyboard.press('Escape')
        assert little.locator('#love-count').inner_text()=='49'
        little.evaluate("location.hash='ar/q/52'")
        little.wait_for_function("()=>document.querySelector('main').dataset.ready==='ar/q/52'")
        assert not little.locator('a.original-link').count()
        little.evaluate("location.hash='fr/page/4-2'")
        little.wait_for_function("()=>document.querySelector('main').dataset.ready==='fr/page/4-2'")
        assert little.locator(".volume-text").count()==1 and not little.locator('a.original-link').count()
        assert not little.locator('#pages-zh-Hant').count()
        little.close()
        click('#header '+act('compare'))
        click(act('clearCompare'))
        # A reload must release locally imported verse data.
        tab.goto(URL+'#en/home')
        tab.reload()
        ready('en/home')
        click('[data-ref="JHN 13:34"]')
        assert secret not in tab.locator('dialog').text_content()
        tab.keyboard.press("Escape")
        go('fr/review')
        expect('#edits-count','0')
        size(320,800)
        # Find a real translated page in every book pack. Some languages have
        # only part of the five books, so a fixed page might exercise English.
        book_index={}
        for v,book in enumerate(library.collect()[0],1):
            for n,page in enumerate(book,1):
                for k in library.units(page):
                    book_index.setdefault(k,f'/page/{v}-{n}')
        sampled=0
        for lang in selected:
            go(lang+'/home')
            go(lang+'/c/R09')
            go(lang+'/trial')
            if info[lang]["method"] in ("machine","assisted"):
                assert tab.locator('.quality').count(),lang
            path=library.FOLDER/(lang+".json")
            if path.exists():
                key,expected=next(iter(json.loads(path.read_bytes()).items()))
                go(lang+book_index[key])
                actual=tab.locator(f'.chapter-text[lang="{lang}"]').all_text_contents()
                assert expected in actual, (lang,key,book_index[key],expected[:50])
                sampled+=1
        for width,lang in [(320,'zh-Hans'),(360,'ar'),(375,'ta'),(390,'he'),(768,'es'),(1440,'en')]:
            if lang not in info: continue
            size(width)
            for view in ('home','first','first/eng','first/2','first/3','first/4','first/5','c','q','p','q/52','p/H03','trial','title','study','books','books/1','books/2','books/3','books/4','books/5','page','page/1','page/3-2','page/4-6','page/5-2','bible','sources','review'):
                go(lang+'/'+view)
        illustrated=0
        if all_editions:
            size(320)
            table=tab.evaluate("()=>JSON.parse(document.getElementById('bibles').textContent).offline")
            choices={}
            for key,edition in table.items():
                lessons=[n for n,ref in enumerate(edition["picture"],1) if ref]
                choices.setdefault(edition["language"],[]).extend(lessons)
            for code,nums in choices.items():
                if not nums: continue
                n=min(nums)
                address='en/first/'+code+('/'+str(n) if n>1 else '')
                go(address)
                tab.wait_for_function("()=>document.querySelector('#picture-scripture')?.dataset.edition")
                key=tab.locator('#picture-scripture').get_attribute('data-edition')
                assert table[key]['language']==code,(address,key)
                intro(key,table[key]["picture"][n-1])
                assert tab.evaluate("()=>document.documentElement.scrollWidth<=innerWidth+1"),(address,key)
                illustrated+=1
            routes=tab.evaluate("""()=>{const d=JSON.parse(document.getElementById('edition').textContent)
               return ['c','p','q'].flatMap(k=>(k==='c'?d.cases:d[k]).map(x=>k+'/'+x.id))}""")
            for address in routes: go('en/'+address)
            size(325)
            for i,n in enumerate([69,72,92,76,283],1):
                for j in range(1,n+1):
                    go(f'en/page/{i}-{j}')
        size(360)
        go('zh-Hant/q/52')
        tab.emulate_media(media="print")
        assert not tab.locator('#header .tools').is_visible() and not tab.locator('#nav').is_visible()
        assert tab.locator('h1').first.is_visible()
        tab.close()
    if problems or network:
        raise AssertionError(json.dumps([len(problems),problems[:12],network[:5]],ensure_ascii=False)[:4200])
    return {"offline":True,"editionsTested":len(selected),"checkedViews":pages,"allDetails":all_editions,
            "widths":[320,360,375,390,768,1440],"externalRequests":len(network),"pageErrors":len(problems),
            "smallerCopy":True,"localFileIsolation":True,"languageSwitch":True,"bilingual":True,
            "versePackMismatchRejected":True,"versePackRetry":True,
            "localGroupProof":True,"groupProofCredits":True,"groupProofFallback":True,
            "fontFilesLoaded":families,"proposalRoundtrip":True,"scriptureSelection":True,
            "bookPagesTested":592 if all_editions else None,"translatedBooksSampled":sampled,"catalogFilter":bool(partial),
            "bookCrossReferences":True,"inlineQuoteReferences":True,"illustratedLessons":5,
            "translatorNotesSeparated":True,"bookProposal":True,
            "illustratedBibleLanguages":illustrated if all_editions else None,"sharedLesson":True,
            "offlineBiblePicker":len(bible_ids) if all_editions else 8}


def booklet(file):
    """Walk every bilingual selection in the actual small HTML, offline."""
    errors=[]
    http=[]
    with chromium() as browser,tempfile.TemporaryDirectory(prefix='credo-booklet-') as scratch:
        tab=browser.new_page()
        tab.set_viewport_size({'width':320,'height':850})
        tab.on("pageerror",lambda e:errors.append(str(e)[:300]))
        tab.on("request",lambda r:http.append(r.url[:180]) if r.url.startswith(('http:','https:')) else None)
        tab.set_default_timeout(12000)
        tab.goto(file.as_uri())
        tab.wait_for_function("()=>document.querySelector('main').dataset.ready")
        tab.evaluate("()=>document.fonts.ready")
        report=tab.evaluate("""()=>{
          const d=JSON.parse(document.getElementById('booklet').textContent)
          function check(l,v,n=1) {
            const key=l+'/first/'+v+(n>1?'/'+n:'')
            history.replaceState(null,'','#'+key)
            dispatchEvent(new HashChangeEvent('hashchange'))
            const el=document.documentElement,m=document.querySelector('main')
            if (m.dataset.ready!==key || el.lang!==l || el.dir!==(d.guides[l].rtl?'rtl':'ltr') ||
                !m.querySelector('h1')?.textContent.trim() || m.querySelectorAll('[data-picture]').length!==5 ||
                el.scrollWidth>innerWidth+1) throw Error('layout '+key+' '+el.scrollWidth)
            const expected=d.versions[v],section=expected.readings[n-1]
            const shown=m.querySelector('.opening-reading')
            if (!section) {
              if (shown || !m.querySelector('.unavailable')) throw Error('missing '+key)
              return 0
            }
            const [ref,name,lines]=section
            if (!shown || ref!==shown.dataset.ref || v!==shown.dataset.version ||
                shown.querySelector('blockquote').dir!==(expected.rtl?'rtl':'ltr')) throw Error('reference '+key)
            const code=ref.slice(0,3)
            const heading=name===code?(d.guides[l].bookNames[code]||code):name
            if (!shown.querySelector('.verse-title').textContent.includes(heading)) throw Error('book name '+key)
            const study=d.guides[l].bookNames[code]
            if (study && !shown.querySelector('.verse-title').textContent.includes(study)) throw Error('guide name '+key)
            const shownLines=[...shown.querySelectorAll('blockquote p')]
            if (shownLines.length!==lines.length||lines.some((s,i)=>!shownLines[i].textContent.endsWith(s))) throw Error('wording '+key)
            if (expected.notice && shown.querySelector('figcaption pre')?.textContent!==expected.notice) throw Error('notice '+key)
            return 1
          }
          const guides=Object.keys(d.guides),versions=Object.keys(d.versions)
          let readings=0,versionsChecked=0
          for(const l of guides) for(let n=1;n<=5;n++) check(l,d.guides[l].pick||'engwebp',n)
          for (const [i,v] of versions.entries()) {
            const language=i%2?'en':'ar'
            let count=0
            for (const [j,r] of d.versions[v].readings.entries()) {
              if (r) count+=check(language,v,j+1)
            }
            if (!count) throw Error('unavailable '+v)
            readings+=count
            versionsChecked++
          }
          check('en','engwebp')
          return {guides:guides.length,versions:versionsChecked,guideViews:guides.length*5,scriptureViews:readings,noncommercial:d.noncommercial}
        }""")
        def ready(location):
            tab.wait_for_function("s=>document.querySelector('main').dataset.ready===s",arg=location)
        def switch(kind,term,code):
            tab.locator(act(kind)).first.click()
            tab.locator('#find').fill('XXXXX qwerty')
            assert not tab.locator('#choices [data-id]').count()
            tab.locator('#find').fill(term)
            tab.locator('#choices [data-id="'+code+'"]').click()
            tab.locator('dialog').wait_for(state='hidden')
        switch('chooseBible','hin2017','hin2017')
        ready('en/first/hin2017')
        switch('chooseGuide','nus','nus')
        ready('nus/first/hin2017')
        assert '↔ English' in tab.locator('.study-card .other[lang="en"]').first.inner_text()
        switch('chooseOther','Français','fr')
        ready('nus+fr/first/hin2017')
        assert not tab.locator('.study-card .other[lang="en"]').count()
        assert tab.locator('.study-card .other[lang="fr"]').count()
        tab.locator(act('clearOther')).click()
        ready('nus/first/hin2017')
        switch('chooseGuide','العربية','ar')
        ready('ar/first/hin2017')
        switch('chooseOther','Français','fr')
        ready('ar+fr/first/hin2017')
        assert tab.locator('.study-card .other[lang="fr"][dir="ltr"]').count()
        assert tab.locator('.opening-reading').count()==1
        assert tab.evaluate("document.documentElement.scrollWidth<=innerWidth+1")
        tab.locator('[data-picture="3"]').click()
        ready('ar+fr/first/hin2017/3')
        tab.locator('.picture-footer a').last.click()
        ready('ar+fr/first/hin2017/4')
        switch('chooseGuide','Français','fr')
        ready('fr+ar/first/hin2017/4')
        assert tab.locator('.study-card .other[lang="ar"][dir="rtl"]').count()
        tab.locator(act('clearOther')).click()
        ready('fr/first/hin2017/4')
        assert not tab.locator('.study-card .other').count()
        switch('chooseGuide','العربية','ar')
        ready('ar/first/hin2017/4')
        for i,button in enumerate(('#toggle-reveal','#toggle-king','#toggle-exception','#testimony'),2):
            tab.locator(f'[data-picture="{i}"]').click()
            ready(f'ar/first/hin2017/{i}')
            old=tab.locator('#picture-activity').inner_text()
            tab.locator(button).click()
            assert old!=tab.locator('#picture-activity').inner_text()
            assert tab.evaluate("document.activeElement.id")==button[1:]
            tab.locator(button).click()
            assert old==tab.locator('#picture-activity').inner_text()
        switch('chooseBible','kjn','kjn')
        ready('ar/first/kjn/5')
        tab.locator('[data-picture="2"]').click()
        ready('ar/first/kjn/2')
        assert tab.locator('.unavailable').count()==1
        switch('chooseBible','hin2017','hin2017')
        ready('ar/first/hin2017/2')
        if report['noncommercial']:
            nc=tab.evaluate("()=>Object.entries(JSON.parse(document.querySelector('#booklet').textContent).versions).find(([,v])=>v.licenseCode?.includes('-NC')&&v.readings[1])[0]")
            switch('chooseBible',nc,nc)
            ready(f'ar/first/{nc}/2')
            assert tab.locator('.brief-license').count()==1
        else:
            nc='hin2017'
        with tab.expect_download() as download:
            tab.locator('#header '+act('download')).click()
        target=Path(scratch)/'copy.html'
        download.value.save_as(target)
        check=browser.new_page()
        check.on("pageerror",lambda e:errors.append(str(e)[:300]))
        check.goto(target.as_uri())
        check.wait_for_function("s=>document.querySelector('main').dataset.ready===s",arg=f'ar/first/{nc}/2')
        ids=check.evaluate("()=>{const d=JSON.parse(document.querySelector('#booklet').textContent);return [Object.keys(d.guides),Object.keys(d.versions),d.noncommercial]}")
        assert ids==[['en','ar'],[nc],report['noncommercial']],ids
        assert check.locator('.bible-notice pre').text_content()==tab.locator('.bible-notice pre').text_content()
        check.emulate_media(media='print')
        assert check.locator('.opening-reading').is_visible() and not check.locator('.brief-choices').is_visible()
        check.close()
        switch('chooseOther','Français','fr')
        ready(f'ar+fr/first/{nc}/2')
        with tab.expect_download() as bilingual:
            tab.locator('#header '+act('download')).click()
        second=Path(scratch)/'bilingual.html'
        bilingual.value.save_as(second)
        pair=browser.new_page()
        pair.set_viewport_size(dict(width=320,height=850))
        pair.on("pageerror",lambda e:errors.append(str(e)[:300]))
        pair.on("request",lambda r:http.append(r.url[:180]) if r.url.startswith(('http:','https:')) else None)
        pair.goto(second.as_uri())
        pair.wait_for_function("s=>document.querySelector('main').dataset.ready===s",arg=f'ar+fr/first/{nc}/2')
        assert pair.evaluate("()=>Object.keys(JSON.parse(document.getElementById('booklet').textContent).guides)")==['en','ar','fr']
        assert pair.locator('.study-card .other[lang="fr"]').count()
        assert pair.locator('.bible-notice pre').text_content()==tab.locator('.bible-notice pre').text_content()
        pair.emulate_media(media='print')
        assert pair.locator('.study-card .other[lang="fr"]').first.is_visible()
        assert not pair.locator('.brief-compare').is_visible()
        pair.close()
        report['bilingualCopy']=True
        tab.close()
        # Without a language link, a fresh copy opens in English in any browser.
        # Explicit links still pair a guide with the right local Bible.
        samples=[
            (["zh-CN","en-US"],"zh-Hans/first/source"),
            (["zh-Hant-TW","en-US"],"zh-Hant/first/cmn-cu89t"),
            (["sr-Latn-RS","en-US"],"sr-Latn/first/srp1865"),
            (["ar-EG","en-GB"],"ar/first/arb-vd"),
            (["qqq-ZZ","fr-CA","en-US"],"fr/first/fraLSG"),
            (["pa-PK","en-GB"],"pnb/first/"),
            (["pa-Guru-PK","en-GB"],"pa/first/"),
            (["hyw-AM","en-GB"],"hyw/first/"),
            (["uzn-Cyrl-UZ","en-GB"],"uz-Cyrl/first/"),
            (["zh-min-nan","en-GB"],"nan-Hant/first/"),
        ]
        if report["noncommercial"]:
            samples.append((["jay","en-AU"],"en/first/jay/5"))
        for langs,want in samples:
            probe=browser.new_page()
            probe.on("request",lambda r:http.append(r.url[:180]) if r.url.startswith(("http:","https:")) else None)
            probe.on("pageerror",lambda e:errors.append(str(e)[:300]))
            probe.add_init_script("Object.defineProperty(navigator,'languages',{value:"+json.dumps(langs)+"})")
            probe.goto(file.as_uri())
            probe.wait_for_function("()=>document.querySelector('main').dataset.ready")
            assert probe.locator('main').get_attribute('data-ready')=='en/first/engwebp',langs
            assert probe.locator('html').get_attribute('lang')=='en'
            target=want if want.endswith('/5') else want.split('/')[0]+'/first'
            probe.evaluate("route=>{location.hash=route}",target)
            probe.wait_for_function("prefix=>document.querySelector('main').dataset.ready.startsWith(prefix)",arg=want)
            got=probe.locator('main').get_attribute('data-ready')
            assert (got.startswith(want) if want.endswith('/') else got==want),(langs,got,want)
            meta=probe.evaluate("""()=>{const root=document.documentElement
              const g=JSON.parse(document.getElementById('booklet').textContent).guides[root.lang]
              return [root.dir=== (g.rtl?'rtl':'ltr'),root.dataset.script===g.script]}""")
            assert all(meta),(langs,got,meta)
            probe.close()
        report["languagePreferences"]=len(samples)
        report["englishFirstStarts"]=len(samples)
    assert not http and not errors, (http[:6],errors[:6])
    return dict(report,download=True,printStyle=True,networkRequests=0,errors=0)
if __name__=="__main__":
    opts=argparse.ArgumentParser(description=__doc__)
    opts.add_argument("--all",action="store_true")
    opts.add_argument("--booklet",type=Path)
    args=opts.parse_args()
    result=booklet(args.booklet.resolve()) if args.booklet else exercise(args.all)
    print(json.dumps(result,ensure_ascii=False,indent=2))
