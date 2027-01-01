import Logos.Reflection
import Logos.Powers
import Logos.Discipleship

/-!
Connect a one-position test, exact integer factorization, long-run sharing
and the biblical imperative. The final step uses a separate normative seed.
-/
namespace Logos.Fold
open Finite Flow Subject Reflection Powers Rank Discipleship

variable {I : Type} {w : Matrix I} {r : Roster I} {d : Nat}

def repeatLetter (x : I) : (k : Nat) → Word I k
  | 0 => ()
  | k+1 => (x,repeatLetter x k)

theorem cost_unique {a : I → I → Int} {n m : Nat}
    (hn : ExactCost r a n) (hm : ExactCost r a m) : n = m := by
  obtain ⟨Z,us,h,k⟩ := hn.1
  obtain ⟨Y,vs,j,l⟩ := hm.1
  exact Nat.le_antisymm (j ▸ hn.2 Y vs l) (h ▸ hm.2 Z us k)

/-- Nonempty constant tables include the zero case via the empty sum. -/
theorem constant_cost (r : Roster I) (x : I) (c : Int) :
    ExactCost r (fun _ _ => c) (if c = 0 then 0 else 1) := by
  split
  · subst c
    exact ⟨⟨Unit,[],rfl,fun _ _ => 0,fun _ _ => 0,fun _ _ _ _ => rfl⟩,
      fun _ _ _ => Nat.zero_le _⟩
  · rename_i nz
    refine ⟨⟨Unit,[()],rfl,one_suffices r _ (fun _ _ => rfl)⟩,?_⟩
    rintro Z zs ⟨u,v,h⟩
    cases zs with
    | nil => exact False.elim (nz (h x (r.complete x) x (r.complete x)))
    | cons => simp

theorem constant_power_cost (r : Roster I) (x : I) (c : Int) (k : Nat) :
    ExactCost (roster r (k+1)) (power (fun _ _ => c) (k+1)) (if c = 0 then 0 else 1) := by
  have same : power (fun _ _ : I => c) (k+1) = (fun _ _ => c^(k+1)) :=
    funext (fun i => funext (fun j => constant_power _ _ i j))
  rw [same]
  have h := constant_cost (roster r (k+1)) (repeatLetter x (k+1)) (c^(k+1))
  by_cases zero : c = 0
  · simp [zero,Int.pow_succ] at h ⊢
    exact h
  · have nz (l : Nat) : c^l ≠ 0 := by
      induction l with
      | zero => rw [Int.pow_zero]; decide
      | succ l ih =>
        rw [Int.pow_succ]
        exact fun bad => (Int.mul_eq_zero.mp bad).elim ih zero
    simpa [nz,zero] using h

variable [DecidableEq I]

/-- This is the exact cost displayed in the power experiment, for every
strictly positive exponent. Both integer factors may have either sign. -/
theorem trichotomy (r : Roster I) (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    {x y : I} (xy : x ≠ y) (k : Nat) :
    ExactCost (roster r (k+1)) (power (twoLevels a b) (k+1))
      (if a = b then (if a = 0 then 0 else 1) else r.nodes.length^(k+1)) := by
  by_cases same : a = b
  · rw [if_pos same, ← same]
    have eq : twoLevels (X := I) a a = fun _ _ => a := by
      funext i j; simp [twoLevels]
    rw [eq]
    exact constant_power_cost r x a k
  · rw [if_neg same]
    exact anonymous_powers r _ (levels_anonymous a b)
      (by intro i j; unfold twoLevels; split <;> assumption)
      x y (by simp [twoLevels,xy,same]) _

def cast (w : Matrix I) (i j : I) : Int := Int.ofNat (w i j)

omit [DecidableEq I] in
theorem cast_sym (sym : Anonymous w) : Anonymous (cast w) :=
  fun f inv i j => congrArg Int.ofNat (sym f inv i j)

/-- The SAME predicate admits a self-reference test and a dimension test.
The positive transfer may be between any two other people. -/
theorem self_and_rank (row : Row r w d) (sym : Anonymous w) (b : Beyond w) (i : I) :
    Returns r w d i ↔ ∃ Z : Type, ∃ zs : List Z, zs.length < r.nodes.length ∧
      Factors r.nodes r.nodes zs (cast w) := by
  obtain ⟨x,y,ne,h⟩ := b
  rw [exact_equal row sym i ⟨x,y,ne,h⟩,
    exact_dichotomy r _ (cast_sym sym) (fun _ _ => Int.ofNat_nonneg _) ne]
  constructor
  · exact fun e x y => congrArg Int.ofNat (e x y)
  · exact fun e x y => Int.ofNat_inj.mp (e x y)

theorem distributed (row : Row r w d) (sym : Anonymous w) (b : Beyond w) (i : I)
    (test : Returns r w d i) :
    (∀ x y, w x x = w x y ∧ 0 < w x y ∧ r.nodes.length * w x y = d) ∧
      Equivalence.Equilibrates r w d := by
  have eq := forces_equality row sym i test b
  obtain ⟨p,q,ne,h⟩ := b
  have unit (x y : I) : w x y = w p q :=
    (eq x y).symm.trans ((diagonal sym ne x).trans (eq p q))
  have pos : 0 < d := Nat.lt_of_le_of_lt (Nat.zero_le _) (excess row ne h)
  have one (x y : I) : 0 < w x y := by rw [unit x y]; exact h
  have bal := reciprocity_balances row (fun x y => (unit x y).trans (unit y x).symm)
  have reach : Connected w := fun x y => .step .stay (one x y)
  refine ⟨?_,(Equivalence.exact_conditions row pos).mpr ⟨bal,reach⟩⟩
  intro x y
  refine ⟨eq x y,one x y,?_⟩
  rw [← total_const, total_congr r.nodes (g := w x) (fun j _ => (eq x y).symm.trans (eq x j))]
  exact row x

open Joint

/-- An ethical conclusion is explicitly conditional on interpretation,
acceptance, and applicability of the transfer rule. -/
theorem from_one_self (row : Row r w d) (sym : Anonymous w) (b : Beyond w)
    (i : I) (test : Returns r w d i)
    {v : Logic.Meaning} {sw : Switches} (ok : Compatible sw v) (accept : Received v) :
    Equal w ∧ EqualStanding v w := by
  have mass := distributed row sym b i test
  obtain ⟨p,q,ne,h⟩ := b
  have pos : 0 < d := Nat.lt_of_le_of_lt (Nat.zero_le _) (excess row ne h)
  exact ⟨fun x y => (mass.1 x y).1, ((bridge sw v ok accept row pos).mp mass.2).2⟩

end Logos.Fold
