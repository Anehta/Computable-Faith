"""Seal only the enumerated release files. Replays must already have passed."""
import json, re
from audit import R,H,P,Q,NEW,OLD,COUNT,EXPORT,REPLAY,WHOLE,PRINTED,counts,check_export,check_log,require,sha,inspect
from records import PDF,BOOK,INPUT,OUT,CROSS,VERSE,VPL,join,read_csv
def main():
    g,ins,ans,dep,vs=join(EXPORT.read_text(encoding="utf-8"))
    for target,data in zip([INPUT,OUT,CROSS,VERSE],[ins,ans,dep,vs]):
        require(read_csv(target)==data,target)
    stats={}
    for path in [REPLAY,WHOLE]:
        log=path.read_text(encoding="utf-8")
        check_log(log,path==WHOLE)
        block=counts(log)
        require(block["PROJECT_MODULES"]==len(set(re.findall(r'^CHECKED_MODULE (\S+)',log,re.M))),path)
        require(block['PROJECT_CONSTANTS']-block['REPLAY_SKIPPED']==block['REPLAYED_SAFE_CONSTANTS'],block)
        require(block['NEW_LOGICAL_AXIOMS']==0 and block['REPLAYED_THEOREM_CONSTANTS']>=len(PRINTED),block)
        stats[path.stem]=block
    version="2026-12-29"
    pub=json.loads((H/"版面核验.json").read_text(encoding="utf8"))
    app=json.loads((H/"离线页核验.json").read_text(encoding="utf8"))
    require(pub["pages"]==21 and min(pub['bottom_clearance_mm'])>=3 and not pub['overwide'] and
            pub['all_pages_text_identical_to_print_dom'],pub)
    require(app['input_ids']==144 and app['questions']==49 and app['offline'] and not app['errors']
            and app['identity_trials']>=4108 and app['selections']>=400,app)
    extras="Check144.lean Emit144.lean 复验.cmd 研究进度.md README.md 新增结论.txt 新增前提.txt 离线页核验.json 版面核验.json audit.py publish.py records.py layout.py book.css reader.js reader.css interactive.py test_view.py bundle.py manifest.py".split()
    files=[H/(n+".lean") for n in NEW]+[H/j for j in extras]
    files.extend([P/"核对结果.json",Q/"核对结果.json",VPL,EXPORT,REPLAY,WHOLE,
        INPUT,OUT,CROSS,VERSE,PDF,BOOK])
    require(set(H.glob("*.lean"))=={x for x in files if x.suffix=='.lean'},"本册 Lean 文件清单有差异")
    for item in files:
        if item.suffix==".lean":
            require(not re.search(r'^\s*(?:axiom|sorry|admit|unsafe)\b|\b(?:sorryAx|native_decide)\b',
                item.read_text(encoding='utf-8'),re.M),item)
    data={"version":version,"lean":"4.14.0","maximum":144,"inputs":len(g["ledger"]),
          "inherited":122,"added":22,"catalogue_including_controls":164,
          "counted":len(g["questions"]),"minimum_subset":len(g["core"]),
          "A0_alone":0,"minimum_inputs":144,"full_minimum_forms":4,"counted_minimum_forms":8,
          "title_with_witness":16,"title_without_witness":20,"unique_without_witness":22,
          "source_verses":len({x['经文键'] for x in vs}),"source_mappings":len(vs),
          "replay":stats,"edition_modules":NEW,"key_theorems":PRINTED,"indexes":g,
          "layout":pub,"offline_tests":app,
          "sha256":{f.relative_to(R).as_posix():sha(f) for f in sorted(files)}}
    require(len(files)==len(data["sha256"]),"重复文件")
    (H/"核对结果.json").write_text(json.dumps(data,ensure_ascii=False,indent=2)+"\n",encoding="utf-8",newline="\n")
    inspect()
if __name__=="__main__":main()
