import Basis.SixEdges
namespace Basis.DirectText.Details
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200
open Variant

def limit : Step → Nat
  | .first => 1
  | .second => 2
  | .third => 3
def who : Test → Nat → Option Position
  | .person t, i => if i ≤ limit t then some J else none
  | .time _, _ => some J
def tick : Test → Nat → Nat
  | .time .first, 1 => 3
  | .time .second, 2 => 4
  | .time .third, 4 => 2
  | _, i => i

abbrev row (k : Test) : Setting := {good with a := {scene bright False with
  who := who k
  tick := tick k}}

theorem first (k) : who k 1 = some J := by
  cases k <;> rename_i a <;> cases a <;> rfl

theorem terminal (k p) (m : who k 3 = some p) : p = J := by
  cases k <;> rename_i a <;> cases a <;> simp [who,limit] at m <;> exact m.symm

theorem hits (k i) : ask (row k) i ↔ i ≠ k := by
  cases k <;> cases i <;> rename_i a b <;> cases a <;> cases b <;>
    simp [ask,row,edge,who,tick,limit,good,scene,J]

theorem keeps (k j) (n : j ∉ splits) : check (row k) j := by
  have g := complete j
  by_cases d1 : j = .prisoner
  · subst j; exact first k
  by_cases d2 : j = .benefit
  · subst j
    intro p i m
    obtain rfl := terminal k p m
    exact g J i rfl
  by_cases d3 : j = .trulyDead
  · subst j
    intro p t m
    obtain rfl := terminal k p m
    exact g J t rfl
  by_cases d4 : j = .deathIndex
  · subst j
    cases k <;> rename_i a <;> cases a <;> rfl
  by_cases d5 : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from g) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ h => exact .positive _ h
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  simp only [splits,List.mem_cons,List.not_mem_nil,or_false,not_or] at n
  obtain ⟨c1,c2⟩ := n
  cases j <;> rename_i a <;> cases a <;> first | exact g | contradiction

theorem fails (k) : ¬fragment (row k) := by
  intro f
  have p := f .t15 (by decide)
  have t : tick k 1 < tick k 3 ∧ tick k 2 < tick k 4 := ⟨p.2.2.1,p.2.2.2.1⟩
  have person : who k 4 = some J := p.1.2.2.2.2
  cases k with
  | person x => cases x <;> contradiction
  | time x => cases x <;> simp [tick] at t

theorem price (xs) (off : xs ⊆ plan) (h : enough xs) (k) : Sum.inr k ∈ xs := by
  apply Classical.byContradiction
  intro m
  apply fails k
  apply h
  intro i g
  cases i with
  | inl j =>
    have a : j ∈ keep := by simpa [plan] using off g
    exact keeps k j ((memKeep _).mp a).2
  | inr j => exact (hits _ _).mpr (by rintro rfl; exact m g)

theorem exact (xs) (s : xs ⊆ plan) : enough xs ↔ plan ⊆ xs := by
  constructor
  · intro h i m
    rcases List.mem_append.mp m with a|b
    · exact same xs h a
    · obtain ⟨j,_,rfl⟩ := List.mem_map.mp b
      exact price xs s h j
  · exact fun d v q => all v ((together v).mp (fun _ m => q _ (d m)))

theorem amount : enough plan ∧
    ∀ xs, xs ⊆ plan → enough xs → 88 ≤ xs.length ∧ (xs.length ≤ 88 → xs.Perm plan) := by
  refine ⟨(exact plan (fun _ h => h)).mpr (fun _ h => h),?_⟩
  intro xs s h
  rw [←count.2.2.1]
  exact Canon.compare count.2.2.2 ((exact xs s).mp h)

end Basis.DirectText.Details
