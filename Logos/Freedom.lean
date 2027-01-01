import Logos.Structure

/-!
An agency order, a signalling game, and countermodels to a purely
descriptive derivation of moral obligation or a unique supernatural tempter.
-/
namespace Logos.Freedom
open Capacity

variable {I X : Type}

def Improves (s t : I → X → Prop) : Prop := ∀ i x, s i x → t i x

theorem order_by_every_goal (s t : I → X → Prop) :
    Improves s t ↔ ∀ i goal, Feasible (s i) goal → Feasible (t i) goal :=
  ⟨fun h i => (all_goals _ _).mpr (h i), fun h i => (all_goals _ _).mp (h i)⟩

theorem improvement_trans {a b c : I → X → Prop} (h : Improves a b) (k : Improves b c) :
    Improves a c := fun i x u => k i x (h i x u)

def exclusive (holder : Bool) (agent : Bool) (x : Bool) := x = false ∨ agent = holder

theorem conflicting_capabilities :
    ¬ Improves (exclusive false) (exclusive true) ∧
    ¬ Improves (exclusive true) (exclusive false) := by
  constructor
  · intro h
    have e := h false true (Or.inr rfl)
    simp [exclusive] at e
  · intro h
    have e := h true true (Or.inr rfl)
    simp [exclusive] at e

/-- The set of observations is invariant under reversing a free moral order.
Both extensions respect irreflexivity, transitivity and totality on distinct points. -/
def Strict (pref : Bool → Bool → Prop) :=
  (∀ x, ¬ pref x x) ∧ (∀ x y z, pref x y → pref y z → pref x z) ∧
  (∀ x y, x ≠ y → pref x y ∨ pref y x)

def forward (a b : Bool) := a = false ∧ b = true

theorem moral_reversal {M : Type} (law : M → Prop) (m : M) (valid : law m) :
    ∃ a b : Bool → Bool → Prop, law m ∧ Strict a ∧ Strict b ∧ a false true ∧
      b true false ∧ ¬ a true false ∧ ¬ b false true := by
  refine ⟨forward, fun x y => forward y x, valid, ?_, ?_, ?_⟩
  · unfold Strict forward; decide
  · unfold Strict forward; decide
  · simp [forward]

/-- Two sources, equally many cases of the two hidden states per source.
Truthful mass is t in each state. Misleading mass is l in each state. -/
def correct (x answer : Bool) : Nat := if answer = x then 1 else 0

def successes (t l : Nat) (predict : Bool → Bool) : Nat :=
  t * (correct false (predict false) + correct true (predict true)) +
  l * (correct true (predict false) + correct false (predict true))

theorem trust_optimal {t l : Nat} (majority : l < t) (p : Bool → Bool) :
    successes t l p ≤ successes t l id ∧
      (successes t l id ≤ successes t l p → ∀ b, p b = b) := by
  cases hf : p false <;> cases ht : p true <;>
    simp [successes, correct, hf, ht] <;>
    constructor
  all_goals
    first
    | omega
    | intro b; cases b <;> assumption
    | intro h; omega

def leftover (truth hint : Bool) (response : Bool → Bool) :=
  if response hint = truth then (0 : Nat) else 1

theorem profitable_misleading (x : Bool) :
    leftover x x id < leftover x (!x) id := by
  cases x <;> decide

theorem rational_signal_game :
    successes 9 1 id = 18 ∧ (∀ p, successes 9 1 p ≤ 18) ∧
    (∀ x, leftover x x id < leftover x (!x) id) :=
  ⟨by decide, fun p => (trust_optimal (by decide : 1 < 9) p).1, profitable_misleading⟩

/-- Changing the receiver's information can reverse the incentive. -/
theorem detected_source (x : Bool) :
    leftover x (!x) Bool.not < leftover x x Bool.not := by
  cases x <;> decide

/-- All moves may have a truthful source in another model. -/
theorem truth_possible : ∃ p : Bool → Bool, (∀ x, p x = x) ∧ successes 1 0 p = 2 :=
  ⟨id, fun _ => rfl, by decide⟩

/-- Behavioral evidence by itself does not identify a supernatural individual. -/
structure World where
  transcript : List Bool
  personalAdversary : Bool

theorem tempter_underdetermined (t : List Bool) :
    ¬ Information.Factors World.transcript World.personalAdversary :=
  Information.no_decision_from_same_observation
    (x := ⟨t, false⟩) (y := ⟨t, true⟩) rfl (by change false ≠ true; decide)

/-- A predicate of privation needs a positive specification of what is due. -/
def Lack (due actual : X → Prop) (x : X) := due x ∧ ¬ actual x

theorem absence_is_not_itself_a_defect (actual : X → Prop) (x : X) (absent : ¬ actual x) :
    (∃ due, Lack due actual x) ∧ (∃ due, ¬ Lack due actual x) :=
  ⟨⟨fun _ => True, True.intro, absent⟩, ⟨fun _ => False, fun h => h.1⟩⟩

end Logos.Freedom
