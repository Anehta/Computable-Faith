import Basis.FiveFailures
namespace Basis.Anonymous
open Verdict
open Appointment (Fact seven)
set_option maxHeartbeats 7800000
set_option maxRecDepth 6800
open Appointment (trial son past X out)
noncomputable section
open Classical

theorem datesRequired (xs) (h : Canon.Enough entry singleGoal xs) :
    seven.map (Sum.inl (β := Principle)) ⊆ xs := by
  intro u m
  obtain ⟨i,g,rfl⟩ := List.mem_map.mp m
  apply Classical.byContradiction
  intro n
  let z := fun j : Fact => j ≠ i
  let v := trial z False
  have obs : Appointment.tells v = z := Appointment.response _ _ (fun p => p i rfl)
  have no : ¬Appointment.complete z := fun k => k i g rfl
  let w := realize v narrow
  have p : singleGoal w := by
    apply h
    intro j a
    cases j with
    | inl k =>
      by_cases e : k ∈ seven
      · apply (remains _ _ _ e).mpr
        rw [obs]; exact fun q => n (q ▸ a)
      · exact fun t => (e t).elim
    | inr j => exact (newVote _ _ _).mpr ((allFive _).mpr (validNarrow son) j)
  have b : lasts (Appointment.rule z False son) := p
  have e : son = Appointment.last z False :=
    (LastDay.steady _ _ (Appointment.cutoff z False)).2 _ ((LastDay.criterion _ _).mpr (beyond _ b))
  rw [Appointment.last,if_neg (by simp [no])] at e
  exact (by decide : son ≠ Appointment.peer) e

abbrev anchor := trial (fun _ => True) True
abbrev alt (j) := realize anchor (fail son j)

theorem notes : Appointment.accept anchor seven := by
  unfold Appointment.accept anchor
  rw [Appointment.response _ _ (fun _ => trivial)]
  exact fun _ _ => trivial

theorem early : ∃ t, ¬ Appointment.holds anchor son t := by
  obtain ⟨t,h⟩ := Appointment.previous (fun _ => True) True
  refine ⟨t,fun g => ?_⟩
  have n : son ≠ past := by decide
  exact n (Option.some.inj (Eq.trans (Eq.symm g) h))

theorem lasting : lasts (Appointment.holds anchor son) :=
  ((classify _ _).mp (unity _ _ (Appointment.outcome anchor notes))).1

theorem rest (j) (i : Fee) (e : i ≠ .inr j) : entry (alt j) i := by
  cases i with
  | inl k =>
    by_cases n : k ∈ seven
    · exact (remains _ _ _ n).mpr (notes k n)
    · exact fun b => (n b).elim
  | inr k =>
    exact (newVote _ _ _).mpr (properties son out (by decide) j k (by rintro rfl;exact e rfl))

theorem positivePrice (xs) : Canon.Enough entry singleGoal xs ↔ bill ⊆ xs := by
  constructor
  · intro h i g
    rcases List.mem_append.mp g with a|b
    · exact datesRequired _ h a
    obtain ⟨j,m,rfl⟩ := List.mem_map.mp b
    apply Classical.byContradiction
    intro n
    exact notNamed son _ lasting early j m
      (h (alt j) (fun _ d => rest _ _ (by rintro rfl;exact n d)))
  · exact fun s w g => sufficient w (fun _ a => g _ (s a))

theorem wholePrice (xs) : Canon.Enough entry whole xs ↔ total ⊆ xs := by
  constructor
  · intro h i g
    rcases List.mem_append.mp g with a|b
    · exact datesRequired xs (fun v m => (h v m _).mpr rfl) a
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp b
    apply Classical.byContradiction
    intro n
    exact notOnly son out (by decide) _ lasting early j
      (h (alt j) (fun _ d => rest _ _ (by rintro rfl;exact n d)))
  · exact fun s w g => unique w (fun _ a => g _ (s a))

theorem realizedAll : ∃ w, (∀ i, entry w i) ∧ whole w := by
  have e (i) : entry (realize anchor narrow) i := by
    cases i with
    | inl i =>
      by_cases n : i ∈ seven
      · exact (remains _ _ _ n).mpr (notes i n)
      · exact fun b => (n b).elim
    | inr i => exact (newVote _ _ _).mpr ((allFive _).mpr (validNarrow son) i)
  exact ⟨_,e,unique _ (fun i _ => e i)⟩

open Canon.Existence
theorem minimumOne :
    Canon.Enough (law entry) (Canon.Existence.actual singleGoal) (includeA0 bill) ∧
    (includeA0 bill).length = 12 ∧
    ∀ xs, Canon.Enough (law entry) (Canon.Existence.actual singleGoal) xs → 12 ≤ xs.length := by
  exact minimum sufficient (fun xs h => (Canon.compare order.2.2.2 ((positivePrice xs).mp h)).1)

theorem minimumUnique :
    Canon.Enough (law entry) (Canon.Existence.actual whole) (includeA0 total) ∧
    (includeA0 total).length = 13 ∧
    ∀ xs, Canon.Enough (law entry) (Canon.Existence.actual whole) xs → 13 ≤ xs.length := by
  exact minimum unique (fun xs h => (Canon.compare order.2.2.1 ((wholePrice xs).mp h)).1)

theorem minimumAbstract :
    Canon.Enough (law Appointment.tells) (Canon.Existence.actual consensus) (includeA0 seven) ∧
    (includeA0 seven).length = 8 ∧
    ∀ xs, Canon.Enough (law Appointment.tells) (Canon.Existence.actual consensus) xs → 8 ≤ xs.length := by
  exact minimum ((exactly seven).mpr (fun _ m => m))
    (fun xs h => (Canon.compare (by decide) ((exactly xs).mp h)).1)

end
end Basis.Anonymous
