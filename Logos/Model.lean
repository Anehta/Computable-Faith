import Logos.Synthesis

/-!
Explicit realization. The causal domain contains infinitely many entities;
there are two possible worlds and the second lacks all positive-numbered
contingents. The natural numbers label a model, not anything holy.
This proves satisfiability of a specified interpretation only.
-/
namespace Logos.Model
open Origin Communion Christology Synthesis Joint Mediator

def divineLife : Being Nat Profile Bool where
  order := naturals
  positive := Modal.Principal (fun x => x = 0)
  package := Modal.principal_package ⟨0,rfl⟩
  link := by
    intro x z zero
    subst z
    exact Nat.zero_le x
  real := Ground.worlds
  here := true
  domain := Ground.actual_world
  reason := Ground.sufficient_world
  essence _ := 0
  shares := fun _ => (Modal.principal_core (fun x : Nat => x = 0) 0).mpr rfl
  love := (· ≠ ·)
  communion := complete_graph (a := .unoriginate) (b := .begotten) (c := .proceeding)
    (by unfold Distinct; decide)
  role := id
  distinct := fun _ _ h => h

inductive Nature where | deity | humanity deriving DecidableEq

def life : Incarnation Profile Nature where
  word := .begotten
  jesus := .begotten
  son p := p = .begotten
  divine := .deity
  human := .humanity
  eternal n := n = .deity
  bears p n t := n = .deity ∨ (p = .begotten ∧ 1 ≤ t)
  conception := 1
  oneSon := ⟨.begotten,rfl,fun _ h => h⟩
  wordIsSon := rfl
  jesusIsSon := rfl
  deity := rfl
  creature := by decide
  alwaysDivine _ := Or.inl rfl
  assumed := Or.inr ⟨rfl,Nat.le_refl _⟩
  persists _ le _ := Or.inr ⟨rfl,le⟩
  exhaustive := by
    intro n _ _
    cases n <;> simp

def pool : Finite.Roster (Option Profile) where
  nodes := [none,some .unoriginate,some .begotten,some .proceeding]
  complete := by
    intro p
    cases p with
    | none => decide
    | some i => cases i <;> decide
  distinct := by decide

def sharesHumanity : Option Profile → Prop
  | none => True
  | some p => life.bears p .humanity 1

def reserve : Theory (Option Profile) where
  human := sharesHumanity
  divine := fun x => ∃ p, x = some p
  authorized := fun x _ => sharesHumanity x
  able := fun x n => x ≠ none ∨ n ≤ 3
  representative := fun _ _ h => h
  limited := by
    intro x no
    cases x with
    | none => exact ⟨3,fun _ h => h.resolve_left (fun k => k rfl)⟩
    | some p => exact False.elim (no ⟨p,rfl⟩)

def ministry : Mission divineLife Nature where
  life := life
  names _ := Iff.rfl
  pool := pool
  repair := reserve
  divineOnly := fun _ h => h
  humanAmongDivine := by
    intro p h
    change Nature.humanity = Nature.deity ∨ (p = .begotten ∧ 1 ≤ 1) at h
    exact (h.resolve_left (by decide)).1
  downward := by
    intro x a b le h
    exact ⟨h.1, h.2.imp_right (Nat.le_trans le)⟩
  offered _ := ⟨some .begotten,life.assumed,Or.inl (by decide)⟩

/-- Conception at time 1, death at 2, and the proposed third-day event at
4. Time is an ordinal index. No calendar date is asserted. -/
def timeline (v : Logic.Meaning) : History ministry v where
  lives p n t := n = .deity ∨
    (p = .begotten ∧ 1 ≤ t ∧ (t < 2 ∨ (4 ≤ t ∧ Risen v)))
  death := 2
  morning := 4
  first := by change 1 ≤ 2; decide
  thirdDay := rfl
  mortal := by
    change ¬ (Nature.humanity = .deity ∨
      (Profile.begotten = .begotten ∧ 1 ≤ 2 ∧ (2 < 2 ∨ (4 ≤ 2 ∧ Risen v))))
    simp
  eternal _ := Or.inl rfl
  interpretation := by
    change Risen v ↔ Nature.humanity = .deity ∨
      (Profile.begotten = .begotten ∧ 1 ≤ 4 ∧ (4 < 2 ∨ (4 ≤ 4 ∧ Risen v)))
    simp
  enduring := by
    intro h t ht
    change Nature.humanity = .deity ∨
      (Profile.begotten = .begotten ∧ 1 ≤ 4 ∧ (4 < 2 ∨ (4 ≤ 4 ∧ Risen v))) at h
    simp at h
    exact Or.inr ⟨rfl,by omega,Or.inr ⟨ht,h⟩⟩

theorem example_inhabited :
    One divineLife ∧ Relational divineLife ∧ OneMediator ministry ∧
    Incarnate ministry ∧ Paschal (timeline (mask affirm)) :=
  confession _ enabled joint_model (Or.inl rfl)

theorem nontrivial :
    ¬ Ground.worlds false 1 ∧ Ground.worlds true 1 ∧
    Profile.begotten ≠ Profile.unoriginate ∧
    life.bears .begotten .deity 0 ∧ ¬ life.bears .begotten .humanity 0 ∧
    life.bears .begotten .humanity 1 ∧
    Repairs reserve none 3 ∧ ¬ Repairs reserve none 4 := by
  simp [Ground.worlds,life,Repairs,reserve,sharesHumanity]

/-- Even after the strong ontological, relational, incarnational and
representative conditions have been fixed, the historical assertion is
not identifiable in the reduced corpus. The very same model parameters
work for both histories. -/
theorem same_structure_opposite_event :
    One divineLife ∧ Relational divineLife ∧ OneMediator ministry ∧ Incarnate ministry ∧
    ∃ yes no, Compatible withheld yes ∧ Compatible withheld no ∧
      Evidence yes ∧ Evidence no ∧ Paschal (timeline yes) ∧ ¬ Paschal (timeline no) := by
  obtain ⟨x,y,vx,vy,ex,ey,yes,no⟩ := same_reports_different_worlds
  have a := one_and_three divineLife
  have m := mediator_and_incarnation ministry
  exact ⟨a.1,a.2,m.1,m.2,x,y,vx,vy,ex,ey,(event_iff _).mpr yes,
    fun p => no ((event_iff _).mp p)⟩

theorem precise_hinge (s : Switches) :
    (∀ v, Compatible s v → Paschal (timeline v)) ↔ enabledSome s := by
  simp only [event_iff, exactly_when]

/-- Faithfulness of the selected reports is sufficient even if the two
direct assertions and the non-vacuity-of-faith premise are disabled. -/
theorem testimony_alone_with_trust (v : Logic.Meaning)
    (h : Compatible ⟨false,false,false,true⟩ v) : Paschal (timeline v) :=
  (precise_hinge _).mpr (Or.inr (Or.inr (Or.inr rfl))) v h

end Logos.Model
