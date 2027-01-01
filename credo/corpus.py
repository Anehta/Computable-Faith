"""Read the original edition and create the two aligned reading texts.

No re-numbering or translation of Lean identifiers, truth values or Bible references.
Python 3.10+, standard library only. Paths are relative to this file.
"""
from __future__ import annotations

import csv
import json
import re
import sys
from collections import Counter
from itertools import product
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
SOURCE = HERE / "source"
EDITION = ROOT / "公理定本144"
FROZEN = ROOT / "data" / "经文命题.json"
SECTIONS = ("guide", "ui", "more", "extras", "books")
BOOKS = dict(zip(
    "加 可 启 太 帖前 弗 彼前 彼后 徒 提前 来 林前 约 罗 西 诗 路".split(),
    "GAL MRK REV MAT 1TH EPH 1PE 2PE ACT 1TI HEB 1CO JHN ROM COL PSA LUK".split(), strict=True))
SIGNS = {"&": "∧", "+": "∨", ">": "→"}
KIND = {"经": "record", "释": "interpret", "信": "belief", "例": "scene", "规": "law"}
TOPICS = {"经文记录": "record", "解释判断": "interpret", "信仰前提": "belief",
          "一般原则": "law", "存在": "foundation", "应许": "textual"}
BLOCKS = dict(zip("BCFHGRSL", ("throne", "threeOffices", "block3", "signs", "meeting", "change", "family", "service"), strict=True))
LINKS = {
    "guide": "我们的形式化系统.html",
    "legacy": "五册导读.md",
    "original": "公理定本144/144条公理定本.html",
    "study": "公理定本144/README.md",
    "progress": "公理定本144/研究进度.md",
    "pdf": "output/pdf/144条公理与49项结论.pdf",
    "source": "公理定本144/Edition144.lean",
    "paths": "公理定本144/Paths144.lean",
    "same": "公理定本144/ByTopic144.lean",
    "proof": "公理定本144/proof.log",
    "verify": "公理定本144/audit.py",
    "csvP": "公理定本144/公理清单_144条.csv",
    "csvQ": "公理定本144/结论清单_49项.csv",
    "csvX": "公理定本144/新增依赖_22条.csv",
    "one": "开始阅读.html",
    "two": "从存在出发/开始阅读.html",
    "three": "存在的内在结构/开始阅读.html",
    "four": "少量公理与教义/开始阅读.html",
    "five": "认出基督/开始阅读.html",
    "desk": "认出基督/研究台.html",
    "technical": "credo/README.md",
    "translate": "credo/TRANSLATING.md",
    "readme": "README.md",
    "languages": "LANGUAGES.md",
    "test": "credo/verification.json"
}
for i, title in enumerate(("从我到邻舍", "从存在到基督", "存在的内在结构", "少量公理与教义", "认出基督"), 1):
    LINKS[f"pdf{i}"] = f"output/pdf/{title}.pdf"


def require(value, msg):
    if not value:
        raise ValueError(msg)


def read(path: Path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def rows(name):
    with (SOURCE / f"{name}.tsv").open(encoding="utf-8", newline="") as f:
        return [r for r in csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE) if r]


def canon():
    # Import the edition's own cross-checks. Never regenerate the frozen exports here.
    sys.path.insert(0, str(EDITION))
    try:
        import records
        tables = records.join((EDITION / "proof.log").read_text(encoding="utf-8"))
        for table, path in zip(tables[1:], (records.INPUT, records.OUT, records.CROSS, records.VERSE), strict=True):
            require(table == records.read_csv(path), f"Mismatch with original table {path}")
        return tables, records.code
    finally:
        sys.path.pop(0)


def reference(text):
    out = []
    book = chapter = None
    for ref in re.split("[、，]", text.replace("–", "-").strip()):
        if not ref:
            continue
        if ":" in ref:
            name, chapter, verse = re.fullmatch(r"(\S+)\s*(\d+):(\d+(?:-\d+)?)", ref).groups()
            book = BOOKS[name]
        else:
            require(book and re.fullmatch(r"\d+(?:-\d+)?", ref), ref)
            verse = ref
        out.append(f"{book} {chapter}:{verse}")
    return out


def expand(ref):
    match = re.fullmatch(r"([1-3A-Z][A-Z0-9]{2}) (\d+):(\d+)(?:-(\d+))?", ref)
    require(match, f"Unrecognized reference {ref}")
    book, ch, first, last = match.groups()
    require(int(first) <= int(last or first), ref)
    return [f"{book} {ch}:{n}" for n in range(int(first), int(last or first) + 1)]


def logic(expr, variables):
    if isinstance(expr, int):
        return variables[expr]
    op, *args = expr
    x = logic(args[0], variables)
    if op == "!":
        return not x
    y = logic(args[1], variables)
    return {"&": x and y, "+": x or y, ">": not x or y}[op]


def formula(expr):
    if isinstance(expr, int):
        return chr(65 + expr)
    op, *args = expr
    if op == "!":
        return "¬" + formula(args[0])
    return f"({formula(args[0])} {SIGNS[op]} {formula(args[1])})"


def check_case(entry):
    kind = entry["id"]
    ps = entry["premises"]
    require(formula(entry["goal"]) == entry["formula"], f"Goal {kind}")
    require(all(formula(r["expr"]) == r["formula"] for r in ps), f"Formula {kind}")
    require(1 <= len(entry["labels"]) <= 6, kind)
    situations = list(product([False, True], repeat=len(entry["labels"])))
    ok = [v for v in situations if all(logic(p["expr"], v) for p in ps)]
    yes = [v for v in ok if logic(entry["goal"], v)]
    require((len(ok), len(yes)) == (entry["satisfying"], entry["supports"]), f"Truth table {kind}")
    require(tuple(entry["witness"]) in yes, f"Witness {kind}")
    require((entry["status"] == "P") == (len(yes) == len(ok)), f"Status {kind}")
    if entry["counter"] is not None:
        require(tuple(entry["counter"]) in set(ok).difference(yes), f"Counterexample {kind}")
    else:
        require(entry["status"] == "P", f"No counterexample for open question {kind}")


def build():
    (g, inputs, questions, cross, bible_rows), code = canon()
    en, zh, scope = {}, {}, {}

    def add(key, english, chinese, part):
        require(key not in en, f"Duplicate key {key}")
        require(bool(english.strip()) and bool(chinese.strip()), f"Empty {key}")
        require("\n" not in english + chinese and "<script" not in english + chinese, key)
        en[key], zh[key], scope[key] = english.strip(), chinese.strip(), part

    for section in SECTIONS:
        for k, e, z in rows(section):
            add(k, e, z, section)
    ps, qs, cs = [], [], []
    refs = set()
    for raw, (ident, short, *note) in zip(inputs, rows("premises"), strict=True):
        position = int(raw["定本内序"])
        require(raw["编号"] == ident == code(g["ledger"][position - 1]), ident)
        require((position > 122) == (len(ps) >= 122), f"Original/new partition {ident}")
        add("p" + ident, short, raw["中文前提"], "premises")
        require(len(note) == int(bool(raw["备注"])), f"Premise note {ident}")
        if note:
            add("n" + ident, note[0], raw["备注"], "premises")
        rr = reference(raw["经文线索"])
        refs.update(rr)
        if len(ps) >= 122:
            # The frozen VPL archive calls John JOH and Mark MAR.
            actual = [j["经文键"].replace("JOH_", "JHN_").replace("MAR_", "MRK_").replace("_", " ")
                      for j in bible_rows if j["前提编号"] == ident]
            target = [v for item in rr for v in expand(item)]
            require(Counter(target) == Counter(actual), f"New references {ident}: {target} != {actual}")
        kind = TOPICS.get(raw["类别"], BLOCKS.get(ident[0]))
        require(kind in en, f"Premise category {ident}")
        ps.append(dict(id=ident, order=position, group=kind, refs=rr, formula=raw["形式表达或定义"], lean=raw["Lean 定位"]))
    for raw, (ident, short, statement, *note) in zip(questions, rows("conclusions"), strict=True):
        require(raw["题号"] == ident, f"Conclusion {ident}")
        add("q" + ident, short, raw["主题"], "conclusions")
        add("a" + ident, statement, raw["中文短释"] if note else raw["详细说明"], "conclusions")
        if note:
            require(len(note) == 1 and int(ident) >= 45, f"Extra note {ident}")
            add("r" + ident, note[0], raw["详细说明"], "conclusions")
        need = [code(n) for n in g.get("need" + ident, [])]
        require(len(need) == int(raw["新增前提数"]), f"Additional inputs {ident}")
        recover = re.findall(r"\d+", raw["可由哪些结论推回"])
        require(bool(recover) == (raw["保留在46项中"] == "否"), ident)
        qs.append(dict(id=ident, need=need, recover=recover, lean=raw["Lean目标"]))
    require(len(ps) == 144 and len(qs) == 49 and len(cross) == 22 and len(bible_rows) == 56, "Edition size")
    groups = {}
    for raw, fields, notes in zip(read(FROZEN), rows("cases"), rows("notes"), strict=True):
        check_case(raw)
        ident, title, result, limit, *labels = fields
        require(ident == raw["id"] == notes[0], f"Question {ident}")
        add("c" + ident, title, raw["title"], "cases")
        add("d" + ident, result, raw["result"], "cases")
        add("s" + ident, limit, raw["scope"], "cases")
        gkey = groups.setdefault(ident[0], "reading" + str(len(groups) + 1))
        require(raw["group"] == zh[gkey], gkey)
        for i, (text, original) in enumerate(zip(labels, raw["labels"], strict=True)):
            add(f"t{ident}{i}", text, original, "cases")
        given = []
        for i, (text, x) in enumerate(zip(notes[1:], raw["premises"], strict=True)):
            add(f"u{ident}{i}", text, x["note"], "notes")
            given.append(dict(kind=KIND[x["kind"]], refs=x["refs"], expr=x["expr"]))
            refs.update(x["refs"])
        refs.update(raw["compare"])
        cs.append(dict(id=ident, group=gkey, compare=raw["compare"], goal=raw["goal"], size=len(labels),
                       ps=given, yes=raw["status"] == "P", source=raw["source"]))
    require(len(cs) == 265 and sum(c["yes"] for c in cs) == 231 and len(groups) == 19, "Question counts")
    require(sum(len(c["ps"]) for c in cs) == 605 and sum(c["size"] for c in cs) == 824, "Label counts")
    # Some editions combine verses into a single row, for example Luke 1:1–2.
    index = (ROOT / "data" / "经文索引.tsv").read_text("utf-8-sig").splitlines()[1:]
    indexed = {v for line in index for v in expand(line.split("\t")[0])}
    missing = {v for item in refs for v in expand(item)} - indexed
    require(not missing, f"Missing verses {missing}")
    routes = {k: [code(n) for n in g[k]] for k in ("signs", "simeon", "unique", "same")}
    alternatives = [[code(n) for n in ns] for k, ns in g.items() if k.startswith("route")]
    require(len(alternatives) == 8 and all(len(s) == 144 for s in alternatives), "Replacement lists")
    require(len(set(routes["simeon"]) & set(routes["signs"])) == 12, "Shared assumptions")
    require(len(set(routes["unique"]) | set(routes["simeon"])) == 24, "Available assumptions")
    data = dict(p=ps, q=qs, cases=cs, groups=groups, routes=routes, candidates=len(g["catalogue"]),
                variants=len(alternatives), stricter=sum("F09" in a for a in alternatives),
                old=len(ps) - len(cross), oldQ=sum(not q["need"] for q in qs), core=len(g["core"]),
                links=LINKS, refs=len(refs))
    return en, zh, scope, data


if __name__ == "__main__":
    english, chinese, sections, details = build()
    print(f"{len(english)} aligned text entries. {len(details['cases'])} Bible questions. "
          f"{len(details['p'])} assumptions. {len(details['q'])} conclusions. {details['refs']} references.")
    print(dict(Counter(sections.values())))
