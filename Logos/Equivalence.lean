import Logos.Perspectives

/-!
Send one unit of attention FORWARD from any starting person a. The integer
vector used here is history for the transpose, so that row sums alone give
the known mass. We do not assume the conclusion, or a uniform start.

For every finite rational Markov channel the time-averaged occupation
frequencies become uniform from every starting point iff it is balanced
and strongly connected. Even ONE sufficiently late accurate observation
for every origin is enough to certify these two structural conditions.
-/
namespace Logos.Equivalence
open Finite Flow Dynamics Perspectives Practice

variable {X : Type} [DecidableEq X]
variable (r : Roster X) (w : Matrix X) (d : Nat)

def visits (a : X) (k : Nat) := history r (reverse w) d (hit a) k

def Close (q k : Nat) :=
  ∀ a i j, q * visits r w d a k i ≤ q * visits r w d a k j + k * d^k

def CloseFrom (q k : Nat) (a : X) :=
  ∀ i j, q * visits r w d a k i ≤ q * visits r w d a k j + k * d^k

def Equilibrates := ∀ q, ∃ N : Nat, 0 < N ∧ ∀ k ≥ N, Close r w d q k

def precision := r.nodes.length * (d+2)

def OneOrigin (a : X) :=
  ∃ k, precision r d * d < k ∧ CloseFrom r w d (precision r d) k a

def SingleTest :=
  ∃ k, precision r d * d < k ∧ Close r w d (precision r d) k

variable {r w d}

theorem mass (row : Row r w d) (a : X) (k : Nat) :
    total r.nodes (visits r w d a k) = k * d^k := by
  have bal : Balanced r (reverse w) d := row
  rw [visits, history_mass bal, scale, unique_hit (r.complete a) r.distinct, Nat.mul_one]

theorem forward_limit (row : Row r w d) (bal : Balanced r w d) (paths : Connected w) :
    Equilibrates r w d := by
  intro q
  have bal' : Balanced r (reverse w) d := row
  obtain ⟨N,pos,h⟩ := cesaro_equalization bal bal' (reverse_connected paths) q
  refine ⟨N,pos,fun k hk a i j => ?_⟩
  have b := h k hk (hit a) i j
  change q * visits r w d a k i ≤ q * visits r w d a k j +
    total r.nodes (visits r w d a k) at b
  rwa [mass row] at b

theorem eventually_once (limit : Equilibrates r w d) : SingleTest r w d := by
  obtain ⟨N,_,h⟩ := limit (precision r d)
  exact ⟨N + precision r d * d + 1,by omega,h _ (by omega)⟩

theorem missed (r : Roster X) (w : Matrix X) (d : Nat) (a : X) (k : Nat) :
    ∀ i, ¬ Walk (fun x y => 0 < w x y) a i →
      state r (reverse w) (hit a) k i = 0 ∧ visits r w d a k i = 0 := by
  induction k with
  | zero =>
    intro i no
    have ne : a ≠ i := by rintro rfl; exact no .stay
    simp [state,hit,ne,visits,history]
  | succ k ih =>
    intro i no
    constructor
    · rw [state,average]
      have vanishes : ∀ j, reverse w i j * state r (reverse w) (hit a) k j = 0 := by
        intro j
        by_cases h : 0 < w j i
        · have out : ¬ Walk (fun x y => 0 < w x y) a j := fun p => no (.step p h)
          rw [(ih j out).1,Nat.mul_zero]
        · simp [reverse, Nat.eq_zero_of_not_pos h]
      simp [vanishes,total_const]
    · have e := (ih i no).2
      unfold visits at e ⊢
      simp [history,e,(ih i no).1]

theorem lower (row : Row r w d) {k : Nat} {a : X}
    (h : CloseFrom r w d (precision r d) k a) (i : X) :
    (d+1) * (k * d^k) ≤ precision r d * visits r w d a k i := by
  have bound := many_close_rows (r := r) (F := visits r w d a k) i d (precision r d) rfl
    (fun j => by rw [mass row]; exact h j i)
  rwa [mass row] at bound

theorem forces_paths (row : Row r w d) (pos : 0 < d) {i : X} (test : OneOrigin r w d i) :
    ∀ j, Walk (fun x y => 0 < w x y) i j := by
  obtain ⟨k,late,close⟩ := test
  intro j
  apply Classical.byContradiction
  intro absent
  have low := lower row close j
  rw [(missed r w d i k j absent).2, Nat.mul_zero] at low
  exact Nat.not_le_of_lt (Nat.mul_pos (Nat.succ_pos d)
    (Nat.mul_pos (show 0 < k by omega) (Nat.pow_pos pos))) low

omit [DecidableEq X] in
theorem no_excess {g t : X → Nat} {m i : X} {q k : Nat}
    (more : d < total r.nodes (reverse w i)) (floor : ∀ j, g m ≤ g j)
    (tel : average r (reverse w) g i ≤ d * (g i + t i))
    (endBound : t i ≤ d^k)
    (near : q * g i ≤ q * g m + k * d^k)
    (low : (d+1) * (k * d^k) ≤ q * g m) :
    k * d^k ≤ q * d * d^k := by
  have h : (d+1)*g m ≤ d*(g i+t i) := calc
    _ ≤ total r.nodes (reverse w i) * g m := Nat.mul_le_mul_right _ more
    _ = total r.nodes (fun j => reverse w i j * g m) := (total_mul _ _ _).symm
    _ ≤ average r (reverse w) g i := total_mono _ (fun j _ => Nat.mul_le_mul_left _ (floor j))
    _ ≤ _ := tel
  have b := Nat.mul_le_mul_left q h
  rw [Nat.succ_mul,Nat.mul_add,Nat.mul_add,Nat.mul_add,
    Nat.mul_left_comm q d (g m),Nat.mul_left_comm q d (g i),
    ← Nat.mul_assoc q d (t i)] at b
  have u := Nat.mul_le_mul_left d near
  rw [Nat.mul_add] at u
  have v := Nat.mul_le_mul_left (q*d) endBound
  rw [Nat.succ_mul] at low
  omega

theorem column_bound (row : Row r w d) (pos : 0 < d) {a : X} (test : OneOrigin r w d a) (i : X) :
    total r.nodes (reverse w i) ≤ d := by
  apply Nat.le_of_not_lt
  intro more
  obtain ⟨k,late,close⟩ := test
  obtain ⟨m,floor⟩ := minimum r i (visits r w d a k)
  have tel := telescope r (reverse w) d (hit a) i k
  have bal : Balanced r (reverse w) d := row
  have ending := le_total (r.complete i) (state r (reverse w) (hit a) k)
  rw [state_mass bal,scale,unique_hit (r.complete a) r.distinct,Nat.mul_one] at ending
  have bad := no_excess more floor (Nat.le.intro tel) ending (close i m)
    (lower row close m)
  exact Nat.not_le_of_lt (Nat.mul_lt_mul_of_pos_right late (Nat.pow_pos pos)) bad

omit [DecidableEq X] in
theorem equal_columns (row : Row r w d) (bound : ∀ i, total r.nodes (reverse w i) ≤ d) :
    Balanced r w d := by
  intro i
  refine Nat.le_antisymm (bound i) (Nat.le_of_not_lt ?_)
  intro smaller
  have bad := total_strict (xs := r.nodes) (f := fun j => total r.nodes (reverse w j))
    (g := fun _ => d) (fun j _ => bound j) (r.complete i) smaller
  have e : total r.nodes (fun j => total r.nodes (reverse w j)) =
      total r.nodes (fun _ => d) := by
    rw [commute r.nodes r.nodes (reverse w)]
    exact total_congr _ (fun j _ => row j)
  exact Nat.ne_of_lt bad e

theorem restrict_test (h : SingleTest r w d) (i : X) : OneOrigin r w d i := by
  obtain ⟨k,late,all⟩ := h
  exact ⟨k,late,all i⟩

/-- A finite, quantitative converse. The positive denominator is essential. -/
theorem one_test_iff (row : Row r w d) (pos : 0 < d) :
    SingleTest r w d ↔ Balanced r w d ∧ Connected w := by
  refine ⟨fun h => ⟨equal_columns row (fun i => column_bound row pos (restrict_test h i) i),
      fun i => forces_paths row pos (restrict_test h i)⟩,
    fun h => eventually_once (forward_limit row h.1 h.2)⟩

theorem exact_conditions (row : Row r w d) (pos : 0 < d) :
    Equilibrates r w d ↔ Balanced r w d ∧ Connected w :=
  ⟨fun h => (one_test_iff row pos).mp (eventually_once h),fun h => forward_limit row h.1 h.2⟩

end Logos.Equivalence
