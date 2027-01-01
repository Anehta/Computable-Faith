import Logos.Binding

/-!
Changing the truth values of unused atoms leaves all active premises true.
A clause is checked by walking its actual syntax and looking up its global
slot. No inference is made from a raw count of references.
-/
namespace Logos.Joint
open Logic

def untouched (editable : Nat) (slots : List Nat) : Expr → Bool
  | .atom i => !(editable.testBit (slots.getD i 0))
  | .neg p => untouched editable slots p
  | .both p q | .either p q | .arrow p q =>
    untouched editable slots p && untouched editable slots q

def FixedOutside (editable : Nat) (v w : Meaning) :=
  ∀ i, editable.testBit i = false → v i = w i

theorem untouched_sound {editable : Nat} {v w : Meaning}
    (same : FixedOutside editable v w) (b : Binding) (p : Expr)
    (check : untouched editable b.slots p = true) :
    p.holds (localMeaning b v) ↔ p.holds (localMeaning b w) := by
  induction p with
  | atom i =>
    simp only [untouched,Bool.not_eq_true'] at check
    exact Iff.of_eq (same _ check)
  | neg p ih => exact not_congr (ih check)
  | both p q ip iq =>
    have t := Bool.and_eq_true _ _ |>.mp check
    exact and_congr (ip t.1) (iq t.2)
  | either p q ip iq =>
    have t := Bool.and_eq_true _ _ |>.mp check
    exact or_congr (ip t.1) (iq t.2)
  | arrow p q ip iq =>
    have t := Bool.and_eq_true _ _ |>.mp check
    exact ⟨fun f h => (iq t.2).mp (f ((ip t.1).mpr h)),
           fun f h => (iq t.2).mpr (f ((ip t.1).mp h))⟩

def stable (xs : List Binding) (editable : Nat) :=
  xs.all fun b => b.argument.premises.all (untouched editable b.slots)

theorem preserve {xs : List Binding} {editable : Nat} {v w : Meaning}
    (same : FixedOutside editable v w) (ok : jointly xs v)
    (check : stable xs editable = true) : jointly xs w := by
  intro b hb p hp
  have guard := List.all_eq_true.mp (List.all_eq_true.mp check b hb) p hp
  exact (untouched_sound same b p guard).mp (ok b hb p hp)

def asks (b : Binding) (slot : Nat) :=
  match b.argument.goal with
  | .atom i => b.slots.getD i 0 == slot
  | _ => false

theorem asks_sound {b : Binding} {slot : Nat} (v : Meaning)
    (ok : asks b slot = true) : b.argument.goal.holds (localMeaning b v) ↔ v slot := by
  unfold asks at ok
  cases h : b.argument.goal <;> rw [h] at ok <;> try contradiction
  simp only [beq_iff_eq] at ok
  simp only [Expr.holds,localMeaning,ok]

end Logos.Joint
