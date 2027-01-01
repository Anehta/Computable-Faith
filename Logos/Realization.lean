import Logos.Derivation

/-! A non-vacuity witness for the more economical entry point. -/
namespace Logos.Realization
open Derivation Communion Third Origin Model Joint Synthesis
open Discipleship Flow Equivalence Finite Practice

def source : Source Nat Profile Bool where
  order := naturals
  common := (exact_price naturals).mp rooted_without_a_mind.1 |>.1
  real := Ground.worlds
  here := true
  domain := Ground.actual_world
  reasons := Ground.sufficient_world
  essence _ := 0
  free _ _ h := Nat.eq_zero_of_le_zero h
  love := (· ≠ ·)
  shared := divineLife.communion
  father := .unoriginate
  word := .begotten
  different := by decide
  determined := by
    have d : Distinct Profile.unoriginate .begotten .proceeding := by unfold Distinct; decide
    exact ⟨.proceeding,fixed_of_covers d (profile_exhaustion _ _ _ d)⟩

def call : Calling source Nature where
  jesus := .begotten
  theory := reserve
  divineOnly := ministry.divineOnly
  sent := by
    intro p auth
    exact ministry.humanAmongDivine _ auth
  known := fun _ h => ministry.humanAmongDivine _ h
  down := ministry.downward
  provision := ministry.offered
  deity := .deity
  humanity := .humanity
  eternal := life.eternal
  immortal := life.deity
  creature := life.creature
  bears := life.bears
  start := 1
  constant := life.alwaysDivine
  humanMeaning _ h := h
  persists := life.persists
  scope := life.exhaustive

noncomputable def historyOf (v : Logic.Meaning) : History (mission call) v where
  lives := (timeline v).lives
  death := (timeline v).death
  morning := (timeline v).morning
  first := (timeline v).first
  thirdDay := (timeline v).thirdDay
  mortal := (timeline v).mortal
  eternal := (timeline v).eternal
  interpretation := (timeline v).interpretation
  enduring := (timeline v).enduring

/-- A periodic walk. At the eighth observation the distribution in time is
already exactly equal. At a single instant it is entirely at one endpoint. -/
theorem late_enough : OneOrigin pair flip 1 false := by
  refine ⟨8,by decide,?_⟩
  intro i j
  cases i <;> cases j <;> decide

theorem activated : Received (mask affirm) := by
  unfold Received localMeaning bD03 mask
  decide

theorem inhabited :
    One (being source) ∧ Relational (being source) ∧ OneMediator (mission call) ∧
    Incarnate (mission call) ∧ Paschal (historyOf (mask affirm)) ∧
    EqualStanding (mask affirm) flip ∧ ¬ localMeaning bM08 (mask affirm) 2 := by
  have row : Row pair flip 1 := by intro i; cases i <;> decide
  exact integrated call (historyOf _) enabled joint_model (Or.inl rfl) activated
    row (by decide) false late_enough

theorem still_conditional (s : Switches) :
    (∀ v, Compatible s v → Paschal (historyOf v)) ↔ enabledSome s := by
  simp only [event_iff, exactly_when]

theorem same_ethics_different_event :
    Compatible withheld (mask affirm) ∧ Compatible withheld (mask alternate) ∧
    Evidence (mask affirm) ∧ Evidence (mask alternate) ∧
    EqualStanding (mask affirm) flip ∧ EqualStanding (mask alternate) flip ∧
    Paschal (historyOf (mask affirm)) ∧ ¬ Paschal (historyOf (mask alternate)) := by
  have row : Row pair flip 1 := by intro i; cases i <;> decide
  have received : Received (mask alternate) := by
    unfold Received localMeaning bD03 mask
    decide
  have eq := (Decomposition.one_person_iff row (by decide) false).mp late_enough
  exact ⟨all_switches_satisfiable _, alternate_model, same_witnesses.1, same_witnesses.2.1,
    inhabited.2.2.2.2.2.1,
    ((bridge _ _ alternate_model received row (by decide)).mp eq).2,
    inhabited.2.2.2.2.1,fun h => same_witnesses.2.2.2 ((event_iff _).mp h)⟩

end Logos.Realization
