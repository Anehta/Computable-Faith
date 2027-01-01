"""Extract a parallel text edition from the five locally published Chinese HTML books.

The stable key for a piece of prose is the first 16 hex characters of its
UTF-8 SHA-256. Changed text receives a new key. Western numbers, formulas
and names without Chinese text are displayed literally. The source order,
page anchors, headings and table cells are kept. The facsimile and Lean
experiments remain available via the original page link.
"""
from __future__ import annotations
import hashlib
from html.parser import HTMLParser
import json
from pathlib import Path
import re
from collections import Counter
import unicodedata
from corpus import HERE, ROOT, read, require
import volume_refs

FOLDER = HERE / "volumes"
BOOKS = ("研究报告.html","从存在出发/开始阅读.html","存在的内在结构/开始阅读.html",
         "少量公理与教义/开始阅读.html","认出基督/开始阅读.html")
SIZES=(69,72,92,76,283)
START=(4,2,2,2,2)
HAN=re.compile(r"[\u3400-\u9fff]")
OMIT={"svg","script","style","button","input","noscript","footer","header","nav","select","template"}
VOID={"area","base","br","col","embed","hr","img","input","link","meta","param","source","track","wbr","path","use"}
ATOMIC={"p","h1","h2","h3","h4","h5","h6","blockquote","pre","dt","dd","li","caption","figcaption"}
WRAPPER={"article","section","table","figure","ul","ol","dl","fieldset","div",*ATOMIC}
IGNORE={"running","sheet-foot","folio","coverid","coverlabel","coverfoot","cover-foot","sign","back"}


class Node:
    def __init__(self,tag,attrs=()):
        self.tag=tag
        self.attr=dict(attrs)
        self.classes=set(self.attr.get("class","").split())
        self.children=[]

    def hidden(self):
        return self.tag in OMIT or self.classes.intersection(IGNORE)

    def find(self,tag):
        for node in self.children:
            if isinstance(node,Node):
                if node.tag==tag:
                    yield node
                else:
                    yield from node.find(tag)

    def inline(self):
        if self.hidden(): return ""
        if self.tag=="br":return " "
        if self.tag=="img":return ""
        s="".join(c if isinstance(c,str) else c.inline() for c in self.children)
        # Plain text readers and EPUBs must keep the exponent in 2<sup>24</sup>.
        if self.tag in ("sup","sub"):
            digits="⁰¹²³⁴⁵⁶⁷⁸⁹" if self.tag=="sup" else "₀₁₂₃₄₅₆₇₈₉"
            if re.fullmatch("[0-9]+",s):
                return s.translate(str.maketrans("0123456789",digits))
            return ("^(" if self.tag=="sup" else "_(")+s+")"
        return " "+s+" " if self.tag in {"a","cite","small","figcaption","wbr"} else s

    def flat(self):
        return clean(self.inline())


def clean(s):
    return " ".join(unicodedata.normalize("NFC", s).split())


class Tree(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.root=Node("root")
        self.stack=[self.root]

    def handle_starttag(self,tag,attrs):
        n=Node(tag,attrs)
        self.stack[-1].children.append(n)
        if tag not in VOID:self.stack.append(n)

    def handle_startendtag(self,tag,attrs):
        self.stack[-1].children.append(Node(tag,attrs))

    def handle_endtag(self,tag):
        for i in range(len(self.stack)-1,0,-1):
            if self.stack[i].tag==tag:
                del self.stack[i:]
                break

    def handle_data(self,data):
        self.stack[-1].children.append(data)


def page_anchors(node, targets, whole=False):
    """Keep only known, same-volume destinations from the printed edition."""
    if node.hidden():return
    if node.tag=="a":
        dest=targets.get(node.attr.get("href"))
        if dest:yield ("" if whole else node.flat(),dest)
    else:
        for child in node.children:
            if isinstance(child,Node):yield from page_anchors(child,targets)


def extract_rows(n, targets):
    table=[]
    links={}
    for tr in n.find("tr"):
        line=[]
        for cell in tr.children:
            if not isinstance(cell,Node) or cell.tag not in ("th","td"):continue
            jumps=list(page_anchors(cell,targets))
            if jumps:links[f".{len(table)}.{len(line)}"]=jumps
            line.append([cell.flat(),int(cell.tag=="th"),int(cell.attr.get("colspan",1)),
                         int(cell.attr.get("rowspan",1))])
        if line and any(c[0] for c in line):
            table.append(line)
    return table,links


def parts(n,targets):
    if n.hidden():return
    t=n.tag
    if t=="table":
        rows,links=extract_rows(n,targets)
        if rows:yield "table",rows,links
        return
    if t in ATOMIC or "covertitle" in n.classes:
        s=n.flat()
        if not s:return
        if t in ("h1","h2","h3","h4","h5","h6","dt") or "covertitle" in n.classes:
            typ="head"
        elif "lead" in n.classes or "intro" in n.classes:
            typ="lead"
        elif "quote" in n.classes:
            typ="quote"
        elif t=="li":typ="point"
        elif t in ("caption","figcaption"):typ="caption"
        elif t in ("pre",):typ="code"
        elif n.classes.intersection({"alert","call","q","note","plainbox"}):typ="note"
        else:typ="para"
        yield typ,s,{"":list(page_anchors(n,targets))}
        return
    # Keep ordinary inline markup together. Use separate blocks for nested paragraphs.
    group=[]
    jumps=[]
    def finish():
        content=clean("".join(group))
        group.clear()
        if not content:return
        if "lead" in n.classes:kind="lead"
        elif n.classes.intersection({"symbols","formula","refs","proof"}):kind="code"
        elif n.classes.intersection({"part","more","source","muted","plain","explain","legend","fine"}):kind="caption"
        elif n.classes.intersection({"alert","call","q","note","plainbox","rinfo"}):kind="note"
        elif n.classes.intersection({"point","step"}):kind="point"
        else:kind="para"
        links=jumps.copy()
        jumps.clear()
        yield kind, content, {"":links}
    for node in n.children:
        if isinstance(node,str):group.append(node)
        elif node.hidden():continue
        elif node.tag in WRAPPER:
            yield from finish()
            yield from parts(node,targets)
        elif node.tag=="br":group.append(" ")
        elif node.tag=="a" and len([x for x in n.children if isinstance(x,Node) and x.tag=="a"])>=2:
            yield from finish()
            tokens=[clean(c if isinstance(c,str) else c.inline()) for c in node.children]
            text=" · ".join(s for s in tokens if s)
            if text:yield "point",text,{"":list(page_anchors(node,targets,True))}
        else:
            group.append(node.inline())
            jumps.extend(page_anchors(node,targets))
    yield from finish()


def walk(node,number):
    for kind,value,_ in parts(node,{}):
        yield kind,value


def key(s):
    return hashlib.sha256(s.encode("utf-8")).hexdigest()[:16]


def collect():
    entries={}
    books=[]
    for no,filename in enumerate(BOOKS,1):
        raw=(ROOT/filename).read_text("utf-8-sig")
        doc=Tree()
        doc.feed(raw[raw.index("<body"):].split("<script")[0])
        slot="section" if no<=3 else "article"
        chapters=[n for n in doc.root.find(slot) if n.attr.get("id") and
                  ("sheet" in n.classes if no<=3 else re.fullmatch(r"p[0-9]+",n.attr["id"]))]
        require(len(chapters)==SIZES[no-1],(filename,len(chapters)))
        pages=[]
        targets={"#"+n.attr["id"]:j for j,n in enumerate(chapters,1)}
        def put(s):
            ident=key(s)
            require(entries.setdefault(ident,s)==s,"Text ID collision")
            return ident
        for idx,page in enumerate(chapters,1):
            blocks=[]
            jumps={}
            ident=page.attr['id']
            require(re.fullmatch(r"[-_A-Za-z0-9]+",ident),ident)
            for typ,content,refs in parts(page,targets):
                for suffix,pairs in refs.items():
                    if pairs:jumps[str(len(blocks))+suffix]=pairs
                if typ=="table":
                    grid=[[[put(s),th,a,b] for s,th,a,b in row] for row in content]
                    blocks.append(["table",grid])
                else:
                    blocks.append([typ,put(content)])
            name=next((c for k,c in blocks if k=="head"),None)
            if not name and idx==1:
                name=put(("从「我」到邻舍","从存在到基督？","存在的内在结构","少量公理与教义","认出基督")[no-1])
            if not name:
                name=next((c for k,c in blocks if k!="table" and HAN.search(entries[c])),None)
            require(name and blocks,f"Missing text on {filename}#{ident}")
            pages.append(dict(id=ident,title=name,blocks=blocks,jumps=jumps))
        require(len({x["id"] for x in pages})==len(pages),filename)
        books.append(pages)
    return books,entries


def textual(entries):
    return {k:s for k,s in entries.items() if HAN.search(s)}


def units(page):
    yield page["title"]
    for typ,content in page["blocks"]:
        if typ=="table":
            for row in content:
                for k,*_ in row:
                    yield k
        else:yield content


def contents(books,source):
    """Resolve a printed contents line only when the number and exact title agree."""
    result={}
    for volume,book in enumerate(books,1):
        for position,page in enumerate(book,1):
            for kind,key in page["blocks"]:
                if kind not in {"point","para"}:continue
                line=re.fullmatch(r"(.+?)\s*·?\s*(\d+)",source[key])
                if not line:continue
                n=int(line[2])
                if not (1<=n<=len(book)) or n==position:continue
                target=book[n-1]["title"]
                if source[target]==line[1]:
                    result.setdefault(f"{volume}-{position}",{})[key]=(target,line[2])
    return result


def cross_links(books,source):
    """Use physical block and cell coordinates, since e.g. '14' may occur twice on a page."""
    result={}
    existing=contents(books,source)
    for v,book in enumerate(books,1):
        for n,page in enumerate(book,1):
            loc=f"{v}-{n}"
            for address,refs in page["jumps"].items():
                i,*cell=map(int,address.split("."))
                kind,key=page["blocks"][i]
                if cell:
                    row,col=cell
                    key=key[row][col][0]
                elif key in existing.get(loc,{}):
                    require(len(refs)==1 and refs[0][1]==int(existing[loc][key][1]),loc)
                    continue
                require(all(1<=p<=len(book) for _,p in refs),loc)
                # A standalone entry (or a return-to-index caption) can be
                # linked as a whole. Never substitute machine-translated URLs.
                refs=[(str(p) if re.match(r"第\s*"+str(p)+r"\s*页",s) else s,p) for s,p in refs]
                if len(refs)==1 and (not refs[0][0] or kind in ("point","note") and not refs[0][0].isdigit()):
                    refs=[("",refs[0][1])]
                result.setdefault(loc,{})[address]=refs
    return result


def linked_text(text,refs,render,link):
    """Link only unambiguous labels. Otherwise append the printed page numbers."""
    if not refs:return render(text)
    if len(refs)==1 and not refs[0][0]:return link(refs[0][1],render(text))
    labels={label:page for label,page in refs}
    numeric=all(label.isascii() and label.isdigit() for label in labels)
    if len(labels)==len(refs) and numeric:
        runs=re.split("([0-9]+)",text)
        digits=runs[1::2]
        # In the list "19 items · 04 05 ... 19 ...", only the latter 19 is a link.
        start=len(digits)-len(refs) if len(refs)>1 and digits[-len(refs):]==list(labels) else 0
        if all(digits[start:].count(label)==1 for label in labels):
            return "".join(link(labels[s],render(s)) if i>=start*2 and s in labels else render(s)
                           for i,s in enumerate(runs) if s)
    return render(text)+" ("+" · ".join(link(p,render(s if numeric else str(p))) for s,p in refs)+")"


def prepare(meta, bibles):
    books, source=collect()
    prose=textual(source)
    ids=list(prose)
    keys=list(source)
    offsets={k:i for i,k in enumerate(keys)}
    page_links={page:{offsets[k]:int(number) for k,(_,number) in links.items()}
                for page,links in contents(books,source).items()}
    targets=[[set(units(page)).intersection(prose) for page in book] for book in books]
    booksets=[set.union(*group) for group in targets]
    addresses={k:refs for k,s in prose.items() if (refs:=volume_refs.addresses(s))}
    checks=volume_refs.parallel_checks(prose,addresses)
    contexts=volume_refs.number_contexts(prose)
    large=volume_refs.large_numbers(prose)
    outline=volume_refs.outline_numbers(prose)
    # Point from each quotation to its own passage, even when a page quotes
    # more than one book. Keep the Chinese address as the stable key.
    quote_refs={offsets[k]:addresses[k] for book in books for page in book
                for typ,k in page["blocks"] if typ=="quote" and k in addresses}
    require(all(offsets[k] in quote_refs for book in books for page in book
                for typ,k in page["blocks"] if typ=="quote"),"Missing reference on quotation")
    page_refs={}
    for volume,book in enumerate(books,1):
        for num,page in enumerate(book,1):
            found=dict.fromkeys(addr for k in units(page) for addr in addresses.get(k,()))
            if found:page_refs[f"{volume}-{num}"]=list(found)
    available={file.stem for file in FOLDER.glob("*.json")}
    require(available<=meta.keys()-{"zh-Hans"},"Check the volume languages")
    translated={}
    for lang,details in meta.items():
        if lang=="zh-Hans":
            version=prose
        else:
            version=read(FOLDER/(lang+".json")) if lang in available else {}
            require(version.keys()<=prose.keys(),f"Stale translation in volume {lang}")
            if lang=="en":
                require(version.keys()==prose.keys(),"Missing English passages")
                volume_refs.check_english(version, addresses, bibles)
                volume_refs.check_names(prose,version)
            for key,t in version.items():
                require(isinstance(t,str) and t.strip()==t and t and len(t)<1700
                        and not re.search(r"[\x00-\x1f\ufffd]|<unk>|<script|https?://",t,re.I),
                        f"Invalid volume text {lang} {key}")
            if version:
                translated[lang]=[version.get(k) for k in ids]
        volume_refs.check_parallel(lang,version,checks)
        volume_refs.check_number_contexts(lang,version,contexts,details,bibles)
        volume_refs.check_large_numbers(lang,version,large)
        volume_refs.check_outline(lang,version,outline)
        counts=[len(group.intersection(version)) for group in booksets]
        pages=[sum(not item.difference(version) for item in group) for group in targets]
        details["volumes"]=dict(entries=len(version),total=len(ids),byBook=counts,
                                 totals=list(map(len,booksets)),pages=pages)
    indexed=[]
    for group in books:
        edition=[]
        for page in group:
            blocks=[]
            for typ,content in page["blocks"]:
                if typ=="table":
                    values=[[[offsets[k],th,a,b] for k,th,a,b in row] for row in content]
                    blocks.append([typ,values])
                else:blocks.append([typ,offsets[content]])
            edition.append([page["id"],offsets[page["title"]],blocks])
        indexed.append(edition)
    return dict(pages=indexed,original=[source[k] for k in keys],ids=[offsets[k] for k in ids],
                hashes=ids,quoteRefs=quote_refs,contents=page_links,
                crossLinks=cross_links(books,source)),translated,page_refs


if __name__=="__main__":
    books,entries=collect()
    prose=textual(entries)
    for i,book in enumerate(books,1):
        keys={k for page in book for k in units(page) if k in prose}
        print(i,len(book),len(keys),sum(len(prose[k]) for k in keys),max(len(prose[k]) for k in keys))
    print("Pages",sum(map(len,books)),"entries",len(entries),"prose",len(prose),"characters",sum(map(len,prose.values())))
