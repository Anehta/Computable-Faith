"""A named directory in exactly the order of Joint.census, including goals."""
from corpus import ensure
from joint import SWITCH

def render(cases,info):
    byId={o["id"]:o for o in cases}
    order=list(SWITCH)+["W04"]+[o["id"] for o in cases if o["id"] not in SWITCH and o["id"]!="W04"]
    ensure(len(order)==len(set(order))==len(cases),"Catalog order")
    q=info["questions"]
    def entry(k):
        a="some "+str(q[k]) if k in q else "none"
        return f'Entry.mk "{k}" b{k} ({a})'
    def compact(arr,n):
        return ",\n".join("  "+", ".join(arr[a:a+n]) for a in range(0,len(arr),n))
    ensure(order[:4]==["R06","R07","R08","R10"],"Review survey head")
    ensure(sum(byId[k]["status"]=="P" for k in order[4:])==228,"Review invariant part")
    return """import Logos.Event

/- Generated from the same case list as the local arguments. Human-readable
codes are related to bindings by this table. All slots for open targets
are checked against Joint.targets and the actual syntax of each goal. -/
namespace Logos.Directory
open Joint
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

structure Entry where
  code : String
  binding : Binding
  slot : Option Nat

def front : List Entry := [
"""+compact([entry(k) for k in order[:4]],4)+"""]

def tail : List Entry := [
"""+compact([entry(k) for k in order[4:]],4)+"""]

def entries := front ++ tail

def labels : List (Nat × String) := [
"""+compact([f'({n},"{k}")' for k,n in q.items()],5)+"""]

def code (n : Nat) :=
  ((labels.find? (fun x => x.1 == n)).map Prod.snd).getD ""

theorem aligned : entries.map Entry.binding = census enabled ∧
    tail.map Entry.binding = regular ∧ labels.map Prod.fst = targets :=
  ⟨rfl,rfl,rfl⟩

theorem sizes :
    entries.length = 265 ∧
    (tail.filter (fun e => e.slot.isNone)).length = 228 ∧
    (entries.filter (fun e => e.slot.isSome)).length = 34 :=
  ⟨rfl,rfl,rfl⟩

end Logos.Directory
"""
