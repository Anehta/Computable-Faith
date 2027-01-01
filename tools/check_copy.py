"""Compare a local unpacked study with its inventory (and, optionally, the
original archive after re-running the proof and reading checks). Read-only.
No imports from the study and no third-party dependencies.
"""
from __future__ import annotations
from argparse import ArgumentParser
from datetime import datetime
from hashlib import sha256
from pathlib import Path
import json
import re
from zipfile import ZipFile

VOLUMES = (("", "Logos"), ("从存在出发/", "Arche"), ("存在的内在结构/", "Eidos"), ("少量公理与教义/", "Canon"), ("认出基督/", "Basis"))
INDEX = "SHA256SUMS.txt"
PREFIX = "形式化圣经证明/"


def require(test, what):
    if not test:
        raise ValueError(str(what))


def digest(data):
    return sha256(data).hexdigest()


def inventory(root):
    text = (root / INDEX).read_bytes()
    hashes = {}
    seen = set()
    for line in text.decode("utf-8").splitlines():
        pair = re.fullmatch(r"([0-9a-f]{64})  (.+)", line)
        require(pair, "Unreadable inventory line")
        wanted, name = pair.groups()
        path = root / name
        require(path.resolve().is_relative_to(root) and path.resolve() == path and path.is_file(), name)
        require(path.relative_to(root).as_posix() == name and name.casefold() not in seen, name)
        seen.add(name.casefold())
        hashes[name] = wanted
    require(INDEX not in hashes and hashes, "Unexpected inventory")
    return text, hashes


def replay_digest(data, count):
    """Only the last field on a CHECKED_MODULE line is a wall-clock duration.
    Keep all names, counts, heartbeats, kernel results and line endings exact.
    """
    entries = re.findall(rb"(?m)^CHECKED_MODULE (\S+) (\d+) (\d+)\r?$", data)
    require(len(entries)==len({t[0] for t in entries})==count, "Replay count or identities")
    require(len(re.findall(rb"(?m)^CHECKED_MODULE\b", data))==count, "Invalid time entry")
    data = re.sub(rb"(?m)^(CHECKED_MODULE \S+ \d+ )\d+(?=\r?$)", rb"\g<1>TIME", data)
    return digest(data)


def compare(root, original=None):
    root = Path(root).resolve()
    text, hashes = inventory(root)
    changed = sorted(s for s,h in hashes.items() if digest((root / s).read_bytes()) != h)
    base = dict(inventory_sha256=digest(text), listed=len(hashes), same_bytes=len(hashes)-len(changed))
    if "verification/导读核验.json" in hashes:
        receipt = json.loads((root/"verification/导读核验.json").read_bytes())
        standalone = receipt["attachment"]
        model = standalone["kernel"]
        require(receipt["output"]==hashes["output/pdf/我们的形式化系统.pdf"] and
                receipt["source"]==hashes["我们的形式化系统.html"] and
                receipt["example"]==hashes["tools/导读示例.lean"] and
                standalone["bundle"]==hashes["output/pdf/导读证明.lean"] and
                model["checker"]==hashes["认出基督/checks/Replay.lean"] and
                receipt["ordered_text"]==receipt["characters"]==receipt["targets"]=="PASS" and
                model["NEW_LOGICAL_AXIOMS"]==0, "Guide inventory")
        require(all(row["sha256"]==hashes["认出基督/Basis/"+n+".lean"]
                    for n,row in standalone["files"].items()), "Embedded source inventory")
        require(sum(x["theorems"] for x in standalone["files"].values())==standalone["project_named"],
                "Embedded source count")
        base["guide"]=dict(pages=receipt["pages"],teaching=standalone["teaching_named"],
                   project_named=standalone["project_named"],sha256=receipt["output"],
                   lean=standalone["bundle"],safe=model["REPLAYED_SAFE_CONSTANTS"])
    if original is None:
        require(not changed, ("Files differ from inventory", changed))
        return dict(status="PASS", mode="inventory", **base)

    reports = {}
    with ZipFile(original, "r") as z:
        require(z.namelist() == [PREFIX + s for s in [*sorted(hashes), INDEX]], "Archive file list")
        require(text == z.read(PREFIX + INDEX), "Inventory differs from archive")
        require(all(digest(z.read(PREFIX+s)) == h for s,h in hashes.items()), "Archive checksum")
        require(not any(part in (".lake","__pycache__") for s in hashes for part in s.split("/")), "Cache file")
        for name in changed:
            require(any(name.startswith(prefix+"verification/") for prefix,_ in VOLUMES), name)
            require(name.endswith((".log", "/本机复验.md", "/result.json")), ("Unexpected change", name))
        for prefix, module in VOLUMES:
            folder = prefix + "verification/"
            result = folder+"result.json"
            ref = json.loads(z.read(PREFIX+result))
            fresh = json.loads((root / result).read_bytes())
            require(fresh["status"]=="PASS" and fresh["mode"]=="fresh", module)
            require(datetime.fromisoformat(fresh["started"]) >= datetime.fromisoformat(ref["finished"]),
                    ("No new completed run", module))
            require(datetime.fromisoformat(fresh["finished"]) >= datetime.fromisoformat(fresh["started"]), module)
            omit = {"started","finished","duration","seconds"}
            require({k:v for k,v in ref.items() if k not in omit} ==
                    {k:v for k,v in fresh.items() if k not in omit}, ("Proof results differ", module))
            for key in ("inputs.json", "trace.json", "报告检查.json", "axioms.log")+(("kernel.log",) if module!="Basis" else ()):
                require(folder+key in hashes and folder+key not in changed, (module,key))
            require(json.loads((root/folder/"报告检查.json").read_bytes())["status"]=="PASS", module)
            separate = fresh.get("comparison") or {}
            replay = fresh["kernel"]
            other = separate.get("kernel", {})
            require(not replay["NEW_LOGICAL_AXIOMS"] and not other.get("NEW_LOGICAL_AXIOMS",0), module)
            require(module in {"Logos","Canon","Basis"} or separate, ("Missing comparison", module))
            if module=="Canon":
                require(fresh["whole"]["NEW_LOGICAL_AXIOMS"]==0 and
                        fresh["whole"]["PROJECT_MODULES"]==fresh["modules"]+fresh["imported"],"No full replay")
                for key in ("whole.log","finite.json","位格方案.tsv","全题方案.tsv","不可同弃.tsv","逐项恢复.tsv"):
                    require(folder+key in hashes and folder+key not in changed,(module,key))
            if module=="Basis":
                require(fresh["whole"]["NEW_LOGICAL_AXIOMS"]==0 and
                        fresh["whole"]["PROJECT_MODULES"]==fresh["modules"]+fresh["imported"],"Basis full replay")
                for key in ("scan.tsv","references.json","tables-input.txt","corrections.txt","pdf.json"):
                    require(folder+key in hashes and folder+key not in changed,(module,key))
            reports[module] = dict(started=fresh["started"],finished=fresh["finished"],
                seconds=fresh.get("duration",fresh["seconds"]),modules=fresh["modules"],
                named=fresh["theorems"],comparison=separate.get("theorems",0),
                rejected=len(fresh["rejected"]),replayed=replay["REPLAYED_SAFE_CONSTANTS"],
                comparison_replayed=other.get("REPLAYED_SAFE_CONSTANTS",0),
                new_logical_axioms=0,inputs_sha256=hashes[folder+"inputs.json"],
                trace_sha256=hashes[folder+"trace.json"],result_sha256=digest((root/result).read_bytes()))
            if module=="Canon":
                reports[module].update(imported=fresh["imported"],
                    combined_replayed=fresh["whole"]["REPLAYED_SAFE_CONSTANTS"],
                    checked_plans=fresh["finite"]["joint"]["persons"]["total"],
                    minimal_losses=fresh["finite"]["joint"]["persons"]["cuts"]["total"],
                    return_examples=fresh["finite"]["joint"]["persons"]["cuts"]["returns"])
            if module=="Basis":
                timeless = {}
                for f, section in (("kernel.log","kernel"),("whole.log","whole")):
                    count = fresh[section]["PROJECT_MODULES"]
                    expected = replay_digest(z.read(PREFIX+folder+f),count)
                    require(expected==replay_digest((root/folder/f).read_bytes(),count),
                            (module,f,"Replay differs in more than elapsed milliseconds"))
                    timeless[f] = expected
                reports[module].update(imported=fresh["imported"],
                    combined_replayed=fresh["whole"]["REPLAYED_SAFE_CONSTANTS"],
                    replay_untimed_sha256=timeless,
                    tables=fresh["references"]["examples"],literals=fresh["references"]["literals"],
                    simeon=fresh["finite"]["meeting"]["simeon"])
                if "hope" in fresh["finite"]:
                    reports[module]["hope"]=fresh["finite"]["hope"]
    return dict(status="PASS",mode="after",**base,archive_sha256=digest(Path(original).read_bytes()),
                changed_logs=changed, compared_except=["started","finished","duration","seconds","Basis CHECKED_MODULE milliseconds"],volumes=reports)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--directory", type=Path, default=Path(__file__).resolve().parents[1],
                        help="unpacked directory with SHA256SUMS.txt")
    parser.add_argument("--after", type=Path, metavar="ORIGINAL_ZIP",
                        help="compare results after a fresh five-volume run in the same environment")
    args = parser.parse_args()
    print(json.dumps(compare(args.directory, args.after), ensure_ascii=False, indent=2))
