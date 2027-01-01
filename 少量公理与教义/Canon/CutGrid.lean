import Canon.CutBounds
import Canon.NoSpare

/-! Under the restrictions used for N4901 there are only two remaining
questions. Pick one of two life readings and an entire recognition route.
A mixture of isolated steps from different routes will not do. -/
namespace Canon.Cuts
open Persons (Candidate Mark all85 pack)
open Sovereignty (Clause)
open Menu (Choice)
open Free (Item)

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

local instance : BEq Candidate := instBEqOfDecidableEq

def alternatives := [l .embodiment,old .start]
def routes : Rows := [
  Links.judges.map h,
  q .first :: SelfReport.links.map q,
  Sign.andrew.map witness,
  Sign.john.map witness]

theorem oneRoute (x : Row) :
    passes x name ↔ ∃ r ∈ routes, r ⊆ x := by
  simp only [name,disjoin,every,role,both,single]
  change _ ∨ _ ∨ (q .first ∈ x ∧ SelfReport.links.map q ⊆ x) ∨ _ ↔ _
  simp only [routes,List.mem_cons,List.not_mem_nil,or_false,or_and_right,
    exists_or,exists_eq_left,List.cons_subset]
  exact ⟨fun y => by
    rcases y with a|a|a|a
    · exact Or.inr (Or.inr (Or.inl a))
    · exact Or.inr (Or.inr (Or.inr a))
    · exact Or.inr (Or.inl a)
    · exact Or.inl a, fun y => by
    rcases y with a|a|a|a
    · exact Or.inr (Or.inr (Or.inr a))
    · exact Or.inr (Or.inr (Or.inl a))
    · exact Or.inl a
    · exact Or.inr (Or.inl a)⟩

def others := first ++ spirit ++ title ++ right ++ distinct
theorem accounted (x : Row) :
    passes x rows ↔ passes x name ∧ passes x others := by
  simp only [rows,last,others,both]
  constructor
  · rintro ⟨a,b,⟨c,d,e⟩,f⟩
    exact ⟨c,⟨⟨⟨a,b⟩,d⟩,e⟩,f⟩
  rintro ⟨c,⟨⟨⟨a,b⟩,d⟩,e⟩,f⟩
  exact ⟨a,b,⟨c,d,e⟩,f⟩

theorem finishes :
    ∀ i ∈ alternatives, ∀ s ∈ others, ∃ k ∈ s, k ∈ i :: fortyFour := by decide

theorem grid {x : Row} (ok : x ⊆ all85) (avoids : ∀ k ∈ forbidden, k ∉ x) :
    Enough Persons.meaning Sovereignty.desired x ↔
      fortyFour ⊆ x ∧ hit x alternatives ∧ ∃ r ∈ routes, r ⊆ x := by
  rw [table x ok]
  constructor
  · intro yes
    have haveAll := restricted yes avoids
    have pair := (both x _ _).mp ((both x _ _).mp haveAll).1
    exact ⟨(every _ _).mp pair.1,pair.2 _ (by simp [alternatives]),
      (oneRoute x).mp (((accounted x).mp yes).1)⟩
  rintro ⟨base,⟨i,im,chosen⟩,r⟩
  apply (accounted x).mpr
  refine ⟨(oneRoute x).mpr r,?_⟩
  intro s sm
  obtain ⟨k,mem,comes⟩ := finishes i im s sm
  exact ⟨k,mem,List.cons_subset.mpr ⟨chosen,base⟩ comes⟩

def take (i : Candidate) (r : Row) := i :: (fortyFour ++ r)
def eight := alternatives.flatMap fun i => routes.map (take i)
theorem eightCosts :
    eight.length = 8 ∧ eight.map (fun xs => xs.length + 1) = [48,50,50,51,48,50,50,51] ∧
    (∀ v ∈ eight, v ⊆ all85 ∧ v.Nodup ∧ (v.filter direct).length = 22 ∧
      (∀ k ∈ forbidden, k ∉ v)) ∧ eight.Nodup ∧
    (∀ r ∈ eight, ∀ s ∈ eight, r ⊆ s → r = s) := by decide

theorem choice (x : Row) (ok : x ⊆ all85) (avoids : ∀ k ∈ forbidden, k ∉ x) :
    Enough Persons.meaning Sovereignty.desired x ↔ ∃ v ∈ eight, v ⊆ x := by
  rw [grid ok avoids]
  constructor
  · rintro ⟨base,⟨i,im,member⟩,r,rm,inc⟩
    exact ⟨take i r,List.mem_flatMap.mpr ⟨i,im,List.mem_map.mpr ⟨r,rm,rfl⟩⟩,
      List.cons_subset.mpr ⟨member,List.append_subset.mpr ⟨base,inc⟩⟩⟩
  rintro ⟨v,m,sub⟩
  obtain ⟨i,im,p⟩ := List.mem_flatMap.mp m
  obtain ⟨r,rm,rfl⟩ := List.mem_map.mp p
  obtain ⟨a,c⟩ := List.cons_subset.mp sub
  obtain ⟨d,e⟩ := List.append_subset.mp c
  exact ⟨d,⟨i,im,a⟩,r,rm,e⟩

theorem narrow (x : Row) (ok : x ⊆ all85) (cap : (x.filter direct).length ≤ 22)
    (weak : b ∉ x) :
    Enough Persons.meaning Sovereignty.desired x ↔ ∃ v ∈ eight, v ⊆ x := by
  constructor
  · intro yes
    exact (choice x ok (remaining ((table x ok).mp yes) cap weak)).mp yes
  rintro ⟨v,m,sub⟩
  have keep := eightCosts.2.2.1 _ m
  have good := (choice v keep.1 keep.2.2.2).mpr ⟨v,m,List.Subset.refl _⟩
  exact fun w z => good w (fun k km => z k (sub km))

end Canon.Cuts
