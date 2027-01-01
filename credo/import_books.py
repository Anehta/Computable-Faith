"""Refresh optional reading aids from local snapshots of public catalogues.
The main build uses the checked-in JSON and never needs a network connection.
This importer reads data files only. It never requests or imports Scripture text.
"""
from pathlib import Path
from zipfile import ZipFile
import argparse, csv, hashlib, io, json, re, unicodedata
from html.parser import HTMLParser

BASE = Path(__file__).resolve().parent
ROOT = BASE.parent
OSIS = """Gen Exod Lev Num Deut Josh Judg Ruth 1Sam 2Sam 1Kgs 2Kgs 1Chr 2Chr Ezra Neh Esth Job
Ps Prov Eccl Song Isa Jer Lam Ezek Dan Hos Joel Amos Obad Jonah Mic Nah Hab Zeph Hag Zech Mal
Matt Mark Luke John Acts Rom 1Cor 2Cor Gal Eph Phil Col 1Thess 2Thess 1Tim 2Tim Titus Phlm Heb
Jas 1Pet 2Pet 1John 2John 3John Jude Rev""".split()
CODES = """GEN EXO LEV NUM DEU JOS JDG RUT 1SA 2SA 1KI 2KI 1CH 2CH EZR NEH EST JOB PSA PRO
ECC SNG ISA JER LAM EZK DAN HOS JOL AMO OBA JON MIC NAM HAB ZEP HAG ZEC MAL MAT MRK LUK JHN
ACT ROM 1CO 2CO GAL EPH PHP COL 1TH 2TH 1TI 2TI TIT PHM HEB JAS 1PE 2PE 1JN 2JN 3JN JUD REV""".split()


def normalize(t):
    if t is None:
        return ""
    if not isinstance(t, str):
        raise TypeError(t)
    return " ".join(unicodedata.normalize("NFC", re.sub(
        r"[\u200b\u200e\u200f\u202a-\u202e\u2066-\u2069\ufeff]", "", t)).split())


def readable_title(entry):
    # A private-use glyph is only interpretable with the original typeface.
    # Prefer the other spelling, then fall back to a standard book code.
    for field in ("long", "short"):
        candidate = normalize((entry or {}).get(field))
        if candidate and not any(unicodedata.category(c) in ("Co","Cn","Cc") for c in candidate):
            return candidate
    return ""


def youversion(raw):
    # Only the public language picker is used. No accounts or user information.
    class Catalog(HTMLParser):
        def __init__(self):
            super().__init__()
            self.found = []

        def handle_data(self, data):
            if 'allLanguages' not in data:
                return
            try:
                s = json.loads(data[data.index('['):data.rindex(']')+1])[1]
                if '"allLanguages":[' not in s:
                    return
                tail = s.split('"allLanguages":', 1)[1]
                self.found.extend(json.JSONDecoder().raw_decode(tail)[0])
            except (IndexError, ValueError):
                return
    parser = Catalog()
    parser.feed(raw)
    rows = {}
    for row in parser.found:
        code = row['language_tag']
        if not re.fullmatch(r'[a-z]{3}(?:_[a-z0-9]+)?', code):
            raise ValueError(code)
        if row['count']:
            rows[code] = [normalize(row['local_name']), normalize(row['name'])]
    if len(rows) < 1000:
        raise ValueError('Incomplete language directory')
    return rows


def ebible(raw):
    by_code = {}
    for r in csv.DictReader(io.StringIO(raw)):
        code, key, host = r['languageCode'], r['translationId'], r['homeDomain']
        if host not in ('ebible.org', 'png.bible'):
            raise ValueError(host)
        if not (re.fullmatch(r"[a-z]{3}", code) and re.fullmatch(r"[\w-]+",key,re.ASCII)):
            raise ValueError(key)
        if r['publicationURL'].lower() != f'https://{host}/{key}/'.lower():
            continue
        # Only offer chapter links when metadata explicitly covers that testament.
        ot, nt = int(r['OTbooks']), int(r['NTbooks'])
        by_code.setdefault(code, []).append([key, int(host=='png.bible'),
            int(ot>=39) + 2 * int(nt>=27), normalize(r['shortTitle'] or r['title'] or key)])
    return by_code


def import_data(archive,versions,translations):
    import yaml, langcodes
    from opencc import OpenCC
    names = {}
    with ZipFile(archive) as z:
        revision = z.comment.decode('ascii')
        paths = sorted(s for s in z.namelist() if re.search(r'/book_names/preferred/[a-z]{3}\.yaml$', s))
        license_path = paths[0].split('/')[0]+'/LICENSE.md'
        license_text = z.read(license_path).decode('utf-8-sig').replace('\r','')
        if 'Permission is hereby granted' not in license_text:
            raise ValueError('Recheck source license')
        for name in paths:
            code = Path(name).stem
            data = yaml.load(z.read(name), Loader=getattr(yaml,'CBaseLoader',yaml.BaseLoader))
            defaults = data.get('default') or {}
            titles = [readable_title(defaults.get(osis)) for osis in OSIS]
            if any(titles):
                names[code] = titles
    # Retain the exact familiar Chinese names used by this project's source edition.
    with (ROOT/'data/经文索引.tsv').open(encoding='utf-8-sig', newline='') as f:
        cn = {r['经节'].split()[0]: r['卷名'] for r in csv.DictReader(f,delimiter='\t')}
    assert len(CODES) == len(OSIS) == 66 and list(cn)==CODES
    names['zho'] = [cn[k] for k in CODES]
    cc = OpenCC("s2t")
    names['zho_tw'] = [cc.convert(n) for n in names['zho']]
    versions_by_code = youversion(versions.read_text('utf-8-sig'))
    links = ebible(translations.read_text('utf-8-sig'))
    english = {}
    for code in names.keys() | links.keys():
        if code not in versions_by_code:
            english[code] = langcodes.get(code).language_name('en')
    payload = {'order':CODES,'titles':names,'directory':versions_by_code,
               'web':links,'other':english}
    location = BASE/'source'
    def save(name, rows):
        (location/name).write_text(json.dumps(rows,ensure_ascii=False,sort_keys=True,
            separators=(',',':'))+'\n',encoding='utf8',newline='\n')
    save('bibles.json',payload)
    (location/'book-names.LICENSE.txt').write_text(license_text,encoding='utf-8',newline='\n')
    report = {'revision':revision, 'languageDirectories':len(versions_by_code),
              'bookNameSets':len(names), 'bookNames':sum(sum(bool(t) for t in d) for d in names.values()),
              'links':sum(map(len,links.values())), 'directoryIsoBases':len({k.split('_')[0] for k in versions_by_code}),
              'ebibleCodes':len(links), 'snapshots':{url:hashlib.sha256(path.read_bytes()).hexdigest()
              for url,path in [('https://github.com/openbibleinfo/Bible-Passage-Reference-Parser-Languages/tree/'+revision,archive),
              ('https://www.bible.com/languages',versions),('https://ebible.org/Scriptures/translations.csv',translations)]}}
    print(report)
    save('bible-sources.json',report)


if __name__ == '__main__':
    cli=argparse.ArgumentParser(description=__doc__)
    for key in ['book_names_zip', 'languages_html', 'translations_csv']:
        cli.add_argument(key,type=Path)
    args=cli.parse_args()
    import_data(args.book_names_zip,args.languages_html,args.translations_csv)
