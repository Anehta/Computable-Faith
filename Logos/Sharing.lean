import Logos.Freedom
import Logos.Perspectives

/-!
Three different comparisons. The first ranges over all goals and has no
score. The second uses the least protected role. The third is unanimous
over a class of strictly diminishing marginal scores, not over all scores.
-/
namespace Logos.Sharing
open Capacity Freedom

variable {I X : Type}

def StrictlyExtends (before after : I → X → Prop) :=
  Improves before after ∧ ∃ i x, after i x ∧ ¬ before i x

/-- Every old individual target remains feasible, and some previously
unreachable target becomes feasible. This is an exact characterization. -/
theorem all_persons_all_goals (s t : I → X → Prop) :
    StrictlyExtends s t ↔
    (∀ i g, Feasible (s i) g → Feasible (t i) g) ∧
    (∃ i g, Feasible (t i) g ∧ ¬ Feasible (s i) g) := by
  constructor
  · rintro ⟨h,i,x,new,old⟩
    refine ⟨(order_by_every_goal _ _).mp h,i,(fun z => z = x),⟨x,new,rfl⟩,?_⟩
    rintro ⟨z,hz,rfl⟩
    exact old hz
  · rintro ⟨h,i,g,⟨x,tg,gx⟩,notFeasible⟩
    exact ⟨(order_by_every_goal _ _).mpr h,i,x,tg,fun sx => notFeasible ⟨x,sx,gx⟩⟩

def provide (s : I → X → Prop) (recipient : I) (item : X) :
    I → X → Prop := fun i x => s i x ∨ (i = recipient ∧ x = item)

theorem nonrival (s : I → X → Prop) (i : I) (x : X) (missing : ¬ s i x) :
    StrictlyExtends s (provide s i x) :=
  ⟨fun _ _ h => Or.inl h,i,x,Or.inr ⟨rfl,rfl⟩,missing⟩

/-- One unit is conserved and the worst position strictly improves. -/
theorem least_role (poor richAfter : Nat) (room : poor < richAfter) :
    (poor + 1) + richAfter = poor + (richAfter+1) ∧
    min poor (richAfter+1) < min (poor+1) richAfter := by omega

theorem many_transfers (p r t : Nat) (some : 0 < t) (safe : p + t ≤ r) :
    (p+t)+r = p+(r+t) ∧ min p (r+t) < min (p+t) r := by omega

/-- Exact one-unit transfer criterion. The size of a moral value is not
fixed, but the direction of diminishing marginal returns is substantive. -/
def Diminishing (u : Nat → Nat) :=
  ∀ x y, x < y → u (y+1) + u x < u y + u (x+1)

def Grow (u : Nat → Nat) := ∀ x, u x < u (x+1)

/-- On the unbounded naturals, strictly diminishing *integer* increments
cannot stay positive forever. Never use the unbounded law as an existence
hypothesis. The actual transfer theorem uses only a bounded interval. -/
theorem integer_obstruction (u : Nat → Nat) (d : Diminishing u) (g : Grow u) : False := by
  have bound (n : Nat) : u (n+1) + n + u 0 ≤ u n + u 1 := by
    induction n with
    | zero => simp [Nat.add_comm]
    | succ n ih =>
      have less := d n (n+1) (by omega)
      omega
  have positive := g (u 1)
  have bad := bound (u 1)
  omega

def Marginal (u : Nat → Nat) (cap : Nat) :=
  ∀ x, x+1 < cap → u (x+2) + u x < u (x+1) + u (x+1)

theorem one_unit (u : Nat → Nat) {cap x y : Nat} (curve : Marginal u cap)
    (below : y < cap) (gap : x < y) : u x + u (y+1) < u (x+1) + u y := by
  induction y with
  | zero => omega
  | succ y ih =>
    have step := curve y below
    change u (y+1+1) + u y < _ at step
    by_cases last : x = y
    · subst x; omega
    · have prev := ih (by omega) (by omega)
      omega

theorem transfer (u : Nat → Nat) {cap p r : Nat} (curve : Marginal u cap)
    (t : Nat) (positive : 0 < t) (safe : p + t ≤ r) (bounded : r + t ≤ cap) :
    u p + u (r+t) < u (p+t) + u r := by
  induction t generalizing p r with
  | zero => omega
  | succ t ih =>
    have step := one_unit u (x := p) (y := r+t) curve (by omega) (by omega)
    by_cases last : t = 0
    · subst t; simpa using step
    · have more := ih (p := p+1) (r := r) (by omega) (by omega) (by omega)
      have e : p + (t+1) = p + 1 + t := by omega
      rw [e]
      rw [← Nat.add_assoc r t 1]
      omega

/-- A concrete increasing, strictly concave integer table on [0,4]. -/
def sample (n : Nat) : Nat := n * (9-n)

theorem attainable : Marginal sample 4 ∧ (∀ i, i < 4 → sample i < sample (i+1)) ∧
    sample 0 + sample 4 < sample 2 + sample 2 := by
  refine ⟨?_,?_,by decide⟩
  · intro x h
    have e : x = 0 ∨ x = 1 ∨ x = 2 := by omega
    rcases e with rfl|rfl|rfl <;> decide
  · intro i h
    have e : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    rcases e with rfl|rfl|rfl|rfl <;> decide

/-- Both evaluations are anonymous, but preserving the sum leaves a tie
and a convex score reverses the ranking. -/
theorem anonymous_divergence :
    0+4 = 2+2 ∧ 0*0+4*4 > 2*2+2*2 ∧
    sample 0 + sample 4 < sample 2 + sample 2 := by decide

/-- Without the surplus condition, even maximin need not recommend a gift. -/
theorem overreach : min 2 2 > min 1 3 := by decide

end Logos.Sharing
