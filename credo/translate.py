"""Check an editor's portable Credo corrections. Nothing changes without --apply.

    python credo/translate.py Credo-fr-proposal.json
    python credo/translate.py Credo-fr-proposal.json --apply

The browser can create proposals in any edition. New editions use --new and
the language details in TRANSLATING.md. This program never runs a translator.
"""
from __future__ import annotations
import argparse
import json
import os
from pathlib import Path
import re
import sys
import tempfile
import unicodedata
import build
import corpus
import library
import volume_refs
from corpus import require, read

BASE = {"zh-Hans", "zh-Hant", "en"}
TAG = re.compile(r"[a-z]{2,3}(?:-[A-Z][a-z]{3})?(?:-[A-Z]{2})?")
UNSAFE = re.compile(r"[<>{}\ufffd\u202a-\u202e\u2066-\u2069]|(?:https?|file|javascript|data):|www\.", re.I)
RTL = set("Adlm Arab Armi Avst Chrs Cprt Elym Hatr Hebr Hung Khar Lydi Mand Mani Mend Merc Mero Narb Nbat Nkoo Orkh Palm Phli Phlp Phnx Prti Rohg Samr Sarb Sogd Sogo Syrc Thaa Yezi".split())


def unique(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, "Duplicate field in JSON")
        result[key] = value
    return result


def safe_string(s, limit=2400):
    return (isinstance(s,str) and 0 < len(s) <= limit and s.strip() == s
            and not UNSAFE.search(s) and not any(unicodedata.category(c) in ('Cc','Cs','Co','Cn','Zp','Zl') for c in s))


def parse(path):
    require(path.stat().st_size <= 24*1024*1024, "File exceeds 24 MiB")
    obj = json.loads(path.read_text(encoding="utf-8-sig"), object_pairs_hook=unique)
    require(isinstance(obj,dict) and set(obj) == {"schema","lang","changes"} and
            obj["schema"] == "credo-proposal-1", "Wrong proposal format")
    code = obj["lang"]
    require(isinstance(code,str) and TAG.fullmatch(code) and
            code.lower() not in {"aux","prn","nul","con"}, "Check the language tag")
    return code, obj["changes"]


def compare(rows, en, zh, local):
    require(isinstance(rows,list) and 0 < len(rows) <= len(en), "Expected a non-empty changes list")
    changes = {}
    for row in rows:
        require(isinstance(row,dict) and set(row)=={"key","zh","en","prior","text"}, "Unexpected proposal fields")
        key = row["key"]
        require(isinstance(key,str) and key in en and key not in changes, "Duplicate or unknown entry")
        require(row["en"]==en[key] and row["zh"]==zh[key], f"{key} · source changed")
        require(row["prior"]==local.get(key,""), f"{key} · current translation changed")
        require(safe_string(row["text"],1699 if key.startswith("v.") else 2400),
                f"{key} · use one line of plain text")
        text = unicodedata.normalize("NFC",row["text"])
        require(text != row["prior"], f"{key} · no change")
        changes[key]=text
    return changes


def new_language(opt, code, bibles):
    require(opt.new, "New edition. Check the tag or add --new and language details.")
    require(all(safe_string(v,120) for v in (opt.native,opt.english,opt.chinese or opt.english)),
            "Please supply --native and --english")
    require(re.fullmatch(r"[a-z]{3}", opt.iso or ""), "Expected --iso, e.g. fra")
    require(re.fullmatch(r"[A-Z][a-z]{3}",opt.script or ""), "Expected --script, e.g. Latn")
    require(len(code.split('-')[0])!=3 or code.split('-')[0]==opt.iso, "Tag and ISO code disagree")
    if '-' in code and len(code.split('-')[1])==4:
        require(opt.script==code.split('-')[1], "Tag and script disagree")
    return {
        "id":code, "iso":opt.iso, "native":opt.native, "en":opt.english, "zh":opt.chinese or opt.english,
        "script":opt.script, "rtl":opt.rtl or opt.script in RTL, "aliases":[opt.iso],
        "web":opt.iso if opt.iso in bibles["web"] else "",
        "titles":opt.iso if opt.iso in bibles["titles"] else "",
        "link":opt.iso if opt.iso in bibles["directory"] else "", "method":"assisted"
    }


def save(path, value, previous):
    body=(json.dumps(value,ensure_ascii=False,indent=2)+"\n").encode("utf-8")
    require(not path.is_symlink(), "Expected a normal file")
    with tempfile.NamedTemporaryFile(dir=path.parent,prefix=".credo-",suffix=".part",delete=False) as f:
        tmp=Path(f.name)
        f.write(body)
    try:
        require(read(tmp)==value, "Temporary output failed validation")
        require((path.read_bytes() if path.exists() else None)==previous, f"{path.name} changed during review")
        os.replace(tmp,path)
        return body
    finally:
        tmp.unlink(missing_ok=True)


def save_all(files):
    """Prepare all data before writing and restore our own changes on failure."""
    written=[]
    try:
        for path,value,prior in files:
            result=save(path,value,prior)
            written.append((path,prior,result))
    except BaseException:
        for path,prior,result in reversed(written):
            # Never discard concurrent edits made by another contributor.
            if not path.is_file() or path.read_bytes()!=result: continue
            if prior is None:path.unlink()
            else:
                with tempfile.NamedTemporaryFile(dir=path.parent,prefix=".credo-",suffix=".part",delete=False) as f:
                    tmp=Path(f.name)
                    f.write(prior)
                try:
                    if path.read_bytes()==result:os.replace(tmp,path)
                finally:tmp.unlink(missing_ok=True)
        raise


def apply(opt):
    code,rows = parse(opt.file)
    en,zh,_,_=corpus.build()
    registry=build.SOURCE/"languages.json"
    prior=registry.read_bytes()
    meta=json.loads(prior)
    dest=build.LOCALES/(code+".json")
    bibles=read(build.SOURCE/"bibles.json")
    if code in meta:
        require(not opt.new, "Edition already exists")
        require(not any([opt.native,opt.english,opt.chinese,opt.iso,opt.script,opt.rtl]), "Metadata flags require --new")
        original = None if code in build.CANONICAL else dest.read_bytes()
        local = en if code=="en" else zh if code=="zh-Hans" else json.loads(original)
        target = dict(meta[code],method="assisted")
    else:
        require(not dest.exists(), "Unregistered locale file already exists")
        local,original = {},None
        target = new_language(opt,code,bibles)
    require(isinstance(rows,list),"Expected a list of changes")
    book_dest=library.FOLDER/(code+".json")
    book_original=None
    book_local={}
    if any(isinstance(row,dict) and str(row.get("key","")).startswith("v.") for row in rows):
        book_zh=library.textual(library.collect()[1])
        book_en=read(library.FOLDER/"en.json")
        require(book_en.keys()==book_zh.keys(),"Check volume source keys")
        if book_dest.exists():
            require(code in meta,"Unregistered volume file already exists")
            book_original=book_dest.read_bytes()
            book_local=json.loads(book_original)
        if code=="zh-Hans":book_local=book_zh
        refs={k:volume_refs.addresses(s) for k,s in book_zh.items()}
    else:
        book_en,book_zh={},{}
    def combine(study,book):
        return {**study,**{"v."+k:v for k,v in book.items()}}
    full_en,full_zh,before=combine(en,book_en),combine(zh,book_zh),combine(local,book_local)
    corrections=compare(rows,full_en,full_zh,before)
    reading={k[2:]:s for k,s in corrections.items() if k.startswith("v.")}
    study={k:s for k,s in corrections.items() if not k.startswith("v.")}
    if reading:
        volume_refs.check_parallel(code,reading,volume_refs.parallel_checks(book_zh,refs))
        volume_refs.check_number_contexts(code,reading,volume_refs.number_contexts(book_zh),target,bibles)
        volume_refs.check_large_numbers(code,reading,volume_refs.large_numbers(book_zh))
        if code=="en":volume_refs.check_english(reading,refs,bibles)
    updated={k:corrections.get(k,local.get(k)) for k in en if k in corrections or k in local}
    require(updated,"Provide at least one study entry for a new edition")
    build.validate_locale(code,target,updated,en,False,bibles)
    for key,s in corrections.items():
        print(f"\n{code} · {key}\n  中文  {full_zh[key]}\n  EN    {full_en[key]}\n  −     {before.get(key,'')}\n  +     {s}")
    print(f"\n{len(study)} study changes · {len(reading)} book changes · {len(updated)}/{len(en)} study entries")
    if not opt.apply:
        print("Preview only. No files changed.")
        return
    require(code not in BASE or code=="en" and not study,
            "Base edition. Review the source TSV or script conversion outside this tool.")
    files=[]
    if study:files.append((dest,updated,original))
    if reading:files.append((book_dest,{**book_local,**reading},book_original))
    if code not in BASE and meta.get(code)!=target:
        meta[code]=target
        files.append((registry,meta,prior))
    save_all(files)
    print(f"Updated {code}. Next run python credo/build.py and review the result.")


def cli():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file",type=Path)
    parser.add_argument("--apply",action="store_true",help="Write checked suggestions after editorial approval")
    parser.add_argument("--new",action="store_true",help="Register a language that does not yet have an edition")
    for flag in ("native","english","chinese","iso","script"):
        parser.add_argument("--"+flag,help="New edition only")
    parser.add_argument("--rtl",action="store_true",help="Use right-to-left layout for a new edition")
    try:
        apply(parser.parse_args())
    except (OSError,ValueError,TypeError,RecursionError) as exc:
        parser.error(str(exc))


if __name__=="__main__":
    if hasattr(sys.stdout,"reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    cli()
