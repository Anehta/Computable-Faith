"""Join the study topic numbers to explicit Lean projections and checked text.
Text identity is certified. Fidelity of the interpretation needs human review.
"""
import json
from corpus import DATA,bare,cite,ensure
from edition import inputs

CARDS=DATA/"教义检验.txt"
CANON=DATA/"信经导读.txt"


def design(text,cases):
    canon=[s.split("|") for s in CANON.read_text("utf8").splitlines() if s]
    ensure(len(canon)==36 and all(len(r)==6 for r in canon),"36 study topics")
    ids={c["id"] for c in cases}
    for r in canon:
        ensure(set(r[3].split())<=ids,r[1])
    xml,plain,usfm,_=inputs()
    def index(db):
        return {r[:r.index(" ",r.index(" ")+1)]:r[r.index(" ",r.index(" ")+1)+1:]
                for seq in db.values() for r in seq}
    sources=[index(db) for db in (xml,plain,usfm)]
    result=[]
    for s in CARDS.read_text("utf8").splitlines():
        if not s:continue
        no,kind,claim,assumptions,limit,refs,proofs=s.split("|")
        ensure(no==f"{len(result)+1:02d}" and all((kind,claim,assumptions,limit,refs,proofs)),no)
        group,title,status,keys,_,_=canon[len(result)]
        marks=[]
        for ref in refs.split(";"):
            for k,raw in cite(text,ref):
                editions=[db[k] for db in sources]
                ensure(editions==[bare(raw)]*3,("Misaligned",k))
                marks.append({"ref":k,"sources":editions})
        ensure(len(marks)==len(set(m["ref"] for m in marks)),no)
        result.append(dict(id=no,group=group,name=title,kind=kind,original=status,cases=keys.split(),
                           claim=claim,assumptions=assumptions,limit=limit,refs=refs.split(";"),
                           proofs=["Articles.article"+no]+proofs.split(),marks=marks))
    ensure(len(result)==31 and sum(r["original"]=="条件推导" for r in result)==8,"Initial study classification")
    return result


def render(cards):
    q=lambda s:json.dumps(s,ensure_ascii=False)
    entries=[]
    for c in cards:
        lines=[]
        for m in c["marks"]:
            v=m["sources"]
            fields=[m["ref"],"",v[0],"",*v]
            lines.append("    ⟨"+", ".join(map(q,fields))+"⟩")
        entries.append("  ⟨.t"+c["id"]+", "+q(c["name"])+", [\n"+",\n".join(lines)+"]⟩")
    return """import Logos.Creed
import Logos.Passages

/- Automatically reproduced by tools/articles.py. Tags, nonempty references,
identical normalized recordings of each text and the formal projection in the
same interpretation. The text-to-proposition mapping is a human reading. -/
namespace Logos.Citations
open Creed Passages
set_option maxRecDepth 8192
set_option maxHeartbeats 7000000

structure Card where
  subject : Topic
  title : String
  references : List Mark

def catalogue : List Card := [
"""+",\n".join(entries)+"""]

def valid (c : Card) :=
  !c.title.isEmpty && !c.references.isEmpty && c.references.all verify

theorem numbered :
    catalogue.map Card.subject = topics ∧ catalogue.length = 31 ∧
    (catalogue.flatMap Card.references).length = """+str(sum(len(r["marks"]) for r in cards))+""" :=
  ⟨rfl,rfl,rfl⟩

theorem checked : catalogue.all valid = true := by decide

theorem correct_refs (c : Card) (h : c ∈ catalogue) :
    c.references ≠ [] ∧ ∀ r ∈ c.references, Matches r := by
  have ok := List.all_eq_true.mp checked _ h
  simp only [valid,Bool.and_eq_true,Bool.not_eq_true'] at ok
  refine ⟨fun e => ?_,fun _ hr => (correct _).mp (List.all_eq_true.mp ok.2 _ hr)⟩
  have ne := ok.1.2
  rw [e] at ne
  contradiction

theorem aligned (m : Interpretation) (h : Premises m) (t : Topic) :
    ∃ c ∈ catalogue, c.subject = t ∧ c.references ≠ [] ∧
      (∀ r ∈ c.references, Matches r) ∧ Conclusion m c.subject := by
  have member := inventory.2.2 t
  rw [← numbered.1] at member
  obtain ⟨c,here,same⟩ := List.mem_map.mp member
  have ref := correct_refs c here
  exact ⟨c,here,same,ref.1,ref.2,together m h _⟩

end Logos.Citations
"""
