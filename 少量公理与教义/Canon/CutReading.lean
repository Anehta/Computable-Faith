import Canon.Pressures

/-! Match the 39 rows on created things, life, and old answers,
and the 177 rows on distinctions, names and authority, with the
semantic criteria. The argument uses no precomputed solutions. -/
namespace Canon.Cuts
open Persons (Candidate Mark all85 pack)
open Sovereignty (Clause)
open Menu (Choice)
open Free (Item)

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

open Sovereignty (Policy keys active selected picked gate add)
open Links (Pack)
open Menu.Paths (Selection)

def sheet (m : Policy) (x : Selection) (r : Pack) (z : List Mark) :=
  pack (Persons.listFor m x r) z

variable (m : Policy) (x : Selection) (r : Pack) (z : List Mark)
theorem clause (k : Clause) :
    Sum.inl k ∈ sheet m x r z ↔ selected ⟨m,x,r⟩ k := by
  simp [sheet,pack,Persons.listFor,picked]

theorem other (k : Mark) : g k ∈ sheet m x r z ↔ k ∈ z := by
  simp [g,sheet,pack]

theorem first39 :
    passes (sheet m x r z) first ↔
      Menu.Plan (.item .t22 :: .item .t08 :: x) := by
  simp only [first,both,works,day,alive,promise,disjoin,single]
  apply and_congr
  · simp [Menu.Plan,Menu.Main,Menu.other,must,every,fixed,List.subset_def,t,old,clause,selected]
  · simp [Menu.Plan,Menu.Works,Menu.Day,Menu.Grace,Menu.Alive,Menu.Promise,audience,every,
      t,w,l,old,List.cons_subset,clause,selected]

theorem persons :
    passes (sheet m x r z) distinct ↔
      (.item .t08 ∈ x ∨ (Persons.four ⊆ z ∧ (Mark.sender ∈ z ∨ .item .t22 ∈ x))) := by
  simp [distinct,disjoin,both,single,every,Persons.four,List.cons_subset,other,t,old,
    clause,selected]

theorem shared :
    passes (sheet m x r z) spirit ↔ gate m (.item .t08 :: x) r := by
  simp [spirit,disjoin,both,single,t,old,u,b,h,clause,selected,gate,active]

theorem personal :
    passes (sheet m x r z) right ↔ Links.effect ⊆ (add m r).2.2 := by
  by_cases hm : m.inherent = true <;>
    simp [right,disjoin,every,single,Links.effect,List.cons_subset,add,hm,b,h,clause,selected]

theorem words (v : SelfReport.Title) :
    passes (sheet m x r z) (role v) ↔ SelfReport.Forced r.2.1 v := by
  simp [role,both,single,every,q,clause,selected,SelfReport.Forced,SelfReport.links,
    List.cons_subset]

theorem witnessRule (s : List Sign.Choice) :
    passes (sheet m x r z) (singles (s.map witness)) ↔ s ⊆ Crown.text r.1 := by
  simp [every,List.subset_def,witness,d,clause,selected,Crown.inText]

theorem christ :
    passes (sheet m x r z) name ↔ Links.Name (add m r) := by
  rw [name,disjoin,disjoin,disjoin,witnessRule,witnessRule,words]
  by_cases hm : m.inherent = true <;>
    simp [Links.Name,add,hm,Links.judges,Links.effect,every,h,clause,selected,List.cons_subset]

theorem lord (he : Links.effect ⊆ (add m r).2.2) :
    passes (sheet m x r z) title ↔ Links.Lord (add m r) := by
  rw [title,disjoin,disjoin,words]
  simp only [Links.Lord,Links.call,List.cons_subset,he,and_true]
  by_cases hm : m.inherent = true <;>
    simp [add,hm,every,Crown.paired,Links.effect,single,List.cons_subset,d,h,clause,selected]

theorem workOfNames :
    passes (sheet m x r z) (name ++ (title ++ right)) ↔ Links.Aim true (add m r) := by
  rw [both,both,personal,christ,Links.Aim]
  constructor
  · rintro ⟨a,c,e⟩
    exact ⟨a,(lord m x r z e).mp c,fun _ => e⟩
  rintro ⟨a,c,e⟩
  exact ⟨a,(lord m x r z (e rfl)).mpr c,e rfl⟩

theorem fromColumns (legal : Sovereignty.legal r) :
    Persons.Solution (Persons.listFor m x r) z ↔ passes (sheet m x r z) rows := by
  rw [Persons.transfer legal,Sovereignty.criterion _ _ _ legal,Menu.criterion,
    rows,both,first39,last,both,shared,both,workOfNames,persons]
  simp only [and_assoc]

end Canon.Cuts
