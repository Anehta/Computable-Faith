"""Make a reflowable, script-free Credo EPUB 3 in one or all reader languages.

    python credo/epub.py en es ar
    python credo/epub.py --all
    python credo/epub.py --check --all
    python credo/epub.py --all --archive

No network, HTML renderer, converter, font installation or Python package is required.
"""
from __future__ import annotations
import argparse
from collections import Counter, defaultdict
from functools import lru_cache
import hashlib
from html import escape
from io import BytesIO
import itertools
import json
from pathlib import Path
import posixpath
import re
import sys
import uuid
from xml.etree import ElementTree as ET
from zipfile import ZIP_STORED, ZIP_DEFLATED, ZipFile, ZipInfo
import build
import library
from reading import INDEX_LABELS, LESSONS, index_label, reference_index
from corpus import ROOT,HERE,require,read,expand

OUT=ROOT/"output"/"epub"
HTML="http://www.w3.org/1999/xhtml"
OPS="http://www.idpf.org/2007/ops"
OPF="http://www.idpf.org/2007/opf"
STAMP=(2027,1,1,0,0,0)
MODIFIED="2027-01-01T00:00:00Z"
LANGUAGE_FONTS=dict(p.split("=") for p in """Adlm=Adlam Arab=Arabic Armn=Armenian Beng=Bengali
Cans=CanadianAboriginal Cher=Cherokee Copt=Coptic Deva=Devanagari Ethi=Ethiopic Geor=Georgian Gujr=Gujarati
Guru=Gurmukhi Hebr=Hebrew Knda=Kannada Kali=KayahLi Khmr=Khmer Laoo=Lao Limb=Limbu Lisu=Lisu
Mlym=Malayalam Mtei=MeeteiMayek Mong=Mongolian Mymr=Myanmar Nkoo=NKo Olck=OlChiki Orya=Oriya
Sinh=Sinhala Syrc=Syriac Taml=Tamil Telu=Telugu Thaa=Thaana Thai=Thai Tibt=Tibetan Tfng=Tifinagh
Vaii=Vai Yiii=Yi Hant=East-tc Hans=East-sc Hani=East-sc Kore=East-kr Hang=East-kr Jpan=East-jp""".split())
NAMES="bookOne bookTwo bookThree bookFour bookFive".split()
PAGES_PER_FILE=12
MIME={"svg":"image/svg+xml","woff2":"font/woff2","xhtml":"application/xhtml+xml","css":"text/css"}
DOC='<?xml version="1.0" encoding="utf-8"?>\n'
CONTAINER=DOC+'<container version="1.0" xmlns="urn:oasis:names:tc:opendocument:xmlns:container"><rootfiles><rootfile full-path="OEBPS/package.opf" media-type="application/oebps-package+xml"/></rootfiles></container>'
esc=lambda s:escape(str(s),quote=True)


def number(s):
    return f'<bdi dir="ltr">{esc(s)}</bdi>'


def link(href,title,cls=""):
    attr=f' class="{cls}"' if cls else ''
    return f'<a href="{esc(href)}"{attr}>{title}</a>'


def page_url(volume, page):
    start=1+(page-1)//PAGES_PER_FILE*PAGES_PER_FILE
    return f'v{volume}-{start}.xhtml#page-{volume}-{page}'


def ref_id(addr):
    return 'ref-'+addr.replace(' ','-').replace(':','-')


def formula(expr):
    if isinstance(expr,int):return chr(65+expr)
    if expr[0]=='!':return '¬'+formula(expr[1])
    op={'&':'∧','+':'∨','>':'→'}[expr[0]]
    return f"({formula(expr[1])} {op} {formula(expr[2])})"


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def zip_entry(z,name,value):
    spec=ZipInfo(name,STAMP)
    spec.compress_type=ZIP_STORED if name=='mimetype' or name.endswith(('.woff2','.epub')) else ZIP_DEFLATED
    spec.create_system=3
    spec.external_attr=0o100644<<16
    z.writestr(spec,value)


@lru_cache(maxsize=60)
def asset(path):
    return path.read_bytes()


@lru_cache(maxsize=1)
def cover():
    # Reuse the reader's own vector drawing. SVG in an EPUB uses xlink:href.
    mural=asset(build.WEB/'window.svg').decode().split('>',1)[1].rsplit('</svg>',1)[0]
    mural=mural.replace(' href=', ' xlink:href=')
    return DOC+f"""<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 900 1240" width="900" height="1240">
<title>Credo</title>
<rect width="900" height="1240" fill="#f8f6ef"/>
<rect x="22" y="22" width="856" height="1196" fill="none" stroke="#a57b42" stroke-width="2"/>
<rect x="33" y="33" width="834" height="1174" fill="none" stroke="#b9a276"/>
<g transform="translate(105 95) scale(1.5)" fill="none">{mural}</g>
<text x="450" y="1010" text-anchor="middle" font-family="Georgia,serif" font-size="180" fill="#123e39">Credo</text>
<path d="M290 1110 H420 M480 1110 H610 M441 1110 L450 1101 L459 1110 L450 1119 Z" stroke="#9d7135" fill="#9d7135" stroke-width="2"/>
</svg>"""


class Edition:
    def __init__(self,content,code):
        self.d,self.b,self.meta,local,self.sections=content
        self.info=self.meta[code]
        self.code=code
        self.rtl=self.info['rtl']
        self.dir="rtl" if self.rtl else "ltr"
        self.en=local['en']
        self.local=local[code]
        self.used=set()
        self.book_keys=set()
        self.title="Credo · "+self.raw("guideTitle")
        self.files={}
        self.spine=[]
        self.toc=[]
        self.pagelist=[]
        self.shelf,packs=self.d['_volumes']
        self.index={key:i for i,key in enumerate(self.shelf["ids"])}
        self.english=packs['en']
        self.version=packs.get(code)
        self.script=self.info["script"]
        self.has_book=bool(self.info["volumes"]["entries"])
        self.ref_locations={}
        self.verses={}
        self.notes={}
        self.book_names=self.info.get("bookLabels") or self.b["titles"].get(self.info.get("titles"),[])
        self.published=''
        self.use_bible()
        self.prem={p["id"]:p for p in self.d["p"]}
        self.codes={v:i for i,v in enumerate(self.b["order"])}
        self.ref_groups=reference_index(self.d,self.codes,self.has_book)
        self.refs=[ref for group in self.ref_groups.values() for ref in group]
        if self.verses:
            for r in self.refs:
                keys=expand(r)
                if any(k in self.verses or k in self.notes for k in keys):
                    chapter=r.split(":")[0]
                    self.ref_locations[r]=('bible-'+r[:3]+'.xhtml#s'+chapter[4:])
        self.fonts=['Alphabet','Math']
        script_font=LANGUAGE_FONTS.get(self.script)
        if self.code in ('zh-Hant','yue'):script_font='East-tc'
        if script_font:self.fonts.append(script_font)
        if self.published in self.b["offline"]:
            verse_font=LANGUAGE_FONTS.get(self.b["offline"][self.published]["writing"])
            if verse_font and verse_font not in self.fonts:self.fonts.append(verse_font)
        if not (script_font or '').startswith('East-'):self.fonts.append('FileNames')
        self.fonts=[f for f in self.fonts if (build.FONTS/(f+'.woff2')).is_file()]

    def use_bible(self):
        if self.code=='zh-Hans':
            self.verses={k:v[1] for k,v in self.b['original'].items()}
            self.notes=self.b['footnotes']
            self.published='CUV'
            return
        opts={k:x for k,x in self.b['offline'].items()
              if x['language']==(self.info.get("web") or self.info["iso"])}
        if opts:
            same=[k for k,x in opts.items() if x["writing"]==self.script]
            self.published=max(same or list(opts),key=lambda k:opts[k]['verses'])
            self.verses=self.d["_passages"][self.published]

    def raw(self,key):
        self.used.add(key)
        return self.local.get(key) or '[EN] '+self.en[key]

    def text(self,k):
        self.used.add(k)
        if k in self.local:return esc(self.local[k])
        return self.backup(self.en[k])

    def backup(self,s,render=esc):
        return '<span dir="ltr" xml:lang="en" lang="en"><span class="marker">EN</span> '+render(s)+'</span>'

    def part(self,*keys,style=""):
        text=" ".join(self.text(k) for k in keys if k in self.en)
        if not text:return ''
        opt=f' class="{style}"' if style else ''
        body=f'<p{opt}>{text}</p>'
        if self.info.get('parallelGuide') and all(k in self.local for k in keys):
            compare=" ".join(esc(self.en[k]) for k in keys)
            if compare!=text:
                body+='<p class="small" dir="ltr" lang="en" xml:lang="en">↔ English · '+compare+'</p>'
        return body

    def add(self,name,title,body,toc=None):
        filename=name+".xhtml"
        require(filename not in self.files,filename)
        root=f'<html xmlns="{HTML}" xmlns:epub="{OPS}" xml:lang="{self.code}" lang="{self.code}" dir="{self.dir}">'
        head=f'<head><title>{esc(title)}</title><link rel="stylesheet" type="text/css" href="style.css"/></head>'
        self.files[filename]=DOC+'<!DOCTYPE html>\n'+root+head+'<body>'+body+'</body></html>'
        self.spine.append(filename)
        if toc is not None:self.toc.append((filename,title,toc))

    def refname(self,addr):
        i=self.codes[addr[:3]]
        title=self.book_names[i] if self.book_names and self.book_names[i] else addr[:3]
        return f'<bdi>{esc(title)} {number(addr[4:])}</bdi>'

    def sources(self,addresses):
        r=[]
        for addr in dict.fromkeys(addresses):
            label=self.refname(addr)
            dest=self.ref_locations.get(addr,'lookup.xhtml#'+ref_id(addr))
            r.append(link(dest,label) if addr in self.ref_groups[addr[:3]] else label)
        return '<p class="refs">'+' · '.join(r)+'</p>' if r else ''

    def booklet(self):
        t=self.text
        p=self.part
        body='<section class="titlepage" epub:type="titlepage">'
        body+='<img src="cover.svg" alt="Credo"/><h1>'+t('guideTitle')+'</h1>'
        body+='<p>'+esc(self.info['native'])+'</p></section>'
        body+=p('intro','testAsk','studyHow')
        body+=p("scope","limit","faith",style="note")
        body+=p('sourceBible','bibleHint',style='small')
        if self.code not in ('zh-Hans','zh-Hant'):
            body+=p('draft','compareAdvice',style="note")
            if len(self.local)<len(self.en) or self.has_book and self.info["volumes"]["entries"]<len(self.index):
                body+=p('readEn',style="small")
        body+='<p class="small">'+t('translation')+" · "+number(self.code)+' · '+number('CREDO-LOCAL-COUNT')+'</p>'
        if self.has_book:
            v=self.info["volumes"]
            body+='<p class="small">'+t('volumes')+' · '+t('fieldCount')+' · '+number(f"{v['entries']} / {v['total']}")+'</p>'
        body+='<p>'+link('intro.xhtml',t('readTogether')+' · '+number('5'))+' · '+link('lookup.xhtml',t('scripture')+' · '+number('66'))+' · '+link('nav.xhtml',t('chapters'))+'</p>'
        self.add('welcome',self.title,body,[])
        body='<h1>'+t('loveTitle')+'</h1>'+self.sources(['JHN 13:34'])
        body+=p('loveCall','loveAsk',style='hero')+p('loveStory','loveChoice')+p('lovePoint',style='note')
        body+=p('loveRule')+'<blockquote>'+link('premises.xhtml#pL03',number('L03'))+' '+t('pL03')+'</blockquote>'
        body+=p('loveReverse','loveEach','loveLimit')+p('conditional')
        body+='<blockquote>'+link('claims.xhtml#q52',number('52'))+' '+t('a52')+'</blockquote>'
        body+='<p>'+number('144 → 49 · − L03 → 48')+'</p>'+p('notFalse','loveQuestion')
        body+='<h2>'+t('what')+'</h2>'+p('premiseDef','modelDef')+p('claimDef','noDef')
        body+='<h2>'+t('example')+'</h2>'+p('tomb1','tomb2','tomb3')+p('tomb4','tomb5')+p('tomb6')
        body+='<p>'+link('case-R.xhtml#cR09',number('R09')+' · '+t('cR09'))+'</p>'
        body+='<h2>'+t('group')+'</h2>'+p('groupIntro')+'<ol>'+''.join(f'<li>{t("group"+str(n))}</li>' for n in range(1,5))+'</ol>'
        self.add('start',self.raw('loveTitle'),body,[])
        body='<h1>'+t('counts')+'</h1><p>'+number('A0')+' · '+t('nonempty')+'</p>'
        for count,key in [('A0 → 0 / 49','alone'),('122 → 41 / 49','oldCount'),('144 → 49 / 49','allintro')]:
            body+='<h2>'+number(count)+'</h2>'+p(key)
        body+=p('minimum','numbering',style='note')+'<h2>'+number('46 → 49')+'</h2>'+p('shorter','recover')
        body+='<h2>'+t('whyTitle')+'</h2>'+p('separate','identityDetail')
        def related(ids):
            return '<p class="refs">'+' · '.join(link('premises.xhtml#p'+k,number(k)) for k in ids)+'</p>'
        for route,title,target,steps,ids in build.IDENTIFICATION:
            count=len(self.d['routes'][route])
            body+='<h3>'+t(title)+' · '+t('premises')+' ('+number(count)+')</h3>'
            body+=p(*steps)+p(target,style='note')+related(ids)
            if route=='simeon':body+=self.sources(['LUK 2:26'])
            if route=='signs':body+=self.sources(['JHN 1:32-34'])
        body+='<h2>'+t('returnTitle')+'</h2>'+p('return1','return2','return3')+p('return4','return5')+p('return6','return7')
        body+=p('same',style='note')+related([*self.d['routes']['same'],'G05'])
        self.add('distinctions',self.raw("counts"),body,[])
        body='<h1>'+t('series')+'</h1>'+p('loveRead','sourceBible')
        rows=[]
        for n,name in enumerate(NAMES,1):
            q,refs,setup,prompt,answer,follow=LESSONS[n-1]
            ident='i'+str(n)
            rows.append(('intro.xhtml#'+ident,self.raw(name)))
            head=number(n)+' · '+t(name)
            body+=f'<section class="lesson"><h2 id="{ident}">'+head+'</h2>'
            body+=p(q,style='hero')+self.sources(refs)+p(*setup)
            image=f'lesson-{n}.svg'
            self.files[image]=asset(build.WEB/image)
            body+=f'<img src="{image}" class="drawing" alt="{esc(self.raw(q))}"/>'
            if n==2:
                body+='<p>'+number('A')+' · '+t('firstAccount')+'　 '+number('B')+' · '+t('secondAccount')+'</p>'
            if n==3:
                body+='<p>'+number('1 → A　 2 → B　 3 → A')+'</p>'
            if n==4:
                body+='<p>'+' · '.join(link('premises.xhtml#p'+k,number(k)) for k in ('01','03'))+'</p>'
            body+=p(*prompt)+p(*answer,style='note')+p(*follow)
            if n==1:
                body+=p('book1',style='lead')+p('book1a','book1b','book1c')+p('book1d','book1e')
            if self.has_book:
                body+='<p>'+link('v'+str(n)+'-1.xhtml',t('readBook'))+'</p>'
            body+='</section>'
        self.add('intro',self.raw('series'),body,rows)

    def reference_tables(self):
        t=self.text
        p=self.part
        body='<h1>'+t("claims")+'</h1>'+p("conditional","numbering")
        body+=p("trialIntro","trialDetail","trialHelp",style='note')
        body+='<p class="small">'+ ' · '.join(link('#q'+q['id'],number(q['id']),'tag') for q in self.d["q"])+'</p>'
        for q in self.d["q"]:
            ident=q['id']
            body+=f'<section class="lemma" id="q{ident}"><h2>'+number(ident)+' · '+t('q'+ident)+'</h2>'
            body+=p('a'+ident)+p('r'+ident,style='small')
            if q['need']:
                body+='<p class="small">'+t('additional')+' · '+ ' '.join(link('premises.xhtml#p'+k,number(k),'tag') for k in q['need'])+'</p>'
            if q["recover"]:
                body+='<p class="small" dir="ltr">'+number(ident)+' ← '+' · '.join(link('claims.xhtml#q'+k,number(k)) for k in q['recover'])+'</p>'
            body+='</section>'
        self.add('claims',self.raw('claims'),body,[])
        body='<h1>'+t("premises")+'</h1>'+p('premiseDef','minimum')
        body+=p('canon','distinguish','sourceBible',style='note')
        rows=[]
        for i,row in enumerate(self.d["p"]):
            k=row['id']
            if i in (0,self.d["old"]):
                label=self.raw('old' if not i else 'additional')
                rows.append(('premises.xhtml#p'+k,label))
                body+='<h2>'+esc(label)+'</h2>'
            body+=f'<section class="lemma" id="p{k}"><h3>'+number(k)+' · '+t(row["group"])+'</h3>'
            body+=p('p'+k)+p('n'+k,style='small')+self.sources(row['refs'])
            body+='<p class="small formula" dir="ltr">'+esc(row['formula'])+'</p></section>'
        self.add('premises',self.raw('premises'),body,rows)

    def questions(self):
        t=self.text
        p=self.part
        title=self.raw("caseTitle")
        body='<h1>'+t("caseTitle")+'</h1>'+p("caseIntro","caseSpace","caseSeparate")
        body+=p("caseLogic","caseInfo")
        body+='<h2>'+t("caseFormula")+'</h2>'
        for symbol,key in (("¬A","notDef"),("(A ∧ B)","andDef"),("(A ∨ B)","orDef"),("(A → B)","ifDef")):
            body+='<p>'+number(symbol)+' · '+t(key)+'</p>'
        body+=p('caseLimit','notFalse',style="note")
        yes=sum(1 for x in self.d["cases"] if x["yes"])
        body+=f'<p>{number(yes)} · {t("yesPlain")}<br/>{number(len(self.d["cases"])-yes)} · {t("noPlain")}</p>'
        index=[]
        files=[]
        for group,choices in itertools.groupby(self.d['cases'],lambda x:x['id'][0]):
            choices=list(choices)
            cat=choices[0]['group']
            caption=group+' · '+self.raw(cat)
            slug='case-'+group
            index.append((slug+'.xhtml',caption))
            section='<h1>'+number(group)+' · '+t(cat)+'</h1>'+p('caseLimit',style='note')
            section+=f'<p>{link("cases.xhtml",t("caseFormula"))}</p>'
            section+='<ol class="by-topic">'+''.join('<li>'+link('#c'+v['id'],number(v['id'])+' · '+t('c'+v['id']))+'</li>' for v in choices)+'</ol>'
            for q in choices:
                k=q['id']
                section+=f'<section id="c{k}" class="lemma"><h2>'+number(k)+' · '+t('c'+k)+'</h2>'
                section+=p('d'+k)
                section+='<h3>'+t("caseTarget")+' · '+number(formula(q['goal']))+'</h3>'
                for j in range(q["size"]):
                    section+='<p>'+number(chr(65+j))+' · '+t('t'+k+str(j))+'</p>'
                section+='<h3>'+t("caseAssume")+'</h3>'
                for j,item in enumerate(q["ps"]):
                    section+='<p>'+number(formula(item['expr']))+' · '+t(item["kind"])+'</p>'
                    section+=p('u'+k+str(j),style="small")+self.sources(item["refs"])
                section+=p("yesPlain" if q["yes"] else "noPlain",style="hero")
                section+=p('s'+k,style="note")
                if q['compare']:
                    section+=p('caseRef',style="small")+self.sources(q['compare'])
                section+='</section>'
            files.append((slug,caption,section))
        body+='<ol>'+''.join('<li>'+link(href,esc(s))+'</li>' for href,s in index)+'</ol>'
        self.add('cases',title,body,index)
        for params in files:self.add(*params)

    def prose(self,key,plain=False,render=esc):
        if key in self.index:self.book_keys.add(key)
        if key not in self.index or self.code=='zh-Hans':
            original=self.shelf['original'][key]
            if plain:return original
            return render(original) if key in self.index else '<bdi dir="ltr">'+render(original)+'</bdi>'
        value=self.version[self.index[key]] if self.version else None
        if value:return value if plain else render(value)
        fallback=self.english[self.index[key]]
        return ('[EN] '+fallback) if plain else self.backup(fallback,render)

    def grid(self,rows,display):
        # Some research tables have many columns. Use labelled rows on small displays.
        if max(sum(c[2] for c in row) for row in rows)>5:
            headers=rows[0] if all(v[1] for v in rows[0]) else []
            lines=[]
            for j,row in enumerate(rows[1:] if headers else rows,int(bool(headers))):
                cells=[]
                for i,(key,*_) in enumerate(row):
                    caption=self.prose(headers[i][0]) if i<len(headers) else ''
                    item=display(key,f".{j}.{i}")
                    if item:cells.append(('<strong>'+caption+'</strong> ' if caption else '')+item)
                lines.append('<p class="small">'+' · '.join(cells)+'</p>')
            return '<div>'+''.join(lines)+'</div>'
        html='<table><tbody>'
        for j,row in enumerate(rows):
            html+='<tr>'
            for i,(key,header,w,h) in enumerate(row):
                elem='th' if header else 'td'
                html+=f'<{elem} colspan="{w}" rowspan="{h}">'+display(key,f".{j}.{i}")+f'</{elem}>'
            html+='</tr>'
        return html+'</tbody></table>'

    def long_text(self):
        if not self.has_book:return
        for v,pages in enumerate(self.shelf["pages"],1):
            name=self.raw(NAMES[v-1])
            group=[]
            per_file=PAGES_PER_FILE
            for i,page in enumerate(pages,1):
                loc,title,blocks=page
                top=1+(i-1)//per_file*per_file
                file=f'v{v}-{top}'
                if i==top:
                    body=''
                    if i==1:
                        body+='<h1>'+number(v)+' · '+self.text(NAMES[v-1])+'</h1>'
                        body+=self.part('proseNote',style="note")
                        if self.code not in ('zh-Hans','zh-Hant'):body+=self.part('draft','compareAdvice',style="small")
                pgid=f'page-{v}-{i}'
                href=page_url(v,i)
                label=f'{v} · {i}'
                self.pagelist.append((href,label))
                group.append((href,str(i)+' · '+self.prose(title,True)[:88]))
                body+='<section class="physical">'
                body+=f'<div class="pageno" id="{pgid}" epub:type="pagebreak" role="doc-pagebreak" aria-label="{label}">'+number(label)+'</div>'
                body+='<h2>'+self.prose(title)+'</h2>'
                cited=set()
                contents=self.shelf["contents"].get(f"{v}-{i}",{})
                cross=self.shelf["crossLinks"].get(f"{v}-{i}",{})
                def jump(dest,label):
                    return link(page_url(v,dest),label)
                def display(key,suffix=""):
                    refs=cross.get(str(slot)+suffix)
                    if not refs:return self.prose(key)
                    return self.prose(key,render=lambda s:library.linked_text(s,refs,esc,jump))
                for slot,(typ,k) in enumerate(blocks):
                    if typ=='head' and k==title:continue
                    if typ=='table':body+=self.grid(k,display)
                    else:
                        tag={'head':'h3','quote':'blockquote'}.get(typ,'p')
                        cls={'lead':'lead','note':'note','caption':'small','point':'point','code':'formula'}.get(typ,'')
                        opt=' class="'+cls+'"' if cls else ''
                        if typ=='code':opt+=' dir="ltr"'
                        line=display(k)
                        if k in contents:
                            line=jump(contents[k],line)
                        body+=f'<{tag}{opt}>'+line+f'</{tag}>'
                        if typ=='quote':
                            addresses=self.shelf["quoteRefs"][k]
                            cited.update(addresses)
                            if self.code not in ('zh-Hans','zh-Hant'):
                                body+=self.part('machine',style="small")
                            body+=self.sources(addresses)
                body+=self.sources(r for r in self.d["library"]["refs"].get(f"{v}-{i}",[]) if r not in cited)
                body+='</section>'
                if i%per_file==0 or i==len(pages):
                    self.add(file,f'{name} · {top}–{i}',body)
            self.toc.append((f'v{v}-1.xhtml',str(v)+' · '+name,group))

    def lookup(self):
        """The navigation index works independently of the availability of verse excerpts."""
        def where(kind, k):
            if kind=='L':url='intro.xhtml#i'+k
            elif kind=='P':url='premises.xhtml#p'+k
            elif kind=='B':url='case-'+k[0]+'.xhtml#c'+k
            else:url=page_url(*map(int,k.split('-')))
            return link(url,number(index_label(kind,k)))

        names={k:(self.book_names[i] if self.book_names else '') or k for k,i in self.codes.items()}
        body='<h1 id="index">'+self.text('scripture')+' · '+number('66')+'</h1>'
        body+=self.part('sourceBible','canon',style='note')
        legend=INDEX_LABELS if self.has_book else INDEX_LABELS[:-1]
        body+='<p>'+'　'.join(number(k)+' '+self.text(key) for k,key in legend)+'</p>'
        body+='<p>'+' · '.join(link('#b'+k,esc(title)) for k,title in names.items())+'</p>'
        for k,rows in self.ref_groups.items():
            name=names[k]
            other=self.b['titles']['eng'][self.codes[k]]
            body+=f'<h2 id="b{k}">'+link('#index',number(k))+' · '+esc(name)+'</h2>'
            if other!=name:body+='<p class="small" xml:lang="en" lang="en" dir="ltr">'+esc(other)+'</p>'
            for addr,choices in rows.items():
                part=number(addr[4:])
                if addr in self.ref_locations:part=link(self.ref_locations[addr],part)
                body+='<p class="lookup" id="'+ref_id(addr)+'"><strong>'+part+'</strong>　'
                body+=' · '.join(where(*choice) for choice in choices)+'</p>'
        self.add('lookup',self.raw('scripture')+' · 66',body,
                 [('lookup.xhtml#b'+k,title) for k,title in names.items()])

    def bible(self):
        if not self.verses:return
        val=self.text
        groups=defaultdict(lambda:defaultdict(set))
        for addr in self.ref_locations:
            for key in expand(addr):
                book,position=key.split()
                chapter,verse=map(int,position.split(':'))
                if key in self.verses or key in self.notes:groups[book][chapter].add(verse)
        src=self.b['offline'].get(self.published)
        lang=self.code
        direction=self.dir
        if src:
            direction="rtl" if src["rtl"] else "ltr"
            if src["writing"]!=self.script:
                lang=self.code.split("-")[0]+"-"+src["writing"]
        heading=esc(src['title']) if src else '和合本'
        body='<h1>'+val("scripture")+'</h1><p>'+heading+' · '+number(self.published)+'</p>'
        body+=self.part('sourceBible','bibleHint','canon',style="note")
        if src:
            url='https://ebible.org/details.php?id='+self.published
            body+='<p dir="ltr">'+link(url,'eBible.org')+' · '+number(src['date'])+' · '
            if src.get('licenseUrl'):
                body+=link(src['licenseUrl'],esc(src['licenseCode']))+'<br/>'+esc(src['copyright'])
                body+=' · '+link('credits.xhtml#bible-credit',val('sources'))
            else:
                body+='Public Domain'
            body+='</p>'
        index=[]
        sections=[]
        for book,chapters in groups.items():
            n=self.codes[book]
            name=self.book_names[n] if self.book_names and self.book_names[n] else book
            slug='bible-'+book
            index.append((slug+'.xhtml',name))
            section='<h1>'+esc(name)+'</h1><p class="kicker">'+heading+' · '+number(self.published)+'</p>'
            section+='<p>'+link('lookup.xhtml#b'+book,val('scripture')+' · '+number(book))+'</p>'
            for chapter,nums in sorted(chapters.items()):
                section+=f'<h2 id="s{chapter}">'+esc(name)+' '+number(chapter)+'</h2>'
                last=None
                # The original CUV file sometimes records a verse range as a single line.
                for verse in sorted(nums):
                    key=f'{book} {chapter}:{verse}'
                    if key in self.notes:
                        origin,note=self.notes[key]
                        section+='<p class="note">〔'+esc(origin)+' 译本脚注〕'+esc(note)+'</p>'
                        continue
                    source=(self.b['original'][key][0] if not src else key)
                    if last==source:continue
                    last=source
                    section+=f'<p xml:lang="{lang}" lang="{lang}" dir="{direction}"><sup>'+number(source.split(':')[1])+'</sup> '+esc(self.verses[key])+'</p>'
            section+='<p>'+link('scripture.xhtml',val('scripture'))+'</p>'
            sections.append((slug,name,section))
        body+='<ol>'+''.join('<li>'+link(href,esc(s))+'</li>' for href,s in index)+'</ol>'
        self.add('scripture',self.raw("scripture"),body,index)
        for params in sections:self.add(*params)

    def credits(self):
        t=self.text
        p=self.part
        title=self.raw("sources")
        body='<h1>'+t("sources")+'</h1>'+p("originals","proseNote")
        body+=p("scope","limit","checkDetail",style="note")
        body+='<h2>'+t('formal')+'</h2><p dir="ltr">Lean 4 · 144 → 49</p>'
        body+='<div lang="en" xml:lang="en" dir="ltr"><h2>Credo · Reading edition</h2>'
        body+='<p>Page numbers refer to the five original Chinese volumes. The exercises use their own assumptions. The formal checks concern the reasoning under the stated assumptions. Translations have a separate review process.</p>'
        if self.code not in ('zh-Hans','zh-Hant'):
            body+='<p>Includes machine translation. Check the original reasoning, names, negations and references before using these notes for teaching. Text marked EN is an English fallback.</p>'
        if self.published=='CUV':
            body+='<p>Scripture excerpts from the Chinese Union Version in the project. Translator notes are identified separately.</p>'
        elif self.published and self.b['offline'][self.published].get('notice'):
            src=self.b['offline'][self.published]
            body+='<h2 id="bible-credit">'+esc(src['title'])+'</h2>'
            body+='<p>Scripture excerpts from '+link("https://ebible.org/details.php?id="+self.published,'eBible.org · '+esc(self.published))
            body+=' · '+link('https://ebible.org/Scriptures/'+self.published+'_vpl.zip','VPL')
            body+=' · '+link(src['licenseUrl'],esc(src['licenseCode']))+'</p>'
            body+='<p>The wording of the verses is unchanged. This licence applies to the Scripture text and its selection.</p>'
            body+='<div class="credit">'+esc(src['notice'])+'</div>'
        elif self.published:
            body+='<p>Public domain Scripture excerpts from '+link("https://ebible.org/details.php?id="+self.published,'eBible.org · '+esc(self.published))+'. Only available verses cited in this reading edition are included.</p>'
        body+='<h2>Bible book names</h2><p>'+link("https://github.com/openbibleinfo/Bible-Passage-Reference-Parser-Languages","OpenBible.info")+'</p>'
        body+='<div class="credit">'+esc(self.b["credit"])+'</div>'
        body+='<h2>Fonts</h2><div class="credit">'+esc(self.b["fontCredit"])+'</div></div>'
        self.add('credits',title,body,[])

    def navigation(self):
        def listing(rows):
            return '<ol>'+''.join('<li>'+link(href,esc(name))+'</li>' for href,name in rows)+'</ol>'
        body='<nav epub:type="toc" id="toc"><h1>'+self.text("chapters")+'</h1><ol>'
        for href,title,toc in self.toc:
            body+='<li>'+link(href,esc(title))+(listing(toc) if toc else '')+'</li>'
        body+='</ol></nav>'
        if self.pagelist:
            body+='<nav epub:type="page-list" id="pagelist" hidden="hidden"><h2>'+self.text("bookPages")+'</h2>'+listing(self.pagelist)+'</nav>'
        self.add('nav',self.raw("chapters"),body)
        self.spine.insert(1,self.spine.pop())

    def stylesheet(self):
        rules=[]
        names=[]
        for name in self.fonts:
            font='fonts/'+name+'.woff2'
            self.files[font]=asset(build.FONTS/(name+'.woff2'))
            family="Credo"+name.replace("-","")
            rules.append('@font-face {font-family:"'+family+'";src:url("'+font+'") format("woff2");font-weight:normal;font-style:normal}')
            names.append('"'+family+'"')
        rules.append('body {font-family:'+','.join(names+['serif'])+'}')
        self.files['style.css']=asset(build.WEB/'epub.css').decode('utf-8')+"\n"+"\n".join(rules)
        self.files['cover.svg']=cover()

    def package(self):
        uid=uuid.uuid5(uuid.NAMESPACE_URL,'urn:credo:144:reader:'+self.code)
        doc=DOC+f'<package xmlns="{OPF}" version="3.0" unique-identifier="pubid" xml:lang="{self.code}" dir="{self.dir}">'
        doc+='<metadata xmlns:dc="http://purl.org/dc/elements/1.1/">'
        doc+=f'<dc:identifier id="pubid">urn:uuid:{uid}</dc:identifier><dc:language>{self.code}</dc:language>'
        doc+=f'<dc:title>{esc(self.title)}</dc:title><dc:creator>Credo</dc:creator>'
        doc+=f'<dc:description>{esc(self.raw("intro"))} {esc(self.raw("testAsk"))}</dc:description>'
        doc+=f'<meta property="dcterms:modified">{MODIFIED}</meta>'
        doc+='</metadata><manifest>'
        ids={}
        for num,file in enumerate(self.files):
            id=ids[file]='item'+str(num)
            props={"nav.xhtml":"nav","cover.svg":"cover-image"}.get(file)
            extra=' properties="'+props+'"' if props else ''
            doc+=f'<item id="{id}" href="{file}" media-type="{MIME[file.split(".")[-1]]}"{extra}/>'
        doc+=f'</manifest><spine page-progression-direction="{self.dir}">'
        doc+=''.join(f'<itemref idref="{ids[f]}"/>' for f in self.spine)
        return doc+'</spine></package>'

    def produce(self):
        self.booklet()
        self.reference_tables()
        self.questions()
        self.long_text()
        self.lookup()
        self.bible()
        self.credits()
        self.navigation()
        self.stylesheet()
        package=self.package()
        require(self.used<=self.en.keys(),self.used-self.en.keys())
        require(self.book_keys==(set(self.index) if self.has_book else set()),(self.code,len(self.book_keys)))
        self.localized=len(self.used.intersection(self.local))
        span=f'{self.localized} / {len(self.used)}'
        require(self.files['welcome.xhtml'].count('CREDO-LOCAL-COUNT')==1,self.code)
        self.files['welcome.xhtml']=self.files['welcome.xhtml'].replace('CREDO-LOCAL-COUNT',span)
        output=BytesIO()
        with ZipFile(output,'w') as z:
            zip_entry(z,'mimetype','application/epub+zip')
            zip_entry(z,'META-INF/container.xml',CONTAINER)
            zip_entry(z,'OEBPS/package.opf',package)
            for k,raw in self.files.items():zip_entry(z,'OEBPS/'+k,raw)
        return output.getvalue()


def validate(payload,edition):
    """Check archive integrity, package metadata, reading order, internal links and counts."""
    code=edition.code
    with ZipFile(BytesIO(payload)) as z:
        names=z.namelist()
        require(len(names)==len(set(names)) and names[0]=='mimetype',code)
        require(z.getinfo('mimetype').compress_type==ZIP_STORED and z.read('mimetype')==b'application/epub+zip',code)
        path=ET.fromstring(z.read('META-INF/container.xml')).find('.//{*}rootfile').get('full-path')
        require(path=='OEBPS/package.opf',code)
        opf=ET.fromstring(z.read(path))
        require(opf.find('.//{*}language').text==code,code)
        items={i.get("id"):i.get('href') for i in opf.findall('.//{*}item')}
        require(set(items.values())==set(edition.files) and len(names)==len(items)+3,code)
        require([items[i.get('idref')] for i in opf.findall('.//{*}itemref')]==edition.spine,code)
        require('nav.xhtml' in edition.spine and 'cover.svg' in items.values(),code)
        ids={}
        destinations=set()
        pages=0
        for file in items.values():
            payload=z.read('OEBPS/'+file)
            if file.endswith('.css'):
                for font in re.findall(r'url\("([^"]+)"\)',payload.decode()):require(font in edition.files,(code,file,font))
            if file.endswith('.svg'):ET.fromstring(payload)
            if not file.endswith('.xhtml'):continue
            root=ET.fromstring(payload)
            require(root.get("lang")==code and root.get("dir")==edition.dir,(code,file))
            if file=="intro.xhtml":
                drawings=root.findall('.//{*}img')
                require([v.get('src') for v in drawings]==[f'lesson-{i}.svg' for i in range(1,6)]
                        and all(v.get('alt') for v in drawings), (code,'lesson pictures'))
            found=[child.get("id") for child in root.iter() if child.get('id')]
            ids[file]=set(found)
            require(len(found)==len(set(found)),(code,file,'duplicate id'))
            for elem in root.iter():
                require(elem.tag!=f'{{{HTML}}}script',file)
                if elem.get('{'+OPS+'}type')=='pagebreak':pages+=1
                ref=elem.get('href') or elem.get("src")
                if ref and not ref.startswith("https://"):
                    href,_,anchor=ref.partition("#")
                    destinations.add((posixpath.normpath(href or file),anchor))
        for file,fragment in destinations:
            require(file in edition.files and (not fragment or fragment in ids[file]),(code,file,fragment))
        require(pages==len(edition.pagelist)==(sum(library.SIZES) if edition.has_book else 0),(code,pages))
        require({x for x in ids['premises.xhtml'] if x.startswith("p")}=={"p"+p["id"] for p in edition.d["p"]},code)
        require({x for x in ids['claims.xhtml'] if x.startswith("q")}=={"q"+p["id"] for p in edition.d["q"]},code)
        require(ids['lookup.xhtml']=={'index'}|{'b'+k for k in edition.codes}|{ref_id(r) for r in edition.refs},
                (code,'Bible reference index'))
        require(sum(len(v) for k,v in ids.items() if k.startswith('case-'))==len(edition.d['cases']),code)


def entry(edition,payload):
    m=edition.info
    return dict(id=edition.code,language=m['native'],english=m['en'],chinese=m['zh'],iso=m['iso'],
                aliases=m["aliases"],script=m["script"],rtl=edition.rtl,method=m["method"],
                file='Credo-'+edition.code+'.epub',size=len(payload),sha256=sha(payload),
                title=edition.title,study=edition.localized,studyTotal=len(edition.used),
                studyWeb=m["stats"]["count"],units=m["volumes"]["entries"],
                pages=sum(m['volumes']['pages']),scripture=edition.published or None)

def portal(items,content):
    cards=[]
    for entry in items:
        code=entry['id']
        e=Edition(content,code)
        names=[entry[k] for k in ('language','english','chinese','id','iso')]+entry['aliases']
        scope=entry["study"]
        local=esc(entry["language"])
        body=f'<li data-name="{esc(" ".join(str(x) for x in names if x))}"><a href="{entry["file"]}" download="{entry["file"]}">'
        body+='<small>'+esc(entry["english"])+' · '+number(code)+'</small>'
        body+=f'<strong lang="{code}" dir="{e.dir}">{local}</strong>'
        body+=f'<span lang="{code}" dir="{e.dir}">'+e.text("guideTitle")+'</span>'
        body+=f'<span class="cardfoot" lang="{code}" dir="{e.dir}">'
        body+='<span class="data">'+e.text('fieldCount')+' · '+number(f'{scope} / {entry["studyTotal"]}')+'</span>'
        if entry['units']:
            body+='<span class="data">'+e.text('volumes')+' · '+number(f'{entry["units"]} / {len(e.index)}')+'</span>'
        if entry["scripture"]:
            body+='<span class="data">'+e.text("scripture")+" · "+number(entry["scripture"])+'</span>'
        if code not in ("zh-Hans","zh-Hant"):
            body+='<span class="data">'+e.text("draft")+'</span>'
        body+=f'</span><span class="download">↓ EPUB <span>{entry["size"]/1024:,.0f} KB</span></span></a></li>'
        cards.append(body)
    text=asset(build.WEB/"epub-index.html").decode()
    for mark,value in [('/* FONTS */','\n'.join(build.embedded_fonts())),
                       ('<!-- ART -->',asset(build.WEB/"window.svg").decode()),
                       ('<!-- EDITIONS -->','\n'.join(cards)),
                       ('<!-- LICENSE -->',esc(content[1]["fontCredit"]))]:
        require(text.count(mark)==1,mark)
        text=text.replace(mark,value)
    return text.encode('utf-8')


def write(path,value,check):
    if check:
        require(path.is_file() and path.read_bytes()==value,f'Stale or missing {path}')
    elif not path.exists() or path.read_bytes()!=value:
        path.write_bytes(value)


def bundle(out,items,check):
    """Distribute a searchable shelf of individual EPUB files without the working tree."""
    files=['index.html','manifest.json',*[row['file'] for row in items]]
    prefix='Credo-EPUB/'
    dest=out.parent/'Credo-EPUB.zip'
    tmp=dest if check else dest.with_suffix('.zip.part')
    if not check:
        with ZipFile(tmp,'w',allowZip64=True) as archive:
            for name in files:
                zip_entry(archive,prefix+name,(out/name).read_bytes())
    with ZipFile(tmp) as archive:
        require(archive.namelist()==[prefix+n for n in files],'Different EPUB archive entries')
        for name in files:
            require(archive.read(prefix+name)==(out/name).read_bytes(),name)
    if not check:tmp.replace(dest)
    with dest.open('rb') as f:
        h=hashlib.sha256()
        for chunk in iter(lambda:f.read(1024*1024),b''):h.update(chunk)
    write(dest.with_suffix('.sha256'),(h.hexdigest()+'  '+dest.name+'\n').encode('ascii'),check)
    print('Reopened and compared',len(files),'files in',dest.name,h.hexdigest())


def run(codes,all_codes=False,check=False,out=OUT):
    content=build.entries()
    if all_codes:
        require(not codes,"Use explicit tags or --all")
        codes=list(content[2])
    require(codes and set(codes)<=content[2].keys(),f"Unknown edition {set(codes)-content[2].keys()}")
    if not check:out.mkdir(parents=True,exist_ok=True)
    items=[]
    for i,code in enumerate(codes,1):
        edition=Edition(content,code)
        payload=edition.produce()
        validate(payload,edition)
        data=entry(edition,payload)
        items.append(data)
        write(out/data['file'],payload,check)
        if len(codes)<20 or i%20==0 or i==len(codes):
            print(i,'/',len(codes),data["file"],len(payload),data["sha256"][:12],flush=True)
    if all_codes:
        require({f.name for f in out.glob('Credo-*.epub')}=={d['file'] for d in items},'Check for obsolete EPUBs')
        write(out/'manifest.json',(json.dumps(items,ensure_ascii=False,indent=2)+'\n').encode(),check)
        write(out/'index.html',portal(items,content),check)
    print("Checked" if check else "Created and checked",len(items),"editions ·",sum(i['size'] for i in items),"bytes")
    return items


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("language",nargs="*")
    parser.add_argument('--all',action="store_true")
    parser.add_argument('--archive',action="store_true",help="Also package the complete collection as a ZIP")
    parser.add_argument('--check',action="store_true")
    parser.add_argument('--out',type=Path,default=OUT)
    args=parser.parse_args()
    if not args.language and not args.all:parser.error('Choose language tags or --all')
    if args.archive and not args.all:parser.error('--archive needs --all')
    items=run(args.language,args.all,args.check,args.out)
    if args.archive:bundle(args.out,items,args.check)
