"""Reconcile three encodings of the same public-domain Chinese edition, offline."""
from __future__ import annotations

import collections
import hashlib
import json
import re
import xml.etree.ElementTree as ET
from pathlib import Path
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"
ARCHIVES = {
    "vpl": "6283137b11bd8181b56f36be2ebd39bbd99102809ef2e0cc74c3d6af954f2265",
    "usfm": "cfb125d2d9de4bde3d5b9f1ca5f3f5f703a091e1b1cf67279399ea26d4d36214",
}
VPL_NAMES = dict(zip("SOL EZE JOE NAH MAR JOH PHI JAM 1JO 2JO 3JO".split(),
                     "SNG EZK JOL NAM MRK JHN PHP JAS 1JN 2JN 3JN".split()))
REFERENCE = re.compile(r'([0-9A-Z]{3}) (\d+):(\d+)(?:-(\d+))?$')


def ensure(test, msg):
    if not test:
        raise ValueError(msg)


def archive(kind):
    p = DATA / f"cmn-cu89s_{kind}.zip"
    ensure(hashlib.sha256(p.read_bytes()).hexdigest() == ARCHIVES[kind], f"Source digest mismatch: {kind}")
    return ZipFile(p)


def bare(s):
    return re.sub(r"[\[\]\s]", "", s)


def clean(s):
    return re.sub(r"\\\+?[a-z0-9]+\*? ?", "", s).strip()


def read_usfm():
    headings = {}
    texts = {}
    notes = collections.defaultdict(list)
    waiting = ""
    with archive("usfm") as z:
        for name in z.namelist():
            if not name.endswith(".usfm"):
                continue
            source = z.read(name).decode("utf-8-sig")
            book = re.match(r"\\id (\w+)", source).group(1)
            headings[book] = re.search(r"\\toc1 ([^\r\n]+)", source).group(1).strip()
            here = None
            chapter = None
            usfm_lines = source.splitlines()
            for ix, line in enumerate(usfm_lines):
                line = line.strip()
                if not line:
                    continue
                if line.startswith("\\c "):
                    chapter = int(line.split()[1])
                    here = None
                    waiting = ""
                    continue
                if chapter is None:
                    continue
                if line.startswith("\\d "):
                    waiting = line[3:]
                    continue
                if line.startswith("\\v "):
                    m = re.match(r"\\v (\d+(?:-\d+)?)\s*(.*)", line)
                    label, line = m.groups()
                    here = f"{book} {chapter}:{label}"
                    ensure(here not in texts, f"Repeated USFM row {here}")
                    texts[here] = ""
                    line = waiting + line
                    waiting = ""
                elif line.startswith("\\sp ") and not usfm_lines[ix+1].strip().startswith("\\q1 "):
                    continue
                elif re.match(r"\\(?:ms1|r|s2)\b", line):
                    continue
                elif here is None:
                    continue
                for note in re.findall(r"\\f (.*?)\\f\*", line):
                    notes[here].append(clean(re.sub(r"^.*?\\ft ", "", note)))
                line = re.sub(r"\\f .*?\\f\*", "", line)
                texts[here] += clean(line)
    return headings, texts, notes


def addresses(ref):
    match = REFERENCE.fullmatch(ref)
    ensure(match, f"Bad reference {ref!r}")
    b, c, a, z = match.groups()
    ensure(int(a) <= int(z or a), f"Descending range {ref}")
    return [f"{b} {c}:{i}" for i in range(int(a), int(z or a)+1)]


def read_corpus():
    names, usfm, notes = read_usfm()
    with archive("vpl") as z:
        xml = ET.fromstring(z.read("cmn-cu89s_vpl.xml"))
        lines = z.read("cmn-cu89s_vpl.txt").decode("utf-8-sig").splitlines()
    rows = {}
    resolve = {}
    chapter_numbers = collections.defaultdict(list)
    merged = []
    diffs = []
    for x, line in zip(xml, lines, strict=True):
        b, c, v = (x.attrib[t] for t in ("b","c","v"))
        ref = f"{b} {c}:{v}"
        txt_book, txt_id, value = line.split(" ", 2)
        ensure(VPL_NAMES.get(txt_book, txt_book) == b, ref)
        ensure(txt_id == f"{c}:{v.split('-')[0]}", ref)
        ensure(bare(x.text) == bare(value), ref)
        ensure(ref in usfm, ref)
        if bare(usfm[ref]) != bare(value):
            diffs.append((ref, usfm[ref], value))
        ensure(ref not in rows, ref)
        rows[ref] = value
        if "-" in v:
            merged.append(ref)
        for key in addresses(ref):
            ensure(key not in resolve, f"Duplicate verse {key}")
            resolve[key] = ref
            chapter_numbers[f"{b} {c}"].append(int(key.split(":")[1]))
    ensure(list(usfm) == list(rows), "USFM and XML order differ")
    gaps = {}
    for ch, nums in chapter_numbers.items():
        ensure(nums == sorted(nums), ch)
        for missing in sorted(set(range(1, max(nums)+1)).difference(nums)):
            key = f"{ch}:{missing}"
            previous = resolve[f"{ch}:{missing-1}"]
            note = " ".join(notes[previous])
            gaps[key] = [previous, note]
    audit = dict(books=len(names), chapters=len(chapter_numbers), records=len(rows),
                 addresses=len(resolve), merged=len(merged), gaps=len(gaps),
                 notes=sum(map(len,notes.values())), different=len(diffs))
    return dict(books=names, rows=rows, by_id=resolve, notes=dict(notes),
                merged=merged, gaps=gaps, audit=audit, differences=diffs)


def cite(corpus, ref):
    keys = addresses(ref)
    ensure(all(k in corpus["by_id"] for k in keys), f"Not in the main text: {ref}")
    ids = list(dict.fromkeys(corpus["by_id"][k] for k in keys))
    return [(k, corpus["rows"][k]) for k in ids]


def outputs(corpus):
    check = corpus["audit"]
    ensure([check[k] for k in ("books","chapters","records","addresses","merged","gaps")]
           == [66,1189,31021,31092,70,11], "Unexpected text inventory")
    ensure(not corpus["differences"], "USFM versus VPL text mismatch")
    for ref, (prev, note) in corpus["gaps"].items():
        ensure(ref.split(":")[1] in note, f"No note for {ref} following {prev}")
    lines = ["经节\t卷名\t正文\t译本脚注"]
    for ref, value in corpus["rows"].items():
        row = [ref, corpus["books"][ref.split()[0]], value, " | ".join(corpus["notes"].get(ref, []))]
        ensure(not any("\t" in c or "\n" in c for c in row), ref)
        lines.append("\t".join(row))
    tsv = "\ufeff"+"\n".join(lines)+"\n"
    summary = {k: corpus[k] for k in ("audit","books","merged","gaps")}
    summary["sha256"] = ARCHIVES
    return {"经文索引.tsv":tsv, "文本核对.json":json.dumps(summary,ensure_ascii=False,indent=2)+"\n"}


def export(corpus):
    for name,content in outputs(corpus).items():
        (DATA/name).write_text(content,encoding="utf8",newline="\n")


if __name__ == "__main__":
    data = read_corpus()
    print(data["audit"])
    for x in data["differences"][:6]:
        print(x)
    for gap, (_, note) in data["gaps"].items():
        print(gap, note[:40])
    export(data)
