import Basis.ChargeRows

/-!
The word on persons is not defined in terms of winning a test.
It is an independent predicate. The one additional law, intentionally
strong, is about ANY person with ANY licensed positive description.
There is no requirement here that only one person meet those grounds.
The law and its exact limitations are examined in both directions.
-/
namespace Basis.Named
open Applied
set_option maxHeartbeats 5000000
set_option maxRecDepth 6500

structure Hearing where
  body : Case
  christ : body.story.world.b.X → Prop

def transfer (h : Hearing) := ∀ x, granted h.body x → h.christ x
def named (h : Hearing) := h.christ (person h.body)
def combined (h : Hearing) := named h ∧ answer h.body
def uniqueName (h : Hearing) :=
  ∃ x, h.christ x ∧ ∀ y, h.christ y → y = x

abbrev Key := Option Entry
def observe (h : Hearing) : Key → Prop
  | some i => see h.body i
  | none => transfer h

def bareSet : List Key := none :: needed.map some
def allSet : List Key := none :: entries.map some
theorem numbers :
    bareSet.length = 16 ∧ bareSet.Nodup ∧ allSet.length = 23 ∧ allSet.Nodup ∧
    bareSet ⊆ allSet ∧ ∀ i, i ∈ allSet := by
  have mem : ∀ i, i ∈ allSet := by
    rintro (_|i)
    · exact .head _
    · exact .tail _ (List.mem_map.mpr ⟨i,count.2.2 i,rfl⟩)
  exact ⟨rfl,by decide,rfl,by decide,fun i _ => mem i,mem⟩

theorem title (h : Hearing) (a : ∀ i ∈ bareSet, observe h i) : named h := by
  have t : transfer h := a none (.head _)
  exact t _ (enough _ (fun i m => a (some i) (.tail _ (List.mem_map.mpr ⟨_,m,rfl⟩))))

theorem full (h : Hearing) (a : ∀ i, observe h i) : combined h :=
  ⟨title _ (fun i _ => a i), result _ (fun i => a (some i))⟩

/-- Re-open the original court with exactly the new field, including
when the judge and the office data are otherwise completely unspecified. -/
def court (h : Hearing) (I : Type) (scope : I → Prop)
    (judges aim right : h.body.story.world.b.X → I → Prop)
    (lord : h.body.story.world.b.X → Prop) (assents : I → Prop) : Canon.Court.Hearing :=
  ⟨_,I,person h.body,scope,judges,h.christ,aim,right,lord,assents⟩

theorem original (h : Hearing) (a : ∀ i ∈ bareSet, observe h i)
    (I : Type) (scope : I → Prop) (judges aim right : h.body.story.world.b.X → I → Prop)
    (lord : h.body.story.world.b.X → Prop) (assents : I → Prop) :
    let c := court h I scope judges aim right lord assents
    c.christ c.jesus :=
  title _ a

theorem old_follows (h : Hearing) (a : ∀ i ∈ bareSet, observe h i)
    (I : Type) (scope : I → Prop) (judges aim right : h.body.story.world.b.X → I → Prop)
    (lord : h.body.story.world.b.X → Prop) (assents : I → Prop) (x : I) :
    let c := court h I scope judges aim right lord assents
    Canon.Court.claim c x .called → Canon.Court.claim c x .anointed :=
  fun all => ⟨_,title h a,all⟩

/-- Where the universal rule does come back to the old equivalence. -/
theorem collapse (h : Hearing) (paid : pays (see h.body)) (n : narrow h.body) :
    transfer h ↔ named h := LabelAudit.bridge ⟨enough _ paid,n⟩ _

theorem others (h : Hearing) (paid : pays (see h.body)) :
    transfer h ↔ named h ∧ ∀ x, x ≠ person h.body → granted h.body x → h.christ x := by
  refine ⟨fun u => ⟨u _ (enough _ paid),fun x _ g => u x g⟩,?_⟩
  rintro ⟨m,u⟩ x g
  by_cases e : x = person h.body
  · exact e.symm ▸ m
  · exact u _ e g

theorem exclusive (h : Hearing) (paid : pays (see h.body)) (one : uniqueName h) :
    transfer h ↔ named h ∧ narrow h.body := by
  obtain ⟨z,_,u⟩ := one
  exact ⟨fun a =>
    ⟨a _ (enough _ paid),fun x g => (u _ (a _ g)).trans (u _ (a _ (enough _ paid))).symm⟩,
    fun k => (collapse _ paid k.2).mpr k.1⟩

/-- Requiring all three tasks as part of the TRANSFER condition makes
its only application the very result sought. We do not use it. -/
theorem trap (h : Hearing) (a : answer h.body) :
    (∀ x, satisfiesTitle h.body x → h.christ x) ↔ named h :=
  LabelAudit.bridge ⟨a,only _ a⟩ _

end Basis.Named
