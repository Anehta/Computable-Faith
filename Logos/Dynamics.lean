import Logos.Flow

/-!
Cesàro convergence with an explicit finite error witness, in integer arithmetic.
"state k" is d^k times the actual state, "history k" is d^k times the
sum of states at steps 0,...,k-1. The network may be periodic, asymmetric,
or far from idempotent. Every initial nonnegative rational vector is allowed.
-/
namespace Logos.Dynamics
open Finite Flow

variable {X : Type} (r : Roster X) (w : Matrix X) (d : Nat) (f : X → Nat)

def state : Nat → X → Nat
  | 0 => f
  | k+1 => average r w (state k)

def history : Nat → X → Nat
  | 0 => fun _ => 0
  | k+1 => fun i => d * (history k i + state r w f k i)

def scale (k : Nat) := d ^ k * total r.nodes f

variable {r w d f}

theorem mass_step (bal : Balanced r w d) (g : X → Nat) :
    total r.nodes (average r w g) = d * total r.nodes g := by
  unfold average
  rw [commute r.nodes r.nodes (fun x y => w x y * g y), ← mul_total]
  apply total_congr
  intro y _
  rw [total_mul r.nodes (fun x => w x y)]
  exact congrArg (· * g y) (bal y)

theorem state_mass (bal : Balanced r w d) (f : X → Nat) (k : Nat) :
    total r.nodes (state r w f k) = scale r d f k := by
  induction k with
  | zero => simp [state, scale]
  | succ k ih =>
    rw [state, mass_step bal, ih]
    simp only [scale, Nat.pow_succ, Nat.succ_eq_add_one]
    ac_rfl

theorem history_mass (bal : Balanced r w d) (f : X → Nat) (k : Nat) :
    total r.nodes (history r w d f k) = k * scale r d f k := by
  induction k with
  | zero => simp [history, total_const]
  | succ k ih =>
    rw [history, mul_total, total_add, ih, state_mass bal, ← Nat.succ_mul]
    simp only [scale, Nat.pow_succ, Nat.succ_eq_add_one]
    ac_rfl

theorem average_linear (r : Roster X) (w : Matrix X) (d : Nat)
    (g h : X → Nat) (i : X) :
    average r w (fun j => d * (g j + h j)) i =
      d * (average r w g i + average r w h i) := by
  unfold average
  rw [← total_add, ← mul_total]
  apply total_congr
  intro j _
  rw [← Nat.mul_add, Nat.mul_left_comm]

theorem telescope (r : Roster X) (w : Matrix X) (d : Nat) (f : X → Nat) (i : X) (k : Nat) :
    average r w (history r w d f k) i + d * (d ^ k * f i) =
    d * (history r w d f k i + state r w f k i) := by
  induction k with
  | zero => simp [history, state, average, total_const]
  | succ k ih =>
    rw [history, state, average_linear]
    change d * (average r w (history r w d f k) i + average r w (state r w f k) i) +
      d * (d ^ (k+1) * f i) = d * (d * (history r w d f k i + state r w f k i) +
        average r w (state r w f k) i)
    rw [← Nat.mul_add, Nat.add_right_comm, Nat.pow_succ, Nat.mul_comm (d^k) d,
        Nat.mul_assoc d (d^k), ih]

/-- A single positive summand controls the whole shortfall to the maximum. -/
theorem gap_sum (row : Row r w d) {g : X → Nat} {p : X} (mx : ∀ x, g x ≤ g p)
    {i j : X} (e : 0 < w i j) :
    g p + average r w g i ≤ g j + d * g p := by
  let gap := fun y => w i y * (g p - g y)
  have lower : g p - g j ≤ total r.nodes gap := by
    have h := Nat.mul_le_mul_right (g p - g j) (show 1 ≤ w i j from e)
    rw [Nat.one_mul] at h
    exact Nat.le_trans h (le_total (r.complete j) gap)
  have add : total r.nodes gap + average r w g i = d * g p := by
    unfold average
    rw [← total_add, ← row i, ← total_mul]
    apply total_congr
    intro x _
    change w i x * (g p - g x) + w i x * g x = w i x * g p
    rw [← Nat.mul_add, Nat.sub_add_cancel (mx x)]
  omega

theorem edge_estimate (row : Row r w d) (f : X → Nat) (k : Nat)
    {p i j : X} (mx : ∀ x, history r w d f k x ≤ history r w d f k p)
    (e : 0 < w i j) (b : Nat)
    (bound : history r w d f k p ≤ history r w d f k i + b) :
    history r w d f k p ≤ history r w d f k j + d * b + d * scale r d f k := by
  have gap := gap_sum row mx e
  have up := Nat.mul_le_mul_left d bound
  rw [Nat.mul_add] at up
  have telesc := telescope r w d f i k
  rw [Nat.mul_add d (history r w d f k i)] at telesc
  have err : d * (d ^ k * f i) ≤ d * scale r d f k :=
    Nat.mul_le_mul_left d (Nat.mul_le_mul_left _ (le_total (r.complete i) f))
  omega

/-- For a path of length l the recurrence C(0)=0, C(l+1)=d*C(l)+d suffices. -/
theorem path_estimate (row : Row r w d) {p j : X}
    (path : Walk (fun a b => 0 < w a b) p j) :
    ∃ C : Nat, ∀ (f : X → Nat) (k : Nat),
      (∀ x, history r w d f k x ≤ history r w d f k p) →
      history r w d f k p ≤ history r w d f k j + C * scale r d f k := by
  induction path with
  | stay => exact ⟨0, fun _ _ _ => by simp⟩
  | @step i j _ e ih =>
    obtain ⟨C, h⟩ := ih
    refine ⟨d*C+d, fun f k mx => ?_⟩
    rw [Nat.add_mul, Nat.mul_assoc, ← Nat.add_assoc]
    exact edge_estimate row f k mx e _ (h f k mx)

/-- Select a common bound over a finite family of monotone properties. -/
theorem uniform_bound (r : Roster X) (P : X → Nat → Prop)
    (h : ∀ x, ∃ k, P x k)
    (mono : ∀ x k l, k ≤ l → P x k → P x l) :
    ∃ k, ∀ x, P x k := by
  have aux : ∀ xs : List X, ∃ k, ∀ x ∈ xs, P x k := by
    intro xs
    induction xs with
    | nil => exact ⟨0, by simp⟩
    | cons a xs ih =>
      obtain ⟨k, hk⟩ := h a
      obtain ⟨l, hl⟩ := ih
      refine ⟨k+l, fun y hy => ?_⟩
      rcases List.mem_cons.mp hy with rfl | mem
      · exact mono _ k _ (by omega) hk
      · exact mono _ l _ (by omega) (hl y mem)
  obtain ⟨k, hz⟩ := aux r.nodes
  exact ⟨k, fun x => hz x (r.complete x)⟩

def Cost (r : Roster X) (w : Matrix X) (d : Nat) (p j : X) (C : Nat) :=
  ∀ (f : X → Nat) (k : Nat), (∀ x, history r w d f k x ≤ history r w d f k p) →
    history r w d f k p ≤ history r w d f k j + C * scale r d f k

theorem cost_mono (p j : X) (a b : Nat) (ab : a ≤ b)
    (h : Cost r w d p j a) : Cost r w d p j b :=
  fun f k mx => Nat.le_trans (h f k mx)
    (Nat.add_le_add_left (Nat.mul_le_mul_right _ ab) _)

theorem finite_error (row : Row r w d) (c : Connected w) :
    ∃ C : Nat, ∀ (f : X → Nat) (k : Nat) (i j : X),
    history r w d f k i ≤ history r w d f k j + C * scale r d f k := by
  have per : ∀ p, ∃ C, ∀ j, Cost r w d p j C := fun p =>
    uniform_bound r (Cost r w d p) (fun j => path_estimate row (c p j)) (cost_mono p)
  obtain ⟨C, bound⟩ := uniform_bound r (fun p n => ∀ j, Cost r w d p j n)
    per (fun p a b ab h j => cost_mono p j a b ab (h j))
  refine ⟨C, fun f k i j => ?_⟩
  obtain ⟨p, mx⟩ := maximum r i (history r w d f k)
  exact Nat.le_trans (mx i) (bound p j f k mx)

/-- For ANY precision q, after a horizon independent of the initial distribution,
the time-averaged mass shares at any two nodes differ by at most 1/q.
Cross-multiplication avoids division by zero, even on the zero vector. -/
theorem cesaro_equalization (row : Row r w d) (bal : Balanced r w d)
    (c : Connected w) (q : Nat) :
    ∃ N : Nat, 0 < N ∧ ∀ k ≥ N, ∀ (f : X → Nat) (i j : X),
    q * history r w d f k i ≤ q * history r w d f k j + total r.nodes (history r w d f k) := by
  obtain ⟨C, h⟩ := finite_error row c
  refine ⟨q*C+1, by omega, fun k hk f i j => ?_⟩
  have err := Nat.mul_le_mul_left q (h f k i j)
  rw [Nat.mul_add, ← Nat.mul_assoc] at err
  rw [history_mass bal]
  exact Nat.le_trans err (Nat.add_le_add_left
    (Nat.mul_le_mul_right _ (show q * C ≤ k by omega)) _)

end Logos.Dynamics
