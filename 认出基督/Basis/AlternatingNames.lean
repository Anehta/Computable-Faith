import Basis.ReportPairs

/-! Losing a day condition may allow two names to alternate forever.
In the cases where initial installation was not guaranteed, the person
who is alive throughout may instead share a register entry with another. -/
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

open Variant
noncomputable section
open Classical

def alternate (k : Fact) (t : Nat) : Position :=
  if k = .david then J else if t % 2 = 0 then (if k ∈ starts then F else J) else S

abbrev sample (k : Fact) : Setting := {good with a := {good.a with
  ascent := 0
  ascends := fun p _ => p = J ∧ k ≠ .rise
  seat := fun p _ => p = J ∧ k ≠ .rise ∧ k ≠ .honor
  livesAs := fun p _ t => p = J ∧ k ≠ .alive ∧ (k ≠ .remains ∨ t = 0)
  throne := fun t => some (alternate k t) } }

def merge (k : Fact) (p : Position) := if p = F ∧ k ∈ starts then son else some p

abbrev turn (k : Fact) : Seven.World where
  b := {
    v := sample k
    R := Bool
    m := fun _ => true
    X := Appointment.X
    person := merge k
    candidate := son
    other := fun _ t => some (if t % 2 = 0 then son else peer)
    authority := fun _ _ => False
    reply := fun _ => False }
  david := decide (k ≠ .david)
  song := false

def rivals (z : Appointment.X) := z = son ∨ z = peer
abbrev pair (k : Fact) : Archive :=
  ⟨⟨(UseTogether.recordW (turn k)).hearing.body,rivals⟩,ideal son rivals⟩

theorem me (k) : x (pair k) = son := by
  change merge k J = son
  simp [merge,J,F,son]

theorem record (k) (i) : marked (pair k) i := by
  unfold marked
  rw [me]
  exact idealAt son rivals (.inl rfl) i

theorem twoNames (k) : ¬sole (pair k) := fun g =>
  (by decide : peer ≠ son) (((g peer).mp (.inr rfl)).trans (me k))

theorem spin (k) (t : Nat) (z : Appointment.X) :
    holds (pair k) z t ↔ z = if t % 2 = 0 then son else peer := by
  change Fusion.roll (turn k).b (turn k).david t = some z ↔ _
  rw [Fusion.roll]
  by_cases a : k = .david
  · subst k
    rw [if_neg (by decide)]
    exact ⟨fun e => (Option.some.inj e).symm,fun e => congrArg some e.symm⟩
  · have eq : (turn k).david = (turn k).b.m .exalted := decide_eq_true a
    rw [if_pos eq]
    change some (merge k (alternate k t)) = some z ↔ _
    rw [Option.some.injEq,eq_comm]
    by_cases h : t % 2 = 0
    · by_cases b : k ∈ starts <;> simp [alternate,merge,a,h,b,son,F,J]
    simp [alternate,merge,a,h,peer,F,S]

theorem bothLate (k z) (h : rivals z) : eligible (holds (pair k)) z := by
  apply (criterion _ _).mpr
  intro n
  rcases h with rfl|rfl
  · refine ⟨2*n,by omega,(spin _ _ _).mpr ?_⟩
    rw [if_pos (by omega)]
  · refine ⟨2*n+1,by omega,(spin _ _ _).mpr ?_⟩
    rw [if_neg (by omega)]

theorem preserve (k) (d : k ∈ seven) (n : k ≠ .retain) : asks (sample k) .succession := by
  intro p t e f
  have first : alternate k t = p := Option.some.inj e
  have g : p = J := f.1
  have a : k ≠ .alive := f.2.1
  have b : k ≠ .remains := f.2.2.resolve_right (by exact Nat.succ_ne_zero _)
  by_cases c : k = .david
  · subst k; exact congrArg some g.symm
  have r : k ∈ starts := by cases k <;> first | decide | contradiction | exact absurd d (by decide)
  have u := first.trans g
  unfold alternate at u
  rw [if_neg c,if_pos r] at u
  split at u <;> contradiction

theorem datesExcept (k) (d : k ∈ seven) (j) (u : j ∈ nine) (n : j ≠ k) :
    atDate (pair k) j := by
  cases j with
  | rise => exact ⟨rfl,Ne.symm n⟩
  | alive => exact ⟨rfl,Ne.symm n,.inr rfl⟩
  | remains => exact fun _ _ p => ⟨p.1,p.2.1,.inl (Ne.symm n)⟩
  | honor => exact fun _ e => ⟨e.1,e.2,Ne.symm n⟩
  | enter =>
    intro p e
    have v : k ∉ starts := by simp [starts,e.2.1,e.2.2,Ne.symm n]
    change some (alternate k 0) = some p
    have g : p = J := e.1
    rw [g]
    simp [alternate,v]
  | retain => exact preserve _ d (Ne.symm n)
  | david => exact decide_eq_true (Ne.symm n)
  | king => exact fun _ b => (bothLate _ _ b).1
  | later => exact fun _ b => (bothLate _ _ b).2
  | _ => exact absurd u (by decide)

theorem noCollision (k) (d : k ∈ lasting) : identifies (pair k) := by
  intro p e
  rw [me] at e
  have n : k ∉ starts := by cases k <;> first | decide | exact absurd d (by decide)
  change merge k p = son at e
  rw [merge,if_neg (fun t => n t.2)] at e
  exact Option.some.inj e

theorem timeCost (xs) (h : justOne xs) : future ⊆ xs := by
  intro i t
  obtain ⟨k,m,rfl⟩ := List.mem_map.mp t
  have d : k ∈ seven := by cases k <;> first | decide | exact absurd m (by decide)
  apply Classical.byContradiction
  intro n
  apply twoNames k
  apply h
  intro i y
  cases i with
  | record j => exact record k j
  | identify => exact noCollision k m
  | time j => exact fun u => datesExcept _ d _ u (by rintro rfl; exact n y)

theorem startCost (xs) (h : justOne xs) (i : Entry.identify ∉ xs) : dates ⊆ xs := by
  intro j t
  obtain ⟨k,d,rfl⟩ := List.mem_map.mp t
  apply Classical.byContradiction
  intro n
  apply twoNames k
  apply h
  intro a y
  cases a with
  | record j => exact record k j
  | identify => exact (i y).elim
  | time j => exact fun u => datesExcept _ d _ u (by rintro rfl; exact n y)

end
end Basis.Bethlehem
