import Basis.ReferenceSet
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400


/- The comparisons run only from a control to a disputed answer.
No two different items have become equal because their answers agree.
All six comparisons and all error-source assignments stay free. -/
abbrev Item := Sum Probe Venue
abbrev Links := Probe → Venue → Prop

def identity : Item → Prop
  | .inl _ => False
  | .inr _ => True

def passage (a : Links) : Item → Item → Prop
  | .inl i, .inr j => a i j
  | .inl i, .inl j => i = j
  | .inr i, .inr j => i = j
  | .inr _, .inl _ => False

variable {G : Type} (a : Links) (tag : Item → G)

theorem refl (i) : passage a i i := by cases i <;> rfl

theorem trans (i j k) : passage a i j → passage a j k → passage a i k := by
  cases i <;> cases j <;> cases k <;> simp only [passage] <;>
    first | rintro rfl h; exact h | rintro h rfl; exact h | intro _ h; contradiction |
      intro h; contradiction

def hit (z : List G) := ∀ i j, a i j → tag (.inl i) ∈ z ∨ tag (.inr j) ∈ z
def resists (n : Nat) := ∀ z : List G, z.length ≤ n → ¬hit a tag z
def compatible (n : Nat) (q : Prop) := fits (passage a) tag (answer identity q) n

theorem crossing (z) : covers (passage a) tag z identity ↔ hit a tag z := by
  constructor
  · exact fun h i j e => h (.inl i) (.inr j) e id trivial
  intro h i j e x y
  cases i with
  | inr _ => exact (x trivial).elim
  | inl u =>
    cases j with
    | inl _ => exact y.elim
    | inr v => exact h u v e

theorem resistance (n) : robust (passage a) tag identity n ↔ resists a tag n := by
  unfold robust resists
  simp only [crossing]

theorem cost (n) (q) :
    compatible a tag n q ↔ (resists a tag n → q) := by
  unfold compatible
  rw [criterion _ _ _ (refl a) (trans a),resistance]

theorem carries (n) : (∀ q, compatible a tag n q → q) ↔ resists a tag n := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro g
    exact h False ((cost a tag n False).mpr g)
  exact fun h q s => (cost _ _ _ _).mp s h

theorem whenFails (n) (u : ¬resists a tag n) (q) :
    compatible a tag n q := (cost _ _ _ _).mpr (fun h => (u h).elim)

theorem otherwise (n) (u : resists a tag n) (q) :
    compatible a tag n q ↔ q :=
  (cost _ _ _ _).trans ⟨fun h => h u,fun t _ => t⟩

end Basis.Outcomes
