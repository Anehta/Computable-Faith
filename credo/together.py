"""Build the small standalone illustrated reader from the same studies as index.html.

The five pictures and questions are shared with the full reader. Bible excerpts
are separate records with their own credits. No machine translation of a verse
is used in this booklet. The HTML also works without DecompressionStream.
"""
from __future__ import annotations
from collections import Counter
from pathlib import Path
import re

import corpus
from corpus import HERE, ROOT, require

WEB = HERE/"web"
PATH = ROOT/"together.html"
KEYS = """
language readTogether volumes bookOne bookTwo bookThree bookFour bookFive book2 book3 book4 book5
languageOfBible languageOfGuide guideLanguage selectVersion findLang more close print download
next previous again offline study readChapter readEn sourceText scripture sourceBible empty
draft review group group1 group2 group3 group4 skip credits languageIndex noVerse faith limit
loveTitle loveRead loveCall loveStory loveChoice loveAsk lovePoint loveQuestion
dayOne dayTwo dayThree firstAccount secondAccount alive dead
book2a book2b book2c book2d tomb5 book3a book3b book3c book3d book4a book4b book4c book4d
reasonOne reasonTwo oneKing switchKings wordException wordRule wordChange wordBoth wordLimit
evidence1 evidence2 evidence3 evidence4 book5c book5d trueNow falseNow yesPlain noPlain
""".split()
BOOKS = ["bookOne","bookTwo","bookThree","bookFour","bookFive"]
# Group the text in reading order so a reviewer can start with a single lesson.
# Shared prompts are edited once. The remaining entries are navigation and notes.
LESSONS = [
    "bookOne loveTitle loveCall loveStory loveChoice loveAsk lovePoint loveQuestion group4 loveRead".split(),
    "bookTwo book2 book2a dayOne dayTwo dayThree firstAccount secondAccount alive dead book2b book2c book2d tomb5".split(),
    "bookThree book3 book3a book3b reasonOne reasonTwo trueNow falseNow oneKing switchKings book3c book3d".split(),
    "bookFour book4 book4a book4b wordException wordRule wordChange wordBoth book4c book4d wordLimit".split(),
    "bookFive book5 evidence1 evidence2 evidence3 evidence4 yesPlain noPlain book5c book5d".split(),
]


def readings(data,bibles,extra=None):
    result={}
    langs={}
    for tag in ["source", *bibles["offline"], *(extra or {})]:
        if tag=="source":
            item=dict(language="zho",title="简体中文",rtl=False,writing="Hans",
                      picture=[seq[0] for seq in data["pictureReadings"]])
            rows={key:pair[1] for key,pair in bibles["original"].items()}
        elif tag in bibles["offline"]:
            item=bibles["offline"][tag]
            rows=data["_passages"][tag]
        else:
            item,rows=extra[tag]
        require(re.fullmatch(r"[a-zA-Z0-9_-]+",tag) and tag not in result,tag)
        iso=item["language"]
        name=bibles["directory"].get(iso) or [bibles["other"].get(iso,iso)]*2
        edition=next((ed[:3] for ed in bibles["web"].get(iso,[]) if ed[0]==tag),None)
        selected=[]
        for i,ref in enumerate(item["picture"]):
            if not ref:
                selected.append(None)
                continue
            require(ref in data["pictureReadings"][i], ref)
            code=ref[:3]
            book=bibles["titles"].get(iso, [""]*66)[bibles["order"].index(code)] or code
            addresses=corpus.expand(ref)
            if tag=="source":
                require(all(bibles["original"][k][0]==k for k in addresses),ref)
            selected.append([ref,book,[rows[k] for k in addresses]])
        require(len(selected)==5,tag)
        if not any(selected):
            continue
        result[tag]={k:v for k,v in item.items() if k in
            ("language","title","writing","rtl","date","copyright","notice","licenseUrl","licenseCode")}
        result[tag].update(readings=selected,name=name,edition=edition)
        langs.setdefault(iso,[]).append(tag)
    for iso,tags in langs.items():
        tags.sort(key=lambda key:-sum(bool(r) for r in result[key]["readings"]))
    return result,langs


def payload(data,bibles,public,locale,extra=None):
    require(set(KEYS)<=locale["en"].keys(),set(KEYS)-locale["en"].keys())
    require(len(KEYS)==len(set(KEYS)),"Duplicate short reader keys")
    bible,langs=readings(data,bibles,extra)
    studies={}
    needed={ref[:3] for seq in data["pictureReadings"] for ref in seq}
    for label,meta in public.items():
        studies[label]={k:meta[k] for k in ("native","en","zh","iso","script","rtl","method","aliases")}
        if meta.get("parallelGuide"):
            studies[label]["parallelGuide"]=True
        studies[label]["text"]={k:locale[label][k] for k in KEYS if k in locale[label]}
        studies[label]["compare"]=locale[label].get("compare","")
        names=meta.get("bookLabels") or bibles["titles"].get(meta.get("titles"),[""]*66)
        studies[label]["bookNames"]={code:name for code,name in zip(bibles["order"],names,strict=True)
                                     if code in needed and name}
        key=next((meta[k] for k in ("web","iso","titles","link") if meta.get(k) in langs),None)
        choices=langs.get(key,[])
        matching=next((t for t in choices if bible[t]["writing"]==meta["script"]),None)
        studies[label]["pick"]="source" if label=="zh-Hans" else matching or next(iter(choices),"")
    return dict(versions=bible,guides=studies,order=bibles["order"],
                defaults=[[group[0]] for group in data["pictureReadings"]],
                credit=bibles["credit"],fonts=bibles["fontCredit"],
                first="",noncommercial=bool(extra),books=BOOKS)


def metrics(obj):
    versions=obj["versions"]
    return {"guides":len(obj["guides"]),"source":"zh-Hans",
            "additionalEditions":len(versions)-1,
            "additionalLanguages":len({v["language"] for k,v in versions.items() if k!="source"}),
            "readingsByBook":[sum(bool(v["readings"][i]) for v in versions.values()) for i in range(5)],
            "editionsByTerms":dict(Counter(v.get("licenseCode","PD") for k,v in versions.items() if k!="source"))}


def draft_template():
    """The full reader can make a local group copy from a reviewer's own edits.

    The template contains no Bible, guide data, user files or duplicated fonts.
    """
    def asset(name):
        return (WEB/name).read_text("utf-8").strip()
    script=asset("core.js")+"\n\n"+asset("together.js").replace(
        "/* CREDO_WIDGETS */",asset("widgets.js")).replace("/* CREDO_PICTURES */",asset("pictures.js"))
    start,tail=asset("together.html").split("@@STYLE@@")
    center,end=tail.split("@@BOOKLET@@")
    ordered=[key for group in LESSONS for key in group]
    require(set(ordered)<=set(KEYS) and len(ordered)==len(set(ordered)), "Check lesson glossary")
    return dict(groups=LESSONS+[[k for k in KEYS if k not in ordered]], css=asset("together.css"),
                start=start, center=center, end=end.replace("@@SCRIPT@@",script)+"\n")


def html(obj):
    import build
    shell=draft_template()
    styles="\n".join([(WEB/"reader.css").read_text("utf-8").strip(),shell["css"],*build.embedded_fonts()])
    out=shell["start"]+styles+shell["center"]+build.encode(obj)+shell["end"]
    require("@@" not in out and out.count("</script>")==2,"Check picture booklet template")
    return out
