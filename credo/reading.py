"""Text editions for GitHub and other Markdown readers. No scripts or external assets."""
from __future__ import annotations
from functools import lru_cache
from html import escape
from itertools import groupby, product
import re

from corpus import formula, logic, require
from library import SIZES, START, linked_text

NAMES = ("bookOne", "bookTwo", "bookThree", "bookFour", "bookFive")
PAGE_BLOCK = 40
TOPICS = 4
QUESTION_FILES = 5

# The drawings are states from the interactive reader. Keep all words outside
# them so that translations, zoom, text search and screen readers still work.
# Question, readings, setup, prompt, what the picture shows, follow-up.
LESSONS = (
    ("loveTitle", ("JHN 13:34", "1JN 3:17-18"),
     ("loveCall", "loveStory", "loveChoice"), ("loveAsk",),
     ("lovePoint", "loveRule"), ("loveQuestion", "group4")),
    ("book2", ("1CO 15:3-4", "JHN 20:1-2"),
     ("book2a", "book2c"), ("book2d",),
     ("book2b", "alone"), ("tomb5", "tomb6")),
    ("book3", ("2SA 7:16", "LUK 1:32-33"),
     ("book3a", "book3b"), ("switchKings",),
     ("book3c",), ("book3d",)),
    ("book4", ("JHN 1:1-3", "JHN 1:14"),
     ("book4a", "book4b"), ("book4d",),
     ("book4c", "wordBoth", "wordChange"), ("wordLimit", "group2")),
    ("book5", ("LUK 24:39-43", "JHN 1:32-34", "LUK 2:26"),
     ("book5a", "evidence1", "evidence2"), ("book5b",),
     ("evidence3", "evidence4"), ("book5c", "book5d")),
)


def md(text):
    # A translated paragraph must not turn into an image, a heading or a link.
    text = re.sub(r"([\\\[\]*_<>|`~])", r"\\\1", text.replace("\n", " "))
    return re.sub(r"^([#>+-]|\d+[.)])(?=\s)", lambda m: m[1][:-1] + "\\" + m[1][-1], text)


def book_name(v, page):
    return f"book-{v}-{1+(page-1)//PAGE_BLOCK}.md"


def names(stats, volumes):
    """The package allowlist uses the same layout as the builder."""
    yield "README.md"
    yield "lessons.md"
    yield "scripture.md"
    if stats["sections"]["premises"][0]:
        yield "premises.md"
    if stats["sections"]["conclusions"][0]:
        yield "claims.md"
    if stats["sections"]["cases"][0]:
        yield "questions.md"
        for part in range(1, QUESTION_FILES + 1):
            yield f"questions-{part}.md"
    if volumes["entries"]:
        for v, count in enumerate(SIZES, 1):
            for start in range(1, count + 1, PAGE_BLOCK):
                yield book_name(v, start)


@lru_cache(maxsize=1)
def topic_parts(ids):
    return {code: i // TOPICS + 1 for i, code in enumerate(dict.fromkeys(k[0] for k in ids))}


def block_map(data):
    return topic_parts(tuple(q["id"] for q in data["cases"]))


INDEX_LABELS = (("L", "readTogether"), ("P", "premises"), ("B", "caseTitle"), ("I–V", "volumes"))


def reference_index(data, order, volumes=True):
    """Map each printed address to its readers. Preserve ranges and distinguish P and B IDs."""
    groups = {code: {} for code in order}

    def record(refs, kind, ident):
        for ref in dict.fromkeys(refs):
            choices = groups[ref[:3]].setdefault(ref, [])
            if (kind, ident) not in choices:
                choices.append((kind, ident))

    for i, (_, refs, *_) in enumerate(LESSONS, 1):
        record(refs, "L", str(i))
    for item in data["p"]:
        record(item["refs"], "P", item["id"])
    for case in data["cases"]:
        record(case["compare"], "B", case["id"])
        for item in case["ps"]:
            record(item["refs"], "B", case["id"])
    if volumes:
        for page, refs in data["library"]["refs"].items():
            record(refs, "V", page)
    for book, rows in groups.items():
        require(rows, f"No references in {book}")
        groups[book] = dict(sorted(rows.items(), key=lambda x: tuple(map(int, re.findall(r"\d+", x[0][4:])))))
    return groups


def index_label(kind, ident):
    if kind == "V":
        v, page = ident.split("-")
        return ("I", "II", "III", "IV", "V")[int(v)-1] + "·" + page
    return kind + "·" + ident


def link(name, label):
    return f"[{label}]({name})"


def paragraphs(*parts):
    return "\n\n".join(x for x in parts if x)


def choices(value, size):
    return " · ".join(chr(i + 65) + "=" + str(int(value[i])) for i in range(size))


def truth(q):
    """Recalculate both sides of an open question with every premise left in place."""
    rows = [v for v in product((False, True), repeat=q["size"])
            if all(logic(p["expr"], v) for p in q["ps"])]
    yes = [v for v in rows if logic(q["goal"], v)]
    no = [v for v in rows if not logic(q["goal"], v)]
    require(yes and bool(no) != q["yes"], "Question status " + q["id"])
    witness = choices(yes[0], q["size"])
    counter = choices(no[0], q["size"]) if no else ""
    return len(rows), len(yes), witness, counter


class Pages:
    def __init__(self, code, info, text, en, data, bibles):
        self.code, self.info, self.text, self.en = code, info, text, en
        self.data = data
        self.parts = block_map(data)
        titles = info.get("bookLabels") or bibles["titles"].get(info.get("titles"), [])
        self.titles = {k: (titles[i] if titles else "") or k for i, k in enumerate(bibles["order"])}
        self.eng_titles = dict(zip(bibles["order"], bibles["titles"]["eng"], strict=True))
        self.files = set(names(info["stats"], info["volumes"]))

    def raw(self, key):
        if key in self.text:
            return self.text[key]
        return "〔EN〕 " + self.en[key]

    def t(self, *keys):
        return " ".join(md(self.raw(k)) for k in keys if k in self.en)

    def route(self, file, label, anchor=""):
        if file not in self.files:
            file, label = "../en/" + file, "〔EN〕 " + label
        return link(file + ("#" + anchor.lower() if anchor else ""), label)

    def question(self, k, label=None):
        return self.route(f"questions-{self.parts[k[0]]}.md", label or k, k)

    def book(self, v, page, label):
        return self.route(book_name(v, page), label, str(page))

    def ref(self, addresses):
        return " · ".join(self.route("scripture.md", md(self.titles[s[:3]]) + " " + s[4:], s[:3])
                          for s in dict.fromkeys(addresses))

    def nav(self):
        return " · ".join(self.route(file, self.t(key) + tail) for file, key, tail in (
            ("README.md", "guideLanguage", ""), ("lessons.md", "readTogether", " (5)"),
            ("scripture.md", "scripture", " (66)"),
            ("questions.md", "caseTitle", " (265)"),
            ("premises.md", "premises", " (144)"), ("claims.md", "claims", " (49)")))

    def start(self, title, file):
        others = [link("../" + lang + "/" + file, name) for lang, name in
                  (("en", "English"), ("zh-Hans", "简体中文")) if lang != self.code]
        lines = [f"# Credo · {title}", self.nav(),
                 " · ".join([md(self.info["native"]), *others, link("../../LANGUAGES.md", self.t("languageIndex"))])]
        if self.code not in ("zh-Hans", "zh-Hant", "en"):
            lines.append("> " + self.t("draft", "compareAdvice", "readEn"))
        return lines

    def finish(self, lines):
        lines.append(self.nav())
        body = paragraphs(*lines)
        if self.info["rtl"]:
            body = paragraphs(f'<div lang="{self.code}" dir="rtl">', body, "</div>")
        return body + "\n"

    def lessons(self):
        """Five group activities usable on GitHub, even without the HTML reader."""
        def group(*keys):
            body = self.t(*keys)
            if self.info.get("parallelGuide") and all(k in self.text for k in keys):
                body += "  \n↔ English · " + " ".join(md(self.en[k]) for k in keys)
            return body

        lines = self.start(self.t("readTogether"), "lessons.md")
        lines += [group("loveRead", "sourceBible"),
                  "\n".join(f"{i}. " + link(f"#{i}", self.t(q))
                            for i, (q, *_) in enumerate(LESSONS, 1))]
        for i, (q, refs, setup, prompt, answer, follow) in enumerate(LESSONS, 1):
            image = f"../../credo/web/lesson-{i}.svg"
            title = self.t(q)
            lines += [f"## {i}", f"**{title}**", self.ref(refs), group(*setup),
                      f"![{title}]({image})"]
            if i == 2:
                lines.append("`A` · " + self.t("firstAccount") + "　 `B` · " + self.t("secondAccount"))
            if i == 3:
                lines.append("`1 → A`　 `2 → B`　 `3 → A`")
            if i == 4:
                lines.append(" · ".join(self.route("premises.md", k, k) for k in ("01", "03")))
            lines.append(group(*prompt))
            show = "dayThree" if i == 2 else "stepThree"
            lines += ["<details>\n<summary>" + escape(self.raw(show)) + "</summary>",
                      group(*answer), "</details>", group(*follow),
                      self.book(i, START[i-1], self.t(NAMES[i-1]))]
        lines += ["---", group("group1", "group2", "group3"), group("limit", "faith")]
        return self.finish(lines)

    def scripture(self):
        """A verse-to-reading index. Even editions without local Scripture can use this page."""
        def where(kind, k):
            label = index_label(kind, k)
            if kind == "L":
                return self.route("lessons.md", label, k)
            if kind == "P":
                return self.route("premises.md", label, k)
            if kind == "B":
                return self.question(k, label)
            v, page = map(int, k.split("-"))
            return self.book(v, page, label)

        groups = reference_index(self.data, self.titles)
        lines = self.start(self.t("scripture") + " · 66", "scripture.md")
        lines += [self.t("sourceBible", "canon"),
                  "　".join(f"`{k}` {self.t(s)}" for k, s in INDEX_LABELS),
                  " · ".join(link("#" + code.lower(), md(title)) for code, title in self.titles.items())]
        for book, refs in groups.items():
            name = md(self.titles[book])
            other = self.eng_titles[book]
            if name != other:
                name += " · " + md(other)
            lines += ["## " + book, "**" + name + "**",
                      "\n".join(f"- `{ref[4:]}`　" + " · ".join(where(*r) for r in choices)
                                for ref, choices in refs.items())]
        return self.finish(lines)

    def premises(self):
        t, d = self.t, self.data
        lines = self.start(t("premises") + " · 144", "premises.md")
        lines.extend([t("premiseDef", "minimum", "numbering"), t("canon", "distinguish", "sourceBible")])
        for key, items in (("old", d["p"][:d["old"]]), ("additional", d["p"][d["old"]:])):
            lines.append(f"## {t(key)} · {len(items)}")
            for group, rows in groupby(items, lambda p: p["group"]):
                lines.append("**" + t(group) + "**  \n" + " · ".join(
                    link("#" + p["id"].lower(), p["id"]) for p in rows))
        for row in d["p"]:
            k = row["id"]
            lines.extend(["### " + k, "**" + t(row["group"]) + "** · " + t("p" + k),
                          self.ref(row["refs"]), t("n" + k), "`" + row["formula"] + "`"])
            used = [link("claims.md#" + q["id"], q["id"]) for q in d["q"] if k in q["need"]]
            if used and "claims.md" in self.files:
                lines.append(t("claims") + " · " + " · ".join(used))
        return self.finish(lines)

    def claims(self):
        t, d = self.t, self.data
        lines = self.start(t("claims") + " · 49", "claims.md")
        lines.extend([t("conditional", "numbering"), t("trialIntro", "trialDetail", "trialHelp"),
                      " · ".join(link("#" + q["id"], q["id"]) for q in d["q"]),
                      "**46 → 49** · " + t("recoverLimit", "recover")])
        for q in d["q"]:
            k = q["id"]
            lines.extend(["## " + k, "**" + t("q" + k) + "**", t("a" + k), t("r" + k)])
            if q["need"]:
                lines.append(t("additional") + " · " + " · ".join(
                    self.route("premises.md", p, p) for p in q["need"]))
            if q["recover"]:
                lines.append(" + ".join(link("#" + other, other) for other in q["recover"]) + " → " + k)
        return self.finish(lines)

    def question_index(self):
        t = self.t
        lines = self.start(t("caseTitle") + " · 265", "questions.md")
        lines.extend([t("caseIntro", "caseSpace", "caseSeparate"), t("caseHow", "caseInfo"),
                      "## " + t("caseFormula"), t("caseLogic"),
                      "\n".join(f"- `{sym}` · {t(key)}" for sym, key in (
                          ("¬A", "notDef"), ("(A ∧ B)", "andDef"), ("(A ∨ B)", "orDef"), ("(A → B)", "ifDef"))),
                      "`1` = " + t("true") + " · `0` = " + t("false"),
                      t("notFalse", "modelCheck")])
        for letter, entries in groupby(self.data["cases"], lambda q: q["id"][0]):
            group = list(entries)
            lines += [f"## {letter} · {t(group[0]['group'])}",
                      "\n".join("- " + self.question(q["id"], q["id"] + " · " + t("c" + q["id"])) for q in group)]
        return self.finish(lines)

    def cases(self, part):
        t = self.t
        lines = self.start(t("caseTitle") + f" · {part} / {QUESTION_FILES}", f"questions-{part}.md")
        lines.extend([t("caseGoalText", "caseLogic", "caseLimit"), link("questions.md", t("caseFormula")),
                      "`1` = " + t("true") + " · `0` = " + t("false")])
        for letter, entries in groupby(self.data["cases"], lambda q: q["id"][0]):
            if self.parts[letter] != part:
                continue
            group = list(entries)
            lines.extend([f"## {letter} · {t(group[0]['group'])}",
                          " · ".join(link("#" + q["id"].lower(), q["id"]) for q in group)])
            for q in group:
                k = q["id"]
                lines.extend(["### " + k, "**" + t("c" + k) + "**",
                              t("caseTarget") + " · `" + formula(q["goal"]) + "`",
                              "\n".join(f"- `{chr(65+i)}` · {t('t'+k+str(i))}" for i in range(q["size"])),
                              "**" + t("caseAssume") + "**"])
                for j, premise in enumerate(q["ps"]):
                    label = "`" + formula(premise["expr"]) + "` · " + t(premise["kind"])
                    lines.extend([" · ".join(filter(None, [label, self.ref(premise["refs"])])), t("u" + k + str(j))])
                count, yes, witness, counter = truth(q)
                lines.extend(["<details>\n<summary>" + escape(self.raw("check")) + "</summary>",
                              "**" + t("yesPlain" if q["yes"] else "noPlain") + "**",
                              t("d" + k), t("s" + k),
                              f"- {t('caseCount')} · {count}\n- {t('caseCountYes')} · {yes}\n- {t('caseCountNo')} · {count-yes}"])
                if counter:
                    lines.append(f"- {t('trueNow')} · `{witness}`\n- {t('counter')} · `{counter}`")
                if q["compare"]:
                    lines.append(t("caseRef") + " · " + self.ref(q["compare"]))
                lines.extend(["</details>", link("../../" + q["source"], t("caseProof")) + " · 简体中文"])
        return self.finish(lines)

    def volumes(self):
        """Keep the printed page numbers so two versions open to the same place."""
        t = self.t
        shelf, packs = self.data["_volumes"]
        translated = dict(zip(shelf["ids"], packs.get(self.code, [])))
        english = dict(zip(shelf["ids"], packs["en"]))

        @lru_cache(maxsize=None)
        def raw(i):
            if self.code == "zh-Hans" or i not in english:
                return shelf["original"][i]
            return translated.get(i) or "〔EN〕 " + english[i]

        def table(rows, display):
            require(all(cell[1] for cell in rows[0]), "Missing column headings")
            lines = []
            for j, row in enumerate(rows):
                require(len(row) == len(rows[0]) and all(c[2:] == [1, 1] for c in row), "Irregular table")
                lines.append("| " + " | ".join(display(c[0],f".{j}.{a}") for a,c in enumerate(row)) + " |")
                if not j:
                    lines.append("|" + " --- |" * len(row))
            return "\n".join(lines)

        for v, pages in enumerate(shelf["pages"], 1):
            parts = range(1, len(pages)+1, PAGE_BLOCK)
            jumps = t("bookPages") + " · " + " · ".join(
                self.book(v, j, f"{j}–{min(j+PAGE_BLOCK-1,len(pages))}") for j in parts)
            for start in parts:
                name = book_name(v, start)
                end = min(start+PAGE_BLOCK-1, len(pages))
                title = str(v) + " · " + t(NAMES[v-1]) + f" · {start}–{end}"
                lines = self.start(title, name)
                if self.code == "en":
                    lines.append("> These books include machine translation. Check the Chinese originals before teaching.")
                lines.extend([t("proseNote"), jumps, " · ".join(link("#"+str(i), str(i)) for i in range(start, end+1))])
                for i in range(start, end+1):
                    _, heading, blocks = pages[i-1]
                    where = f"{v}-{i}"
                    toc = shelf["contents"].get(where, {})
                    cited = set()
                    lines.extend(["## " + str(i), "**" + md(raw(heading)) + "**"])
                    cross = shelf["crossLinks"].get(where, {})
                    def display(key, suffix=""):
                        return linked_text(raw(key), cross.get(str(slot)+suffix), md,
                                           lambda n,label: self.book(v,n,label))
                    for slot,(kind, k) in enumerate(blocks):
                        if kind == "head" and k == heading:
                            continue
                        if kind == "table":
                            lines.append(table(k, display))
                            continue
                        body = display(k)
                        if k in toc:
                            body = self.book(v, toc[k], body)
                        if kind == "code":
                            lines.append('<code dir="ltr">' + escape(raw(k)) + '</code>')
                        elif kind == "quote":
                            refs = shelf["quoteRefs"][k]
                            cited.update(refs)
                            marker = "" if self.code in ("zh-Hans","zh-Hant") else " · " + t("machine")
                            lines.append("> " + body + "\n>\n> " + self.ref(refs) + marker)
                        elif kind == "head":
                            lines.append("**" + body + "**")
                        elif kind == "note":
                            lines.append("> " + body)
                        elif kind == "point":
                            lines.append("- " + body)
                        else:
                            lines.append(body)
                    lines.append(self.ref(s for s in self.data["library"]["refs"].get(where, ()) if s not in cited))
                lines.append(jumps)
                if end < len(pages):
                    lines.append(self.book(v, end+1, t("next") + f" · {end+1}"))
                elif v < len(SIZES):
                    lines.append(self.book(v+1, 1, t(NAMES[v])))
                yield name, self.finish(lines)

    def documents(self):
        yield "lessons.md", self.lessons()
        yield "scripture.md", self.scripture()
        if "premises.md" in self.files:
            yield "premises.md", self.premises()
        if "claims.md" in self.files:
            yield "claims.md", self.claims()
        if "questions.md" in self.files:
            yield "questions.md", self.question_index()
            for part in range(1, QUESTION_FILES + 1):
                yield f"questions-{part}.md", self.cases(part)
        if self.info["volumes"]["entries"]:
            yield from self.volumes()
