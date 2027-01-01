import Logos.Dynamics
import Logos.Subject

/-!
A finite decision consequence and its limits. We specify the units of
cost and benefit, the aggregation rule and the set of options explicitly.
They do not follow from the descriptive theory of circulation.
-/
namespace Logos.Practice
open Flow Finite Dynamics

variable {X : Type} {r : Roster X} {w : Matrix X} {d : Nat}

theorem many_close_rows {F : X → Nat} (i : X) (k q : Nat)
    (size : q = r.nodes.length * (k + 2))
    (near : ∀ j, q * F j ≤ q * F i + total r.nodes F) :
    (k + 1) * total r.nodes F ≤ q * F i := by
  have h : total r.nodes (fun j => q * F j) ≤
      total r.nodes (fun _ => q * F i + total r.nodes F) :=
    total_mono _ (fun j _ => near j)
  rw [mul_total, total_const, size, Nat.mul_assoc] at h
  have len : 0 < r.nodes.length := by
    have mem := r.complete i
    cases hr : r.nodes with
    | nil => simp [hr] at mem
    | cons => simp
  have can := Nat.le_of_mul_le_mul_left h len
  rw [Nat.succ_mul (k+1)] at can
  rw [size]
  omega

theorem ratio_bound {F : X → Nat} (nonzero : 0 < total r.nodes F) (cost q : Nat)
    (size : q = r.nodes.length * (cost + 2))
    (near : ∀ i j, q * F i ≤ q * F j + total r.nodes F) (i j : X) :
    cost * F i < (cost + 1) * F j := by
  have lo := many_close_rows (r := r) j cost q size (fun a => near a j)
  rw [Nat.succ_mul] at lo
  have slack : cost * total r.nodes F < q * F j := by omega
  have hi := Nat.mul_le_mul_left cost (near i j)
  rw [Nat.mul_add, Nat.mul_left_comm, Nat.mul_left_comm cost q] at hi
  apply Nat.lt_of_mul_lt_mul_left (a := q)
  rw [Nat.succ_mul, Nat.mul_add]
  omega

/-- Remove the dependence on idempotence. A strict net benefit eventually
outweighs cost even when the original vector gives zero weight to the recipient. -/
theorem eventual_help (row : Row r w d) (bal : Balanced r w d) (c : Connected w)
    (pd : 0 < d) (cost benefit : Nat) (gain : cost < benefit) :
    ∃ N, ∀ k ≥ N, ∀ f : X → Nat, 0 < total r.nodes f → ∀ i j,
      cost * history r w d f k i < benefit * history r w d f k j := by
  let q := r.nodes.length * (cost+2)
  obtain ⟨N, pn, bound⟩ := cesaro_equalization row bal c q
  refine ⟨N, fun k hk f pos i j => ?_⟩
  have h : 0 < total r.nodes (history r w d f k) := by
    rw [history_mass bal]
    exact Nat.mul_pos (by omega) (Nat.mul_pos (Nat.pow_pos pd) pos)
  exact Nat.lt_of_lt_of_le (ratio_bound h cost q rfl (bound k hk f) i j)
    (Nat.mul_le_mul_right _ gain)

/-- Two alternatives. "true" means give. Either action is admissible on a tie. -/
def Optimal (F : X → Nat) (i j : X) (cost gain : Nat) (give : Bool) : Prop :=
  if give then cost * F i ≤ gain * F j else gain * F j ≤ cost * F i

theorem enemy_not_excluded (row : Row r w d) (bal : Balanced r w d)
    (c : Connected w) (pd : 0 < d) (cost gain : Nat) (surplus : cost < gain)
    (enemy : X → X → Prop) :
    ∃ N, ∀ k ≥ N, ∀ f : X → Nat, 0 < total r.nodes f → ∀ i j, enemy i j →
      ∀ choice, Optimal (history r w d f k) i j cost gain choice → choice = true := by
  obtain ⟨N, h⟩ := eventual_help row bal c pd cost gain surplus
  refine ⟨N, fun k hk f pos i j _ choice opt => ?_⟩
  cases choice with
  | true => rfl
  | false => exact False.elim (Nat.not_le_of_gt (h k hk f pos i j) opt)

/-- Equal weights alone do not select a costly action with equal gain. -/
theorem equal_cost_tie (F : X → Nat) (u : Uniform F) (i j : X) (v : Nat) :
    Optimal F i j v v true ∧ Optimal F i j v v false := by
  simp [Optimal, u i j]

theorem equality_not_unlimited_sacrifice :
    Uniform (fun _ : Bool => 1) ∧
    Optimal (fun _ => 1) false true 2 1 false ∧
    ¬ Optimal (fun _ => 1) false true 2 1 true := by
  exact ⟨fun _ _ => rfl, by simp [Optimal], by simp [Optimal]⟩

theorem desire_not_duty (desire : X → X → Prop) (i j : X) (want : desire i j) :
    ∃ duty : X → X → Prop, (∀ a b, duty a b ↔ duty b a) ∧
      desire i j ∧ ¬ duty j i :=
  ⟨fun _ _ => False, fun _ _ => Iff.rfl, want, fun h => h⟩

theorem no_double_standard {C : Type} (duty : X → X → C → Prop)
    (σ : X → X) (τ : C → C) (i j : X) (x : C)
    (sym : ∀ a b s, duty a b s ↔ duty (σ a) (σ b) (τ s))
    (ij : σ i = j) (ji : σ j = i) (same : τ x = x) :
    duty i j x ↔ duty j i x := by
  simpa only [ij, ji, same] using sym i j x

/-- Maximizing an attainable, uniquely best reception under a shared policy.
The link between what one does and receives is an empirical constraint. -/
theorem shared_policy {A Policy : Type} (receive give : Policy → A)
    (pref : A → A → Prop) (best : A) (chosen : Policy)
    (unique : ∀ a, pref a best → a = best)
    (available : ∃ p, receive p = best)
    (optimal : ∀ p, pref (receive chosen) (receive p))
    (link : give chosen = receive chosen) : give chosen = best := by
  obtain ⟨p, e⟩ := available
  rw [link]
  exact unique _ (e ▸ optimal p)

theorem diagonal_data_incomplete :
    ∃ a b : Bool → Bool → Bool, (∀ x, a x x = x ∧ b x x = x) ∧ a true false ≠ b true false :=
  ⟨fun i _ => i, fun _ j => j, fun _ => ⟨rfl, rfl⟩, by decide⟩

/-- At each time the network is periodic. Averaging in time matters. -/
def seed : Bool → Nat := fun x => if x then 0 else 1
def flip : Matrix Bool := fun i j => if i = j then 0 else 1

theorem oscillating (k : Nat) :
    state pair flip seed (2*k) false = 1 ∧ state pair flip seed (2*k) true = 0 ∧
    state pair flip seed (2*k+1) false = 0 ∧ state pair flip seed (2*k+1) true = 1 := by
  have step (n : Nat) (b : Bool) :
      state pair flip seed (n+1) b = state pair flip seed n (!b) := by
    cases b <;> simp [state, average, total, pair, flip]
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.mul_succ]
    simp only [step, Bool.not_true, Bool.not_false]
    exact ⟨ih.1, ih.2.1, ih.2.1, ih.1⟩

end Logos.Practice
