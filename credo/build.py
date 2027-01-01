"""Build the offline reader, book packs, small group booklet and Markdown outlines.

python credo/build.py          refresh the reader and its navigation
python credo/build.py --check  compare against a fresh in-memory build
"""
from __future__ import annotations
import argparse
import base64
import csv
import gzip
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path

import corpus
import library
import reading
import scripture
import together
from corpus import ROOT, HERE, SOURCE, require, read
from reading import md

WEB = HERE / "web"
FONTS = HERE / "fonts"
LOCALES = HERE / "locales"
CANONICAL = {"en", "zh-Hans"}
TYPES = ("source", "editorial", "conversion", "machine", "assisted")
FRONT = "en zh-Hans zh-Hant es pt fr de it ru uk pl ko ja ar sw hi fil id vi ta tl he yo am zh yue".split()
SECTIONS = (*corpus.SECTIONS, "premises", "conclusions", "cases", "notes")
DATA_PATH = ROOT / "index.html"
BOOK_PACKS = HERE / "packs"
GUIDES = ROOT / "read"
INDEX = ROOT / "LANGUAGES.md"
SCRIPTURE = ROOT / "SCRIPTURE.md"
# Each row starts with the preferred reading for one illustrated lesson.
# Some editions contain only a few chapters. Always show the actual reference.
PICTURE_READINGS = (
    ("JHN 13:34", "1JN 3:17-18", "ROM 12:20", "PRO 25:21", "JAS 2:15-16", "LUK 10:36-37", "MAT 22:39", "MRK 12:31", "LEV 19:18", "1JN 4:11", "2JN 1:5-6", "MAT 5:42", "EPH 4:2", "ISA 58:7", "LUK 15:20", "NEH 5:10-11", "JHN 3:16"),
    ("1CO 15:3-4", "1CO 15:4", "JHN 20:1-2", "LUK 24:46", "JHN 20:8-9", "LUK 24:22-23", "ACT 2:32", "MRK 8:31", "MAT 16:21"),
    ("LUK 1:32-33", "2SA 7:16", "LUK 1:33", "2SA 7:12-13", "PSA 89:36-37", "PSA 132:11", "ACT 2:30", "ISA 9:7", "MAT 21:9", "MAT 2:2", "JHN 18:37", "RUT 4:17", "MRK 15:26"),
    ("JHN 1:3", "JHN 1:1", "JHN 1:14", "COL 1:16", "1CO 8:6", "GEN 1:1", "REV 4:11", "ISA 44:24", "ACT 7:49-50", "MRK 10:6", "MAT 19:4"),
    ("LUK 24:39", "JHN 1:32-34", "LUK 2:26", "JHN 1:34", "1CO 15:5", "ACT 2:32", "JHN 20:18", "JHN 19:35", "MAT 28:9", "MRK 14:55-56", "MAT 3:16", "2JN 1:7", "MRK 14:62", "LUK 2:11", "ACT 1:8", "JHN 14:3"),
)


def encode(value):
    return json.dumps(value, ensure_ascii=False, separators=(",", ":")).replace("<", "\\u003c").replace(">", "\\u003e")


def zipped(value):
    # bytes 4..7 are the date and byte 9 describes the platform. Fix both for reproducibility.
    buf = bytearray(gzip.compress(encode(value).encode("utf-8"), compresslevel=6, mtime=0))
    buf[9] = 255
    return base64.b64encode(buf).decode("ascii")


def title_order(code, meta):
    front = FRONT.index(code) if code in FRONT else len(FRONT)
    return (front, meta[code]["en"].casefold(), code)


def embedded_fonts():
    fonts=read(FONTS/"catalog.json")
    require({p.name for p in FONTS.glob("*.woff2")}==set(fonts),"Font index mismatch")
    for name,info in sorted(fonts.items()):
        require(re.fullmatch(r"[A-Za-z0-9-]+\.woff2",name),name)
        require(re.fullmatch(r"Credo [A-Za-z]+",info["family"]),name)
        require(re.fullmatch(r"U\+[A-F\d]+(?:-[A-F\d]+)?(?:,U\+[A-F\d]+(?:-[A-F\d]+)?)*",info["range"]),name)
        content=(FONTS/name).read_bytes()
        require(content.startswith(b"wOF2") and hashlib.sha256(content).hexdigest()==info["sha256"],name)
        yield ('@font-face{font-family:"'+info["family"]+'";font-style:normal;font-weight:400;'
               'font-display:swap;unicode-range:'+info['range']+';src:url(data:font/woff2;base64,'
               +base64.b64encode(content).decode("ascii")+") format('woff2')}")


def validate_locale(code, meta, local, en, english, bibles):
    require(re.fullmatch(r"[a-z]{2,3}(?:-[A-Z][a-z]{3})?(?:-[A-Z]{2})?", code), f"Locale ID {code}")
    require(meta["id"] == code and meta["method"] in TYPES, f"Method {code}")
    require(all(isinstance(meta[k], str) and meta[k].strip() for k in ("native", "en", "zh", "iso", "script")), code)
    for field, group in (("web", "web"), ("titles", "titles"), ("link", "directory")):
        require(not meta[field] or meta[field] in bibles[group], f"Bible {code} {field} {meta[field]}")
    if "bookLabels" in meta:
        # A guide may use a different script from the Bible directory. These
        # labels never select a Bible or change the book codes in a reference.
        labels = meta["bookLabels"]
        require(isinstance(labels, list) and len(labels) == len(bibles["order"]) and
                all(isinstance(t, str) and t and t == t.strip() and
                    not re.search(r"[<>\x00-\x1f\ufffd]", t) for t in labels)
                and len(set(labels)) == len(labels),
                f"Invalid book labels for {code}")
    if "parallelGuide" in meta:
        require(meta["parallelGuide"] is True and code not in CANONICAL, f"Parallel guide {code}")
    require(isinstance(local, dict) and local and local.keys() <= en.keys(), f"Unknown text id in {code}")
    for key, text in local.items():
        require(isinstance(text, str) and text.strip() == text and text, f"Empty/space {code} {key}")
        require(not re.search(r'[\x00-\x1f\x7f-\x9f\ue000-\uf8ff\ufffd]|<unk>|https?://|<script|\{\{', text, re.I), f"Invalid text {code} {key}")
        if code=='ka':
            require(not re.search(r'[\u10f1-\u10fa£]',text), f"Check Georgian encoding at {key}")
        if meta["method"] == "machine":
            require(not re.search(r'\d', text), f"Unexpected number in machine text {code} {key}")
    if meta["method"] in ("source", "editorial", "conversion"):
        require(len(local) == len(en), f"Incomplete {code}")
    if english:
        require(local == en, "English source mismatch")


def coverage(local, scope, data):
    counts = Counter(scope[k] for k in local)
    totals = Counter(scope.values())
    groups = {k: [counts[k], totals[k]] for k in SECTIONS}
    p = sum(("p" + x["id"]) in local for x in data["p"])
    q = sum(all(prefix + x["id"] in local for prefix in ("q", "a")) for x in data["q"])
    cases = sum(all(k + x["id"] in local for k in ("c", "d", "s")) and
                all(f"t{x['id']}{i}" in local for i in range(x["size"])) for x in data["cases"])
    return dict(count=len(local), total=len(scope), p=p, q=q, c=cases, sections=groups)


def entries():
    en, zh, scope, data = corpus.build()
    bibles = read(SOURCE / "bibles.json")
    meta = read(SOURCE / "languages.json")
    require({"zh-Hans", "zh-Hant", "en"} <= meta.keys(), "Base languages")
    require(set(LOCALES.glob("*.json")) == {LOCALES/(code+".json") for code in meta if code not in CANONICAL},
            "Local files and languages.json disagree")
    require(len(bibles["order"]) == len(set(bibles["order"])) == 66, "Book order")
    require(all(len(row) == 66 for row in bibles["titles"].values()), "Book title lengths")
    for key, group in bibles["web"].items():
        for ref, host, mask, _ in group:
            require(re.fullmatch(r"[\w-]+", ref) and host in (0, 1) and 0 <= mask <= 3, (key, ref))
    source = read(SOURCE / "bible-sources.json")
    require(source["bookNameSets"] == len(bibles["titles"]), "Title list count")
    require(source["bookNames"] == sum(bool(v) for names in bibles["titles"].values() for v in names), "Book name count")
    # The imported Eastern Maroon entry repeats the Southwestern Dinka names.
    # Use the checked guide spellings for the affected entries in this snapshot.
    # Do not expand a Bible's coverage, change verse data or edit the upstream table.
    titles = bibles["titles"]
    if titles.get("djk") and titles["djk"] == titles.get("dik") and meta.get("djk", {}).get("bookLabels"):
        titles["djk"] = [s if old else "" for old, s in zip(titles["djk"], meta["djk"]["bookLabels"], strict=True)]
    require(source["languageDirectories"] == len(bibles["directory"]), "Translation lists")
    require(source["links"] == sum(map(len, bibles["web"].values())), "External edition count")
    bibles["credit"] = (SOURCE / "book-names.LICENSE.txt").read_text("utf-8")
    bibles["fontCredit"] = (FONTS / "LICENSE.txt").read_text("utf-8")
    bibles["provenance"] = source
    # When an external translation does not exist, only the project source text is available locally.
    references = {ref for entry in data["p"] for ref in entry["refs"]}
    for entry in data["cases"]:
        references.update(entry["compare"])
        references.update(r for premise in entry["ps"] for r in premise["refs"])
    require(len(references)==data["refs"],"Study reference count")
    locale = {}
    public = {}
    for code in sorted(meta, key=lambda x: title_order(x, meta)):
        item = meta[code]
        local = en if code == "en" else zh if code == "zh-Hans" else read(LOCALES / (code+".json"))
        validate_locale(code, item, local, en, code == "en", bibles)
        group = dict(item)
        group["stats"] = coverage(local, scope, data)
        locale[code] = local
        public[code] = group
    shelf,translations,page_refs=library.prepare(public,bibles)
    data["library"]={"sizes":list(library.SIZES),"start":list(library.START),"paths":list(library.BOOKS),"refs":page_refs}
    data["studyRefs"]=len(references)
    references.update(ref for group in page_refs.values() for ref in group)
    data["lessonRefs"] = [list(row[1]) for row in reading.LESSONS]
    references.update(ref for group in data["lessonRefs"] for ref in group)
    data["refs"]=len(references)
    targets = {verse for ref in references for verse in corpus.expand(ref)}
    verses = {}
    # Two verse numbers occur in translator notes in this edition. Keep them
    # explicitly separate from the running text, including in verse ranges.
    notes = {}
    as_notes = {"ACT 8:36":"ACT 8:37", "MRK 15:27":"MRK 15:28"}
    with (ROOT / "data" / "经文索引.tsv").open(encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            keys = corpus.expand(r["经节"])
            extra = as_notes.get(r["经节"])
            if extra in targets:
                require(extra.split(":")[1] in r["译本脚注"],f"Missing footnote for {extra}")
                notes[extra] = [r["经节"],r["译本脚注"]]
            if targets.intersection(keys):
                for key in keys:
                    verses[key] = [r["经节"], r["正文"]]
    require(not (notes.keys() & verses.keys()),"Check notes against the original text")
    require(targets <= verses.keys() | notes.keys(), f"Unresolved Bible verses {targets - verses.keys() - notes.keys()}")
    bibles["footnotes"] = notes
    bibles["original"] = verses
    data["usedVerses"] = len(targets)-len(notes)
    bibles["offline"], data["_passages"] = scripture.offline(targets,bibles)
    data["pictureReadings"] = PICTURE_READINGS
    addresses = {ref: set(corpus.expand(ref)) for group in PICTURE_READINGS for ref in group}
    for ref, keys in addresses.items():
        require(keys and keys <= set(verses), f"Missing text for {ref}")
    for key, item in bibles["offline"].items():
        keys = set(data["_passages"][key])
        item["picture"] = [next((ref for ref in group if addresses[ref] <= keys), "")
                           for group in PICTURE_READINGS]
    data["_volumes"]=(shelf,translations)
    return data, bibles, public, locale, scope


def html(data, bibles, public, locale, pack_files=None):
    def asset(s):
        return (WEB / s).read_text("utf-8").strip()
    packs = []

    def add_pack(name, values, *, external=False):
        require(re.fullmatch(r"[A-Za-z0-9-]+", name), f"Unsafe pack identifier {name}")
        content = zipped(values)
        attr = ""
        if external and pack_files is not None:
            # The project opens over file://, where fetch cannot read sibling files.
            # A sibling data file sets one property on its transient script element.
            path = BOOK_PACKS / f"{name}.js"
            pack_files[path] = f'document.currentScript.credoPages="{content}"\n'
            checksum = hashlib.sha256(content.encode("ascii")).hexdigest()
            attr = f' data-sha256="{checksum}"'
            content = ""
        packs.append(f'<script type="application/octet-stream" id="{name}"{attr}>{content}</script>')

    data=data.copy()
    data["groupTemplate"]=together.draft_template()
    shelf,translations=data.pop("_volumes")
    passages=data.pop("_passages")
    # On the full reader the verse files are available independently of the UI language.
    if data.pop("_small",False):
        keep={v.get(key) for v in public.values() for key in ("iso","link","web","titles")}
        passages={k:rows for k,rows in passages.items() if bibles["offline"][k]["language"] in keep}
        bibles={**bibles,"offline":{key:bibles["offline"][key] for key in passages}}
    for code, rows in passages.items():
        add_pack("verses-"+code, rows, external=True)
    add_pack("shelf", shelf)
    keys = list(locale["en"])
    for code, d in locale.items():
        if code not in CANONICAL:
            add_pack("pack-"+code, [d.get(k) for k in keys])
        if code in translations:
            add_pack("pages-"+code, translations[code], external=code not in ("en", "zh-Hant"))
    substitutions = {
        "STYLE": asset("reader.css")+"\n"+"\n".join(embedded_fonts()),
        "WINDOW": asset("window.svg"),
        "EDITION": encode(data),
        "BIBLES": encode(bibles),
        "CATALOG": encode(public),
        "ENGLISH": encode(locale["en"]),
        "CHINESE": encode(locale["zh-Hans"]),
        "PACKS": "\n".join(packs),
        "PACKORIGIN": " 'self'" if pack_files else "",
        "JS": (asset("core.js") + "\n\n" + asset("reader.js")
               .replace("/* CREDO_WIDGETS */", asset("widgets.js"))
               .replace("/* CREDO_LESSONS */", asset("lesson.js"))
               .replace("/* CREDO_GROUP */", asset("group.js"))
               .replace("/* CREDO_REVIEW */", asset("review.js"))
               .replace("/* CREDO_LIBRARY */",asset("library.js"))
               .replace("/* CREDO_PICTURES */",asset("pictures.js")))
    }
    return re.sub(r"@@([A-Z]+)@@", lambda m: substitutions[m.group(1)], asset("template.html")) + "\n"


# The two arguments do not have the same target. Share these labels between
# the written guides and the e-books. Only the key steps are linked inline.
IDENTIFICATION = (
    ("simeon", "withWitness", "only", ("via1", "simeon2", "simeon3"), ("B04", "B05")),
    ("signs", "signs", "christ", ("via2", "via3", "via4"), ("H01", "H02", "H03")),
    ("unique", "signsExtra", "only", ("via5",), ("B02", "B03")),
)


def outline(code, item, local, english, data, bibles, pages):
    def t(k):
        return md(local[k]) if k in local else "〔EN〕 " + md(english[k])

    def link(route, label):
        view, _, anchor = route.partition("/")
        if view == "p":
            return pages.route("premises.md",label,anchor)
        if view == "q":
            return pages.route("claims.md",label,anchor)
        if view == "c":
            return pages.question(anchor,label) if anchor else pages.route("questions.md",label)
        return f"[{label}](../../index.html#{code}/{route})"

    def plain(*keys):
        line = " ".join(t(k) for k in keys)
        if item.get("parallelGuide") and all(k in local for k in keys):
            line += "  \n↔ English · " + " ".join(md(english[k]) for k in keys)
        return line

    stats = item["stats"]
    lines = [f"# Credo · {t('guideTitle')}", "",
             " · ".join([pages.route("lessons.md", t("readTogether")+" (5)"),
                        pages.route("scripture.md", t("scripture")+" (66)"),
                        link("c", t("caseTitle")+" (265)"),link("p",t("premises")+" (144)"),
                        link("q",t("claims")+" (49)")]), "",
             " · ".join([f"[{t('languageIndex')}](../../LANGUAGES.md)",
                        "[English](../en/README.md)", "[简体中文](../zh-Hans/README.md)",
                        f"[{t('download')}](https://github.com/Anehta/Computable-Faith/releases/latest)"]), "",
             "HTML · " + link("home",t("readNow")) + " · " +
             f"[{t('readTogether')}](../../together.html#{code}/first)", ""]
    books=item["volumes"]
    if item["method"] in ("machine", "assisted"):
        lines += ["> " + plain("draft","review","compareAdvice").replace("\n","\n> "), ""]
    elif code=="en":
        lines += ["> The five volumes include machine translation. Check the Chinese originals before using the texts for teaching.", ""]
    if stats["count"] != stats["total"] or books["entries"] != books["total"]:
        lines += [f"> {t('translationScope')} · {stats['count']:,} / {stats['total']:,} · {t('volumes')} · {books['entries']:,} / {books['total']:,} · {plain('readEn')}", ""]
    lines += [plain("intro","testAsk","studyHow"), "", f"**{t('scope')}** {plain('limit','faith')}", "",
              "## " + t("loveTitle"), "", f"**{pages.ref(['JHN 13:34'])}** · {plain('loveCall','loveAsk')}", "",
              plain("loveStory","loveChoice","lovePoint"), "", t("loveRule"), "",
              f"- {link('p/L03', 'L03')} · {t('pL03')}", f"- {link('q/52', '52')} · {t('a52')}", "",
              plain("loveReverse","loveEach","loveLimit"), "",
              f"**{link('home',t('exampleLink'))}** · L03 · 49 → 48 · {t('notFalse')}", "",
              "## " + t("series"), "", t("proseNote"), ""]
    for i, key in enumerate(("One","Two","Three","Four","Five"),1):
        count=books["pages"][i-1]
        lines += [f"### {i}. {pages.book(i,1,t('book'+key))}", "", f"**{t('book'+str(i))}**", "",
                  pages.route("lessons.md",t("readTogether"),str(i))+" · "+
                  pages.book(i,library.START[i-1],t("readBook"))+" · "+t("bookPages")+f" {count} / {library.SIZES[i-1]} · HTML · "+
                  link("first" if i==1 else f"first/{i}",t("activity"))+" · "+link(f"page/{i}",t("chapters")),"",
                  plain(*(f"book{i}{letter}" for letter in ("abcde" if i == 1 else "abcd"))), ""]
    lines += ["## " + link("c", t("caseTitle")), "", plain("caseIntro","caseSpace","caseSeparate"), "",
              f"- 265 · 231 {t('established')} · 34 {t('open')}",
              f"- {link('c/R09', 'R09')} · {t('cR09')}",
              f"- {link('c/R10', 'R10')} · {t('cR10')}",
              f"- {link('c/J15', 'J15')} · {t('cJ15')}", "",
              "## " + t("what"), "", plain("premiseDef","modelDef","claimDef","noDef"), "",
              f"**{t('example')}**  {plain('tomb1','tomb2','tomb3','tomb4')}", "", plain("tomb5","tomb6"), "",
              "## " + link("study", t("counts")), "",
              f"- A0 → 0 / 49 · {t('alone')}",
              f"- {link('p','122')} → 41 / 49 · {t('oldCount')}",
              f"- {link('trial', '122 + 22 = 144')} → {link('q', '49 / 49')} · {t('allintro')}",
              f"- 164 → 144 · {t('minimum')}",
              f"- 46 → 49 · {plain('recoverLimit','recover')}", ""]
    for q in data["q"]:
        if q["recover"]:
            lines.append("- " + " + ".join(link("q/" + x, x) for x in q["recover"]) + " → " + link("q/" + q["id"], q["id"]))
    lines += ["", "## " + link("title",t("whyTitle")), "", plain('separate','identityDetail'), ""]
    for route, title, target, steps, ids in IDENTIFICATION:
        count=len(data['routes'][route])
        links=" · ".join(link("p/"+k,k) for k in ids)
        lines += [f"### {t(title)} · {t('premises')} ({count})", "",
                  plain(*steps), "", f"**{t(target)}** · {links}", ""]
    lines += ["## " + link("trial",t("returnTitle")), "", plain("return1","return2","return3","return4"), "",
              "- " + " · ".join(link("p/"+k,k) for k in data["routes"]["same"]) + " · " + plain('return5','same'),
              f"- {link('p/G05','G05')} · {t('return6')}", "",
              t("return7"), "", "## " + t("group"), ""]
    lines.extend(f"- {t('group'+str(i))}" for i in range(1,5))
    lines += ["", "## " + t("sources"), "", plain("sourceBible","checkDetail","originals"), "",
              "- " + link("bible",t("myBible")) + " · " + t("privacy"),
              "- " + link("review",t("helpTranslate")) + " · " + t("reviewTip"),
              "- " + link("sources", t("proofCode")) + " · [Lean 4.14.0](../../公理定本144/Edition144.lean)",
              "- " + f"[{t('helpTranslate')}](../../credo/TRANSLATING.md) · {t('helpText')}", "",
              f"[Credo](../../README.md) · {md(item['native'])} · `{code}`", ""]
    body = "\n".join(lines)
    return f'<div lang="{code}" dir="rtl">\n\n{body}\n</div>\n' if item["rtl"] else body


def language_index(public):
    n = len(public)
    base = len({code.split("-")[0] for code in public})
    guides=sum(m["stats"]["sections"]["guide"][0]==m["stats"]["sections"]["guide"][1] for m in public.values())
    studies=sum(m["stats"]["count"]==m["stats"]["total"] for m in public.values())
    prose=sum(m["volumes"]["entries"]>0 for m in public.values())
    full=sum(m["volumes"]["entries"]==m["volumes"]["total"] for m in public.values())
    paired=sum(bool(m.get("parallelGuide")) for m in public.values())
    lines = ["# Credo · Language index · 语言索引", "",
             "[Outline · 提纲](README.md) · [Open Credo · 离线读本](index.html) · [Bible languages · 圣经语言](SCRIPTURE.md) · [Translation notes · 译文说明](credo/TRANSLATING.md)", "",
             f"**{n} reading editions in {base} language tag groups.** Scripts can share a language tag. Bible book names and external Bible listings are counted separately. Choose a language name for its outline, the Guide count for five illustrated lessons, a P, Q or B count for its study notes, or a page count for the books. The code opens the local interactive edition.", "",
             f"All 102 guide entries are present in **{guides}** editions. All 3,096 study entries are present in **{studies}**. Of the **{prose}** editions with book text in the selected language, **{full}** include all 7,653 distinct passages. Counts include both Chinese editions.", "",
             "Choose **66** in any outline to find lessons, premises, questions and pages by Bible reference. Book names include draft translations and transliterations. Check verse numbers against your Bible.", "",
             "Traditional Chinese uses script conversion. English study notes explain the original Chinese arguments. The five English volumes and the other translations include machine drafts and need review by native readers. EN marks an English fallback. Counts measure availability only.", "",
             f"The {paired} editions marked ↔ need particular care in review. Their guides show English alongside the draft. Choose a second language in either HTML reader to replace the English comparison.", "",
             "P counts assumptions with a statement. Q counts conclusions with a heading and a statement. B counts questions with a heading, explanation, scope and all the letter definitions. Study entries include guides, interface text and notes. A book page counts when all extracted text units are present. Consult the originals for diagrams and experiments.", "",
             f"**{n} 个读本版本，按语言标签首段合并为 {base} 组。** 书卷名、外部圣经目录和正文译稿分开计数。点语言名读提纲，点导读栏的数字看图解五课，点 P、Q、B 栏的数字看前提、结论和查经题。最后一栏的页数链接到书，语言代码链接到本地互动读本。", "",
             f"导读 102 项全部译出共 **{guides}** 版。研读 3,096 项齐全共 **{studies}** 版。五册正文有 **{prose}** 版收录了本语言的文字，其中 **{full}** 版收齐全部 7,653 个不同片段。统计包含原文和繁体版。", "",
             "在任一版提纲中选 **66**，可按书卷与经节查找导读、前提、查经题和正文页码。书名含编者译名及音译，经节号请与自己的圣经核对。", "",
             "简体中文沿用项目原文并补写导读，繁体中文经文字转换。英文研读部分为逐条释义，五册英文稿含机器译文。其他语言均含机器译稿，仍需母语读者审校。缺译处标 EN。条目齐全只表示有文字可读。", "",
             f"↔ 标出的 {paired} 版导读中，部分句子尤其需要母语读者复核。导读附英文对照，方便查验。互动读本和随身版可改选其他对照语言。", "",
             "P 统计有正文的前提。Q 要求有标题和结论正文。B 要求有题名、释义、范围和每个字母的含义。导读条目另含界面及注释。五册正文单独统计，按原版页码排，只有提取的全部文字都有译文才算一页。图示和实验参看原版。", "",
             "| Language · 语言 | English | 中文 | Code | Guide · 导读 / 102 | P / 144 | Q / 49 | B / 265 | Study · 研读 / 3,096 | Text · 正文 / 7,653 | Pages · 五册 / 592 |",
             "|---|---|---|---|---:|---:|---:|---:|---:|---:|---:|"]
    for code,m in public.items():
        s=m["stats"]
        pages=sum(m["volumes"]["pages"])
        files=set(reading.names(s,m["volumes"]))
        def count_link(number,name):
            return f"[{number}](read/{code}/{name})" if name in files and number else str(number)
        aid = " ↔" if m.get("parallelGuide") else ""
        lines.append(f"| [{md(m['native'])}](read/{code}/README.md){aid} | {md(m['en'])} | {md(m['zh'])} | [{code}](index.html#{code}/home) | {count_link(s['sections']['guide'][0],'lessons.md')} | {count_link(s['p'],'premises.md')} | {count_link(s['q'],'claims.md')} | {count_link(s['c'],'questions.md')} | {s['count']} | {count_link(m['volumes']['entries'],'book-1-1.md')} | {count_link(pages,'book-1-1.md')} |")
    return "\n".join(lines)+"\n"


def bible_index(bibles,public):
    titles=bibles["titles"]
    links=bibles["web"]
    directory=bibles["directory"]
    ids=sorted(set(titles) | set(links) | set(directory))
    available=bibles["offline"]
    coverage={}
    studies={}
    compact={}
    for key,item in available.items():
        href="https://ebible.org/details.php?id="+key
        licence=item.get("licenseCode","PD")
        studies.setdefault(item["language"],set()).update(i for i,ref in enumerate(item["picture"],1) if ref)
        for i,ref in enumerate(item["picture"],1):
            if ref:
                compact.setdefault(item["language"],[]).append((i,-item["verses"],key))
                break
        coverage.setdefault(item["language"],[]).append(f"[{key} · {item['verses']} · {licence}]({href})")
    prefer={}
    for code,meta in public.items():
        for target in ("link","titles","web"):
            if meta.get(target):
                prefer.setdefault(meta[target],code)
    lines=["# Credo · Bible languages · 查经语言", "",
           "[Five illustrated lessons · 五课随身版](together.html) · [Explore passages](index.html#en/bible) · [经文索引](index.html#zh-Hans/bible) · [Guide languages · 导读语言](LANGUAGES.md) · [Credo](README.md)", "",
           "Find a language or code. Select its name to open an illustrated study. Where possible the link starts with a lesson that includes a short Scripture reading in your language. Select the reference to change editions. The guide can use a different language and starts in English when a matching guide is unavailable.", "",
           f"**{len(ids):,} Bible directory entries.** The counts show local book names out of 66 and links to external editions. See [guide languages](LANGUAGES.md) for the separate count of Credo translations.", "",
           f"**Offline excerpts from {len(available)} editions in {len(coverage)} language codes.** Each selection covers verses cited in the project that are present under the same reference in that edition.", "",
           "The offline column lists each edition, the number of included verses and its source terms. Compare differences in numbering or missing verses with your own Bible. PD means the source lists the text as public domain.", "",
           "Each Scripture selection retains its source terms. Open the credit under a verse or see the manifest for the publisher’s notice. The BY-ND excerpts retain the original wording and punctuation. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) · [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) · [CC BY-ND 4.0](https://creativecommons.org/licenses/by-nd/4.0/)", "",
           "查找语言名称或代码，点语言名进入看图共读。有对应的离线经文时，读本从能显示节选的第一课开始。节选按实际章节标注。各版收录的书卷不同，可点经文出处换译本。导读可单独切换，暂无相应版本时从英文开始。", "",
           f"**{len(ids):,} 个目录条目**，包含书名、外部译本或目录信息。离线经文节选来自 {len(available)} 版，涉及 {len(coverage)} 个语言代码。仅摘录工程引用且该译本在相同编号下有文字的经节。各译本分节可能不同。离线列标出版本和实际收录的节数，链接可查该版资料。", "",
           "经文按版本单独保留。来源、译者及权利人信息见经文下方和版本清单。各版的经文和选录沿用各自的许可。BY-ND 版按原样选录，文字和标点均保留。", "",
           "[Excerpt sources · 离线经文与校验码](credo/source/passages.json) · [Book names · 书卷名来源](credo/source/book-names.LICENSE.txt) · [Sources · 目录来源](credo/source/bible-sources.json)", "",
           "| Language · 语言 | English | Code | Books · 书名 | Offline · 离线 | eBible | Bible.com |",
           "|---|---|---|---:|---|---:|---|"]
    for name in ids:
        require(re.fullmatch(r"[A-Za-z0-9_]+",name),name)
        own,english=directory.get(name,[bibles["other"].get(name,name)]*2)
        tag=prefer.get(name,"en")
        first=min(studies.get(name) or {1})
        path=f"/{first}" if first>1 else ""
        study=f"[{md(own)}](index.html#{tag}/first/{name}{path})"
        if name in compact:
            first,_,key=min(compact[name])
            dest=f"together.html#{tag}/first/{key}"+(f"/{first}" if first>1 else "")
            study+=f" · [↳ {first}]({dest})"
        count=sum(bool(x) for x in titles.get(name,[]))
        versions=links.get(name,[])
        ebook="–"
        if versions:
            base="png.bible" if versions[0][1] else "ebible.org"
            ebook=f"[{len(versions)}](https://{base}/{versions[0][0]}/)"
        elsewhere=f"[↗](https://www.bible.com/languages/{name})" if name in directory else "–"
        offline=" · ".join(coverage.get(name,[])) or "–"
        lines.append(f"| {study} | {md(english)} | {name} | {count} | {offline} | {ebook} | {elsewhere} |")
    return "\n".join(lines)+"\n"


def outputs():
    data, bibles, public, locale, scope = entries()
    short = together.payload(data,bibles,public,locale)
    yield together.PATH, together.html(short)
    pack_files = {}
    reader = html(data,bibles,public,locale,pack_files)
    yield from pack_files.items()
    yield DATA_PATH, reader
    yield INDEX, language_index(public)
    yield SCRIPTURE, bible_index(bibles,public)
    for code,item in public.items():
        pages=reading.Pages(code,item,locale[code],locale["en"],data,bibles)
        yield GUIDES / code / "README.md", outline(code,item,locale[code],locale["en"],data,bibles,pages)
        for name,body in pages.documents():
            yield GUIDES / code / name,body
    stats = {"versions": len(public), "language_groups": len({c.split("-")[0] for c in public}),
             "guideBookNames": {code:sum(bool(t) for t in (m.get("bookLabels") or
                                     bibles["titles"].get(m.get("titles"), []))) for code,m in public.items()},
             "keys": len(scope), "sections": dict(Counter(scope.values())), "assumptions":len(data["p"]),
             "conclusions":len(data["q"]), "cases": len(data["cases"]), "references":data["refs"],
             "studyReferences": data["studyRefs"], "pagesWithReferences":len(data["library"]["refs"]),
             "verses":data["usedVerses"], "footnoteOnly":list(bibles["footnotes"]), "bibles": bibles["provenance"],
             "offlineBibleEditions":len(bibles["offline"]),
             "offlineBibleTerms":dict(Counter(v.get("licenseCode","PD") for v in bibles["offline"].values())),
             "offlineBibleLanguages":len({v["language"] for v in bibles["offline"].values()}),
             "offlineBibleEntries":sum(v["verses"] for v in bibles["offline"].values()),
             "illustratedBooklet":together.metrics(short),
             "bookPages":list(library.SIZES), "volumeTranslations":{c:v["volumes"] for c,v in public.items()},
             "editions": {c: v["stats"] for c,v in public.items()}}
    yield HERE / "coverage.json", json.dumps(stats, ensure_ascii=False,indent=2)+"\n"


def build(check=False):
    emitted=set()
    for path,content in outputs():
        payload = content.encode("utf-8")
        if path == DATA_PATH:
            print(f"HTML {len(payload):,} bytes · SHA-256 {hashlib.sha256(payload).hexdigest()}")
        if not path.exists() or path.read_bytes() != payload:
            require(not check, f"Needs rebuild: {path}")
            path.parent.mkdir(exist_ok=True,parents=True)
            path.write_bytes(payload)
        emitted.add(path)
    require(not set(GUIDES.glob("*/*.md")).difference(emitted), "Stale reading text")
    require(not set(BOOK_PACKS.glob("*.js")).difference(emitted), "Stale reader pack")
    print(("Verified" if check else "Built"),sum(p.name == "README.md" for p in emitted),"reading editions,",
          sum(p.suffix==".md" and GUIDES in p.parents for p in emitted),"Markdown files")


if __name__ == "__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--check",action="store_true")
    build(ap.parse_args().check)
