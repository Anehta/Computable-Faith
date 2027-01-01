"""Store cited passages from individually identified VPL editions, unchanged.

The offline build reads only the checked-in JSON files. To recreate them from
local eBible.org downloads, pass the matching translations.csv snapshot and
the directory of *_vpl.zip archives. No third-party packages or network calls.
"""
from __future__ import annotations
import argparse
import csv
import hashlib
from html.parser import HTMLParser
import io
import json
from pathlib import Path
import re
from zipfile import ZipFile
import corpus
from corpus import HERE, SOURCE, read, require
import library
import volume_refs

DEST = HERE / "verses"
# This list is deliberately explicit. Do not bulk-import a different license.
EDITIONS = """engwebp spaRV1909 fraLSG arb-vd deu1912 ita1927 nld russyn porbrbsl
ces1613 grcbyz hboWLC heb latVUC srp1865 srp1868 kor vie1934 myajvb pesOPV epo
swh1850 thafb ukr1871 ron1924 ronbl jpnm hat hrv haw1868 ton ach arp awk bea bla
breBRG cekak cha copbhc dif hlt kky kos nay pon tsnsa ulk1902 wro cmn-cu89t""".split()
ALIASES = dict(zip("SOL EZE JOE NAH MAR JOH PHI JAM 1JO 2JO 3JO".split(),
                   "SNG EZK JOL NAM MRK JHN PHP JAS 1JN 2JN 3JN".split(),strict=True))
BASE = "https://ebible.org/Scriptures/"
# Several catalogue records default to Latin even though the source files
# use a different script. Identify these editions by their actual text.
SCRIPTS = {"russyn":"Cyrillic","srp1868":"Cyrillic","ukr1871":"Cyrillic","ron1924":"Cyrillic",
           "grcbyz":"Greek","kor":"Hangul","myajvb":"Myanmar","thafb":"Thai","jpnm":"Japanese"}
LINE = re.compile(r"([0-9A-Z]{3}) (\d+):(\d+)(?:[-–](\d+))?([a-z]?) (.*)")
CC = {"by":"Creative Commons Attribution","by-sa":"Creative Commons Attribution Share Alike",
      "by-nd":"Creative Commons Attribution No Derivatives"}
CC_SOURCE = SOURCE / "open-editions.json"
SCRIPT_CODES=dict(s.split(":") for s in """Latin:Latn Greek:Grek Hebrew:Hebr Arabic:Arab
Cyrillic:Cyrl Coptic:Copt Bengali:Beng Devanagari:Deva Tamil:Taml Ethiopic:Ethi Gujarati:Gujr
Gurmukhi:Guru Kannada:Knda Malayalam:Mlym Telugu:Telu Oriya:Orya Sinhala:Sinh Myanmar:Mymr
Tibetan:Tibt Thai:Thai Khmer:Khmr Japanese:Jpan Hangul:Kore CJK:Hant Syriac:Syrc Tifinagh:Tfng""".split())


def additional():
    """The reviewed list is separate from the live catalogue and locked by archive hash."""
    approved=read(CC_SOURCE)
    for key,info in approved.items():
        require(re.fullmatch(r"[a-zA-Z0-9_-]+",key) and key not in EDITIONS and
                info["type"] in CC and info["script"] in SCRIPT_CODES and
                re.fullmatch(r"[a-f0-9]{64}",info["archiveSha256"]),key)
    return approved


class Credits(HTMLParser):
    """Keep the supplied attribution and source information as plain text."""
    def __init__(self):
        super().__init__()
        self.lines=[]
        self.link=""

    def handle_starttag(self,tag,attrs):
        if tag in ("br","p","h1","h2","h3","div","li","tr"):
            self.lines.append("\n")
        if tag=="a":
            url=dict(attrs).get("href") or ""
            self.link=url if re.fullmatch(r"https?://[^<>\s\"']+",url) else ""

    def handle_endtag(self,tag):
        if tag=="a":
            if self.link and self.link not in (self.lines[-1] if self.lines else ""):
                self.lines.append(" ("+self.link+")")
            self.link=""
        if tag in ("p","h1","h2","h3","div","li","tr"):
            self.lines.append("\n")

    def handle_data(self,text):
        self.lines.append(text)

    def plain(self):
        return "\n".join(" ".join(line.split()) for line in "".join(self.lines).splitlines() if line.strip())


def attribution(row,about,kind):
    key=row["translationId"]
    require(row["license"]==CC[kind] and row["Copyright"].strip(),key)
    require("<hr />" in about and "This translation is made available" in about,key)
    notice=about.split("<hr />",1)[1]
    detail,terms=notice.split("This translation is made available",1)
    licenses=re.findall(r'''href=['"]https?://creativecommons\.org/licenses/([a-z-]+/[\d.]+)/?['"]''',notice,re.I)
    require(set(licenses)=={kind+"/4.0"} and "creativecommons.org/licenses/"+kind+"/4.0/" in terms and
            not re.search(r"all rights reserved|non[- ]?commercial|/by-nc|pas d.utilisation commerciale",notice,re.I),key)
    if kind=="by-nd":
        # Only unmodified excerpts explicitly permitted in the supplied notice.
        require("or extracts from it in any format" in terms and
                "actual words or punctuation" in terms and
                set(re.findall(r"creativecommons\.org/licenses/([a-z-]+)/",notice))=={kind},key)
    else:
        require(not re.search(r"no derivatives",notice,re.I),key)
    c=Credits()
    c.feed(detail)
    c.close()
    plain=c.plain()
    require(plain and re.search("copyright|©",plain,re.I) and
            not re.search(r"[\x00-\x09\x0b-\x1f\ufffd]",plain),key)
    return {"notice":plain,"licenseUrl":"https://creativecommons.org/licenses/"+kind+"/4.0/",
            "licenseCode":"CC "+kind.upper()+" 4.0","copyright":row["Copyright"]}


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def encode(data):
    return json.dumps(data,ensure_ascii=False,separators=(",",":")).encode("utf-8")+b"\n"


def targets():
    data=corpus.build()[3]
    refs={ref for entry in data["p"] for ref in entry["refs"]}
    for row in data["cases"]:
        refs.update(row["compare"])
        refs.update(ref for entry in row["ps"] for ref in entry["refs"])
    for text in library.textual(library.collect()[1]).values():
        refs.update(volume_refs.addresses(text))
    return {v for ref in refs for v in corpus.expand(ref)}


def extract(raw, wanted,omitted=None):
    result={}
    blocked=set()
    for no,line in enumerate(raw.decode("utf-8-sig").splitlines(),1):
        if not line.strip():continue
        token=LINE.fullmatch(line)
        if token is None and omitted is not None:
            prefix=re.match(r"([0-9A-Z]{3}) (\d+):(\d+)",line)
            require(prefix,f"VPL format at line {no}")
            book,ch,v=prefix.groups()
            blocked.add(f"{ALIASES.get(book,book)} {int(ch)}:{int(v)}")
            omitted.append(no)
            continue
        require(token is not None,f"VPL format at line {no}")
        book,chapter,first,last,suffix,content=token.groups()
        ref=f"{ALIASES.get(book,book)} {int(chapter)}:{int(first)}"+(f"-{int(last)}" if last else "")
        if not content.strip():continue
        if not last and ref not in wanted:continue
        if last and not set(corpus.expand(ref)) & wanted:continue
        # Some source archives contain control codes or private-use glyphs
        # whose intended punctuation or spelling is uncertain. Omit that
        # verse, recording the source line. Never guess a replacement.
        if omitted is not None and (last or suffix or ref in result or re.search(r'[\x7f-\x9f\ue000-\uf8ff]',content)):
            blocked.update(corpus.expand(ref))
            omitted.append(no)
            continue
        require(not suffix and not last,f"Check a split or combined verse manually at {ref}")
        require(ref not in result,f"Repeated VPL key {ref}")
        result[ref]=content
    return {ref:text for ref,text in result.items() if ref not in blocked}


def import_files(directory,catalog,check):
    snapshot=read(SOURCE/"bible-sources.json")["snapshots"][BASE+"translations.csv"]
    raw=catalog.read_bytes()
    require(sha(raw)==snapshot,"Use the same eBible catalogue as import_books.py")
    source={r["translationId"]:r for r in csv.DictReader(io.StringIO(raw.decode("utf-8-sig")))}
    wanted=targets()
    approved=additional()
    editions={}
    if not check:DEST.mkdir(exist_ok=True)
    def put(path,contents):
        if check:require(path.read_bytes()==contents,f"Different text in {path}")
        else:path.write_bytes(contents)
    for key in [*EDITIONS,*approved]:
        row=source[key]
        require(row["homeDomain"] in ("ebible.org","png.bible") and row["downloadable"]=="True" and
                row["Redistributable"]=="True",f"Review permissions for {key}")
        name=key+"_vpl.zip"
        path=directory/name
        archive=sha(path.read_bytes())
        extra={}
        excluded=None
        with ZipFile(path) as z:
            require(sum(item.file_size for item in z.infolist())<95_000_000,key)
            about=z.read(key+"_about.htm").decode("utf-8-sig")
            if key in approved:
                require(approved[key]["archiveSha256"]==archive,f"Archive changed for {key}")
                extra=attribution(row,about,approved[key]["type"])
                excluded=[]
            else:
                require(row["license"]=="Public Domain" and row["Copyright"]=="public domain" and
                        re.search(r"public(?:[ _-]|&nbsp;)+domain",about,re.I) and
                        not re.search(r"all rights reserved|copyright (?:©|[0-9])",about,re.I),
                        f"Check publisher notice for {key}")
            raw=z.read(key+"_vpl.txt")
        passages=extract(raw,wanted,excluded)
        if not passages:
            raise ValueError(f"No matching verses {key}")
        if excluded:extra["skippedLines"]=excluded
        if key in approved:extra["noticeSha256"]=sha(encode(extra))
        digest=sha(encode(passages))
        script=approved[key]["script"] if key in approved else SCRIPTS.get(key,row["script"])
        require((script in ("Arabic","Hebrew","Syriac"))==(row["textDirection"]=="rtl"),key)
        editions[key]=dict(language=row["languageCode"],title=row["title"],script=script,
            rtl=row["textDirection"]=="rtl",license=row["license"],date=row["UpdateDate"],
            url=BASE+name,publisher="https://ebible.org/details.php?id="+key,
            archiveSha256=archive,inputSha256=sha(raw),sha256=digest,verses=len(passages),**extra)
        put(DEST/(key+".json"),encode(passages))
    put(SOURCE/"passages.json",encode(editions))
    print(len(editions),"editions",len({item["language"] for item in editions.values()}),
          "language codes",sum(item["verses"] for item in editions.values()),"verse entries")


def offline(wanted,bibles):
    editions=read(SOURCE/"passages.json")
    approved=additional()
    require(set(editions)==set(EDITIONS)|set(approved),"Review approved text editions")
    require({f.stem for f in DEST.glob("*.json")}==editions.keys(),"Passage manifest mismatch")
    data={}
    meta={}
    for key,item in editions.items():
        lang=item["language"]
        credit={}
        if key in approved:
            kind=approved[key]["type"]
            credit={k:item[k] for k in ("notice","licenseUrl","licenseCode","copyright")}
            require(item["license"]==CC[kind] and item["archiveSha256"]==approved[key]["archiveSha256"]
                    and item["script"]==approved[key]["script"]
                    and credit["licenseUrl"]=="https://creativecommons.org/licenses/"+kind+"/4.0/"
                    and credit["licenseCode"]=="CC "+kind.upper()+" 4.0" and credit["notice"] and
                    item["noticeSha256"]==sha(encode({**credit,**({"skippedLines":item["skippedLines"]} if item.get("skippedLines") else {})})),key)
        else:
            require(item["license"]=="Public Domain",key)
        require(item["url"]==BASE+key+"_vpl.zip" and
                item["publisher"]=="https://ebible.org/details.php?id="+key and
                key in {r[0] for r in bibles["web"].get(lang,[])},key)
        raw=(DEST/(key+".json")).read_bytes()
        entries=json.loads(raw)
        require(sha(raw)==item["sha256"] and len(entries)==item["verses"] and
                entries.keys()<=wanted and entries,f"Verify scripture data for {key}")
        require(all(isinstance(v,str) and v.strip() and not re.search(r"[\x00-\x1f\x7f-\x9f\ue000-\uf8ff\ufffd]",v)
                    for v in entries.values()),f"Bad text in {key}")
        data[key]=entries
        meta[key]={tag:item[tag] for tag in ("language","title","rtl","script","verses","date")}
        require(item["script"] in SCRIPT_CODES,key)
        meta[key].update(credit,writing=SCRIPT_CODES[item["script"]])
    return meta,data


if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("archive_directory",type=Path)
    ap.add_argument("translations_csv",type=Path)
    ap.add_argument("--check",action="store_true")
    args=ap.parse_args()
    import_files(args.archive_directory,args.translations_csv,args.check)
