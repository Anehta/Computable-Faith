"""Identify explicit Scripture addresses in the five Chinese texts.

Same-sentence references may inherit a book and a list of verses may
inherit a chapter. A time stamp or an isolated number is not a verse.
Machine translations are never used to infer which passage to open.
"""
from __future__ import annotations
import re
import unicodedata
from corpus import BOOKS, require

SHORT = {**BOOKS, **dict(zip(
    "创 出 民 申 撒上 撒下 王上 王下 代上 代下 拉 尼 箴 赛 结 但 多 雅 提后 约一 约壹 约翰福音 路加福音 哥林多前书 箴言".split(),
    "GEN EXO NUM DEU 1SA 2SA 1KI 2KI 1CH 2CH EZR NEH PRO ISA EZK DAN TIT JAS 2TI 1JN 1JN JHN LUK 1CO PRO".split(),
    strict=True))}
BOOK = "|".join(sorted(SHORT, key=len, reverse=True))
CHAPTER = re.compile(rf"(?:(?P<book>{BOOK})》?\s*)?(?P<ch>\d{{1,3}})[:：](?P<verse>\d{{1,3}})(?:\s*(?:[-–—]|至)\s*(?P<end>\d{{1,3}}))?")
NEXT = re.compile(r"[、]\s*(\d{1,3})(?:[-–—](\d{1,3}))?(?![\d:：])")
# The three following paragraphs continue the immediately preceding discussion of John.
CONTEXT = {"读 1:14–15 时，": "JHN", "再读 1:29–30 时，": "JHN",
           "第二段现场所指的对象，正是 1:29": "JHN"}
WRITTEN = {"《哥林多前书》十五章二十节": "1CO 15:20", "约翰一书 四章十一节": "1JN 4:11"}


def addresses(s):
    result = [v for k,v in WRITTEN.items() if k in s]
    current = next((v for k,v in CONTEXT.items() if s.startswith(k)), None)
    for match in CHAPTER.finditer(s):
        if match["book"]:
            current = SHORT[match["book"]]
        if not current:
            continue
        ch = match["ch"]
        def add(first, last):
            result.append(f"{current} {ch}:{first}" + ("-" + last if last else ""))
        add(match["verse"],match["end"])
        end = match.end()
        while item := NEXT.match(s,end):
            add(*item.groups())
            end = item.end()
    return list(dict.fromkeys(result))


def normalize(s):
    return unicodedata.normalize("NFKC",s).replace("–","-").replace("—","-")


# Grouping must survive translation. A comma can be the decimal mark in
# another language, so we display the translated counts with narrow spaces.
# Always derive the values from the source. Never guess from a verse list.
_GROUPED = re.compile(r"(?<!\d)\d{1,3}(?:,\d{3})+(?!\d)")
_GROUP_SEP = r"[,.\u066c\u2019'\u00a0\u2009\u202f ]?"


def large_numbers(prose):
    """Index integer counts, retaining repeated occurrences within one line."""
    rules = {}
    for key, line in prose.items():
        found = _GROUPED.findall(line)
        if not found:
            continue
        for number in dict.fromkeys(found):
            groups = number.split(",")
            search = re.compile(r"(?<!\d)" + _GROUP_SEP.join(groups) + r"(?!\d)")
            rules.setdefault(key, []).append((number, found.count(number), search))
    return rules


def check_large_numbers(lang, version, rules):
    """Allow reordering and local separators but require the same counts."""
    total = 0
    for key, matches in rules.items():
        if key not in version:
            continue
        value = version[key]
        for number, count, pattern in matches:
            require(len(pattern.findall(value)) == count,
                    f"Check integer {number} in {lang} {key}")
            total += count
    return total


def number_contexts(prose):
    """A count and a range of local IDs were mistaken for chapter numbers."""
    contexts = {}
    for key, text in prose.items():
        if "标出 19 段原句" in text:
            contexts[key] = ("MRK", "19", ("28", "16", "24", "20"))
        if "01 到 13 是职分问题的局部编号" in text:
            contexts[key] = ("NUM", "01", ("13",))
    return contexts


def check_number_contexts(lang, version, contexts, details, bibles):
    """Match the local display title as well as English and standard book IDs."""
    count = 0
    for key, (code, number, others) in contexts.items():
        if key not in version:
            continue
        text = normalize(version[key])
        index = bibles["order"].index(code)
        titles = bibles["titles"]
        names = {code, titles["eng"][index]}
        for row in (details.get("bookLabels"), titles.get(details.get("titles"))):
            if row and row[index]:
                names.add(row[index])
        for n in (number, *others):
            require(re.search(r"(?<!\d)"+n+r"(?!\d)",text), f"Check number {n} in {lang} {key}")
        for name in names:
            pattern = r"(?<!\w)"+re.escape(normalize(name))+r"[\s.·》»]*"+number+r"(?!\d)"
            require(not re.search(pattern,text,re.I), f"Unexpected chapter {name} {number} in {lang} {key}")
        count += 1
    return count


_CHINESE = "一 二 三 四 五 六 七 八 九 十 十一 十二".split()
_ROMAN = "I II III IV V VI VII VIII IX X XI XII".split()
_ENGLISH = "One Two Three Four Five Six Seven Eight Nine Ten Eleven Twelve".split()


def outline_numbers(prose):
    """The books use 上 and 下 for the first and second halves of a section."""
    labels = {}
    for key, value in prose.items():
        match = re.fullmatch(r"([一二三四五六七八九十]+)([上下]?)\s+.+", value)
        if match and match[1] in _CHINESE:
            number = _CHINESE.index(match[1])
            labels[key] = (match[1]+match[2], _ROMAN[number]+{"上":"-A","下":"-B","":""}[match[2]])
    return labels


def check_outline(lang, text, labels):
    """Do not confuse Roman I (first section) with the speaker in the text."""
    count = 0
    for key, (chinese, roman) in labels.items():
        if key not in text:
            continue
        value = text[key]
        if lang in {"zh-Hans","zh-Hant","yue","yue-Hans"}:
            ok = bool(re.match(chinese + r"\s+\S", value))
        elif lang == "en":
            if "-" in roman:
                n, half = roman.split("-")
                prefix = n + ", part " + ("one" if half=="A" else "two")
            else:
                prefix = "(?:" + roman + "|" + _ENGLISH[_ROMAN.index(roman)] + ")"
            ok = bool(re.match(prefix + r"(?:\s+[·—]|\.)\s+\S", value))
        else:
            ok = bool(re.match(roman + r"\s+·\s+\S", value))
        require(ok, f"Check outline number {roman} in {lang} {key}")
        count += 1
    return count


_EXP = str.maketrans("⁰¹²³⁴⁵⁶⁷⁸⁹","0123456789")
_POWER = re.compile(r"(\d+)([⁰¹²³⁴⁵⁶⁷⁸⁹]+)")
_LOG_ENTRY = re.compile(r"^(\d{2})\s+(\d{2}:\d{2})")


def parallel_checks(prose, sources):
    """Derive checks from the original, never from a machine translation."""
    checks = {}
    for key, text in prose.items():
        rules = []
        previous = ""
        for ref in sources.get(key, ()):
            chapter, verse = ref.split(":")
            place = verse if previous == chapter else ref.split()[1]
            # A verse list such as John 4:25, 26 shares the first chapter.
            rules.append(("reference", ref, re.compile(r"(?<!\d)" + re.escape(place) + r"(?!\d)")))
            previous = chapter
        if match := _LOG_ENTRY.match(text):
            number, clock = match.groups()
            rules.append(("log", match[0], re.compile(r"^" + number + r"\s+" + clock + r"(?!\d)")))
        # These tables refer to multiple editions of the same exercise.
        # The question ID, minimum, optional omission and edition matter.
        if (re.fullmatch(r"\d{2} · .+ · \d+ 项", text) or
                re.fullmatch(r"最少 \d+ 项 .*返回8[23] 项逐题", text)):
            values = re.findall(r"\d+",text)
            sequence = r"\D+".join(values)
            rules.append(("premises", str(values), re.compile(r"^\D*"+sequence+r"\D*$")))
        # Book V enumerates the kinds of premises in each proof. The total
        # of 107 refers to the pool to choose from. A0 is a separate premise.
        if text.startswith("首条路线 ") and "从 107 项中单独求此题，未计 A0" in text:
            figures = re.findall(r"\d+",text.split("从 107")[0])
            require(1 <= len(figures) <= 4, f"Unexpected proof route in {key}")
            # A translator may write the ordinal "first" as a numeral.
            sequence = r"\D+".join([*figures, "107", "A0"])
            rules.append(("route", str(figures), re.compile(r"^\D*(?:1\D+)?"+sequence+r"\D*$")))
        for match in _POWER.finditer(text):
            base, power = match.groups()
            # NFKC alone would silently turn 2³ into 23.
            exact = re.escape(match[0])
            caret = re.escape(base) + r"\s*\^\s*" + power.translate(_EXP)
            rules.append(("power",match[0],re.compile(r"(?<!\d)(?:" + exact + "|" + caret + r")(?![\d⁰¹²³⁴⁵⁶⁷⁸⁹])")))
        if rules:
            checks[key] = rules
    return checks


def check_parallel(lang, text, checks):
    """Check printed addresses, timestamps and exponents, including partial editions."""
    counts = {"reference":0, "power":0, "log":0, "route":0, "premises":0}
    for key, rules in checks.items():
        if key not in text:
            continue
        raw = text[key]
        plain = normalize(raw)
        if lang in ("zh-Hans","zh-Hant"):
            plain = re.sub(r"(?<=\d)\s*至\s*(?=\d)", "-", plain)
            plain = plain.replace("十五章二十节","15:20").replace("十五章二十節","15:20")
            plain = plain.replace("四章十一节","4:11").replace("四章十一節","4:11")
        for kind, target, pattern in rules:
            require(pattern.search(raw if kind=="power" else plain),
                    f"Check {kind} {target} in {lang} {key}")
            counts[kind] += 1
    return counts


# These expressions have specific roles in this study. In particular, the
# relation "begotten" in the model is distinct from a historical birth record.
ENGLISH_WORDS = {
    "西面": r"\bSimeon\b", "耶稣": r"\bJesus\b", "基督": r"Christ|Messiah",
    "圣灵": r"Spirit|Ghost", "约翰": r"\bJohn\b", "马太": r"\bMatthew\b",
    "马可": r"\bMark\b", "彼得": r"\bPeter\b", "彼拉多": r"\bPilate\b",
    "保罗": r"\bPaul\b", "大卫": r"\bDavid(?:ic)?\b", "受生": r"begotten|beget",
    "本体": r"essenc|substanc|natur|being|ontolog", "位格": r"person|hyposta",
    "约雅斤": r"\bJehoiachin\b", "普世教会协会": r"\bWorld Council of Churches\b",
}


def check_names(prose, text):
    for key,original in prose.items():
        value = text[key]
        for term,pattern in ENGLISH_WORDS.items():
            if term in original:
                require(re.search(pattern,value,re.I),f"Check English term {term} in {key} {value!r}")
        for name in ("开始阅读.html","一键复验.cmd","从存在出发","Word.uncreated","Canon.Court.howMuch","ἐγώ εἰμι"):
            if name in original and (name!="从存在出发" or "文件夹" in original):
                require(name in value,f"Literal name {name} lost in {key}")


def check_english(text, sources, bibles):
    """Check explicit book and verse pairs against the simplified Chinese source."""
    names = dict(zip(bibles["order"],bibles["titles"]["eng"],strict=True))
    names["PSA"] = "Psalm"
    checked = 0
    for key, refs in sources.items():
        if key not in text:
            continue
        last = ""
        value = normalize(text[key])
        for ref in refs:
            code, place = ref.split()
            verse = place.split(":")[1]
            # A list may omit the subsequent chapter or book.
            if last.split(":")[0] == ref.split(":")[0] and ":" in last:
                pattern = rf'(?<!\d){re.escape(verse)}(?!\d)'
            elif last.split(" ")[0] == code:
                pattern = rf'(?<!\d){re.escape(place)}(?!\d)'
            else:
                pattern = rf'\b{re.escape(names[code])}s?\.?\s+{re.escape(place)}(?!\d)'
            require(re.search(pattern, value), f"Check English reference {key} {ref} in {value!r}")
            last = ref
            checked += 1
    return checked
