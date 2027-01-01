"""Build a separate noncommercial edition of the five illustrated studies.

This optional build uses local eBible VPL downloads, never fetches a text and
does not modify the ordinary reader, its redistributable archive or its data.
Only exact readings for the five pictures are used. A conflicting or missing
notice, an unknown script or an unavailable reference is not filled by MT.

python credo/supplement.py PATH_TO_ARCHIVES PATH_TO_translations.csv
"""
from __future__ import annotations
import argparse
import csv
import io
import json
from pathlib import Path
import re
from zipfile import ZipFile, BadZipFile
from collections import Counter

import build
import corpus
import scripture as sc
import together
from corpus import ROOT, SOURCE, require, read

OUT=ROOT/"output"
NAME="Credo-Together-NC"
EDITION=OUT/(NAME+".html")
REPORT=OUT/(NAME+".sources.json")
# A selection or one OT book may be all that is published. Keep the
# lesson's primary reference visible even when only a related passage
# is available to read. The last one is a closing reflection on trust.
ADDITIONAL=(("JON 3:10",), ("MRK 16:5-6",), (), (), ("ACT 1:9-11","PRO 3:5"))
READINGS=tuple(a+b for a,b in zip(build.PICTURE_READINGS,ADDITIONAL,strict=True))
UNREADABLE=re.compile(r"[\x00-\x1f\x7f-\x9f\ue000-\uf8ff\ufffd]")
TERMS="Creative Commons Attribution Non-Commercial No Derivatives"
WRITING={
    "Latin":"Latn", "Latin (Roman) with Papua New Guinea enhancements":"Latn",
    "Arabic":"Arab","Syriac":"Syrc","Tibetan":"Tibt","Tifenagh":"Tfng",
    "Ethiopic (Geʻez)":"Ethi","Ethiopic":"Ethi","Devanagari":"Deva",
    "Devanagari (Nagari)":"Deva","Hindi":"Deva","Thai":"Thai","Limbu":"Limb"
}
ALPHABET={
    "Latn":r"[A-Za-zÀ-ʯḀ-ỿ꜀-ꟿ]", "Arab":r"[\u0600-\u06ff\u0750-\u077f\u08a0-\u08ff]",
    "Grek":r"[\u0370-\u03ff\u1f00-\u1fff]", "Cyrl":r"[\u0400-\u052f]",
    "Syrc":r"[\u0700-\u074f\u0860-\u086f]","Tibt":r"[\u0f00-\u0fff]",
    "Tfng":r"[\u2d30-\u2d7f]","Ethi":r"[\u1200-\u139f\u2d80-\u2ddf\uab00-\uab2f]",
    "Deva":r"[\u0900-\u097f]","Thai":r"[\u0e00-\u0e7f]","Limb":r"[\u1900-\u194f]"
}


def credit(row,about):
    require("<hr />" in about,"notice")
    notice=about.split("<hr />",1)[1]
    head,sep,rules=notice.rpartition("This translation is made available to you under the terms of the")
    require(sep and row["Copyright"].strip(),"attribution")
    flat=" ".join(rules.split())
    require("creativecommons.org/licenses/by-nc-nd/4.0/" in flat
            and "or extracts from it in any format" in flat
            and "include the above copyright and source information" in flat
            and "do not sell this work for a profit" in flat
            and "do not change any of the words or punctuation" in flat,"terms")
    references=set(re.findall(r'creativecommons\.org/licenses/([a-z-]+/[\d.]+)',notice,re.I))
    require(references<={"by-nc-nd/3.0","by-nc-nd/4.0"},"different terms")
    # A number of Wycliffe editions include a translator's older notice
    # as well as the publisher's. Keep both, and check the permission to
    # quote excerpts in the older notice when it is present.
    if "by-nc-nd/3.0" in references:
        previous=" ".join(head.split()).lower()
        require("extract portions or quotations" in previous and "punctuation" in previous,"additional notice")
    require(not re.search(r"\b(may not be reproduced|no part|not for distribution|permission must be obtained)\b",notice,re.I),
            "restricted notice")
    formatted=sc.Credits()
    formatted.feed(head)
    formatted.close()
    text=formatted.plain()
    require(re.search("copyright|©",text,re.I) and not re.search(r"[\x00-\x09\x0b-\x1f\x7f-\x9f\ue000-\uf8ff\ufffd]",text),"credits")
    return dict(copyright=row["Copyright"],notice=text,
                licenseUrl="https://creativecommons.org/licenses/by-nc-nd/4.0/",
                licenseCode="CC BY-NC-ND 4.0"),sorted(references)


def snapshot(catalog):
    snap=read(SOURCE/"bible-sources.json")["snapshots"][sc.BASE+"translations.csv"]
    raw=catalog.read_bytes()
    require(sc.sha(raw)==snap,"Unexpected source catalogue")
    return {r["translationId"]:r for r in csv.DictReader(io.StringIO(raw.decode("utf-8-sig")))
            if r["license"]==TERMS and r["downloadable"]=="True" and r["Redistributable"]=="True"
            and r["homeDomain"] in ("ebible.org","png.bible") and int(r["OTverses"])+int(r["NTverses"])}


def read_one(path,row,wanted,web):
    key=row["translationId"]
    code=row["languageCode"]
    require(key in {v[0] for v in web.get(code,[])},"directory")
    with ZipFile(path) as z:
        require(sum(e.file_size for e in z.infolist())<95_000_000,"size")
        about=z.read(key+"_about.htm").decode("utf-8-sig")
        info,licenses=credit(row,about)
        raw=z.read(key+"_vpl.txt")
    rows=sc.extract(raw,wanted,[])
    unreadable=sorted(ref for ref,line in rows.items() if UNREADABLE.search(line))
    for ref in unreadable:
        del rows[ref]
    refs=[]
    kept={}
    for group in READINGS:
        ref=next((r for r in group if set(corpus.expand(r))<=rows.keys()),"")
        refs.append(ref)
        if ref:
            for address in corpus.expand(ref):
                text=rows[address]
                require(not UNREADABLE.search(text),"character")
                kept[address]=text
    require(kept,"no reading")
    writing=WRITING.get(row["script"])
    sample=" ".join(kept.values())
    chars=[c for c in sample if c.isalpha()]
    known=sorted(((len(re.findall(pat,sample)),s) for s,pat in ALPHABET.items()),reverse=True)
    count,actual=known[0]
    if writing!=actual:
        # The catalogue labels the Limbu-script NT as Devanagari.
        require((writing=="Latn" or (key=="lifNT" and actual=="Limb"))
                and count>max(45,.8*len(chars)),"script")
        writing=actual
    require(len(chars)>8 and count>.63*len(chars),"script")
    rtl=writing in ("Arab","Syrc")
    require(rtl==(row["textDirection"]=="rtl"),"direction")
    info.update(language=code,title=row["title"],writing=writing,rtl=rtl,picture=refs,date=row["UpdateDate"])
    audit=dict(language=code,title=row["title"],references=refs,licenses=licenses,writing=writing,
               omittedUnreadable=unreadable,
               publisher="https://ebible.org/details.php?id="+key,archive=sc.BASE+path.name,
               archiveSha256=sc.sha(path.read_bytes()),vplSha256=sc.sha(raw),
               noticeSha256=sc.sha(sc.encode(info)),selectionSha256=sc.sha(sc.encode(kept)))
    return (info,kept),audit


def selected(directory,catalog,bibles):
    candidates=snapshot(catalog)
    wanted={verse for g in READINGS for r in g for verse in corpus.expand(r)}
    extra={}
    audits={}
    omitted={}
    for key,row in sorted(candidates.items()):
        require(re.fullmatch(r"[a-zA-Z0-9_-]+",key) and key not in bibles["offline"],key)
        path=directory/(key+"_vpl.zip")
        if not path.exists():
            omitted[key]="unavailable"
            continue
        try:
            pair,audit=read_one(path,row,wanted,bibles["web"])
        except (ValueError,KeyError,BadZipFile) as err:
            omitted[key]=str(err)[:90]
            continue
        extra[key]=pair
        audits[key]=audit
    print("Supplement",len(extra),"included",len(omitted),"omitted",Counter(omitted.values()).most_common(8),flush=True)
    return extra,audits,omitted


def make(directory,catalog,check=False):
    data,bibles,public,locale,scope=build.entries()
    extra,audits,omitted=selected(directory,catalog,bibles)
    require(extra,"No additional Scripture readings")
    data["pictureReadings"]=READINGS
    book=together.payload(data,bibles,public,locale,extra=extra)
    result=together.html(book).encode("utf8")
    record=dict(publication=NAME,noncommercial=True,notice="Separate noncommercial edition. Unmodified excerpts. Credits with each reading.",
                license="https://creativecommons.org/licenses/by-nc-nd/4.0/",
                ordinarySources="credo/source/passages.json",sourceCatalogSha256=sc.sha(catalog.read_bytes()),
                htmlSha256=sc.sha(result),sizeBytes=len(result),counts=together.metrics(book),additions=audits,omitted=omitted)
    manifest=(json.dumps(record,ensure_ascii=False,indent=2)+"\n").encode("utf8")
    if check:
        require(EDITION.read_bytes()==result and REPORT.read_bytes()==manifest,"Supplement is stale")
    else:
        OUT.mkdir(exist_ok=True)
        EDITION.write_bytes(result)
        REPORT.write_bytes(manifest)
    print(EDITION.name,len(result),record["counts"])


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory",type=Path)
    parser.add_argument("catalog",type=Path)
    parser.add_argument("--check",action="store_true")
    opt=parser.parse_args()
    make(opt.directory,opt.catalog,opt.check)
