import Logos.Finite

/-!
The stationary distribution of a finite, strongly connected, balanced channel.
Only local routing data are fixed. No anonymity of the nodes is assumed.
-/
namespace Logos.Flow
open Finite

universe u
variable {X : Type u}

abbrev Matrix (X : Type u) := X → X → Nat

def Row (r : Roster X) (w : Matrix X) (d : Nat) :=
  ∀ i, total r.nodes (w i) = d

def reverse (w : Matrix X) : Matrix X := fun i j => w j i

def Balanced (r : Roster X) (w : Matrix X) (d : Nat) := Row r (reverse w) d

def Connected (w : Matrix X) := ∀ i j, Walk (fun x y => 0 < w x y) i j

def average (r : Roster X) (w : Matrix X) (f : X → Nat) (i : X) :=
  total r.nodes (fun j => w i j * f j)

def Harmonic (r : Roster X) (w : Matrix X) (d : Nat) (f : X → Nat) :=
  ∀ i, average r w f i = d * f i

def Stationary (r : Roster X) (w : Matrix X) (d : Nat) (f : X → Nat) :=
  Harmonic r (reverse w) d f

def Uniform (f : X → Nat) := ∀ i j, f i = f j

variable {r : Roster X} {w : Matrix X} {d : Nat} {f : X → Nat}

theorem reverse_walk {i j : X} (p : Walk (fun x y => 0 < w x y) i j) :
    Walk (fun x y => 0 < reverse w x y) j i := by
  induction p with
  | stay => exact .stay
  | step _ e ih => exact Walk.chain (.step .stay e) ih

theorem reverse_connected (c : Connected w) : Connected (reverse w) :=
  fun i j => reverse_walk (c j i)

/-- A weighted average at the global maximum forces all positively
weighted successors to have that same value. -/
theorem extreme_propagates (row : Row r w d) (h : Harmonic r w d f)
    {p i j : X} (mx : ∀ x, f x ≤ f p) (hi : f i = f p) (edge : 0 < w i j) :
    f j = f p := by
  refine Nat.le_antisymm (mx j) (Nat.le_of_not_lt ?_)
  intro less
  have bad := total_strict (xs := r.nodes) (f := fun a => w i a * f a)
    (g := fun a => w i a * f p) (fun x _ => Nat.mul_le_mul_left _ (mx x))
    (r.complete j) (Nat.mul_lt_mul_of_pos_left less edge)
  change average r w f i < total r.nodes (fun a => w i a * f p) at bad
  rw [h i, total_mul r.nodes (w i), row i, hi] at bad
  exact Nat.lt_irrefl _ bad

theorem harmonic_rigidity (row : Row r w d) (connected : Connected w)
    (h : Harmonic r w d f) : Uniform f := by
  intro i j
  obtain ⟨p, mx⟩ := maximum r i f
  have all : ∀ z, f z = f p := by
    intro z
    exact Walk.transport (P := fun y => f y = f p) (connected p z) rfl
      (fun _ _ => extreme_propagates row h mx)
  exact (all i).trans (all j).symm

theorem stationary_uniform (bal : Balanced r w d) (c : Connected w)
    (h : Stationary r w d f) : Uniform f :=
  harmonic_rigidity bal (reverse_connected c) h

theorem constant_is_stationary (bal : Balanced r w d) (k : Nat) :
    Stationary r w d (fun _ => k) := by
  intro i
  change total r.nodes (fun j => reverse w i j * k) = d * k
  rw [total_mul r.nodes (reverse w i), bal i]

theorem uniform_iff_balance (k : Nat) (pos : 0 < k) :
    Stationary r w d (fun _ => k) ↔ Balanced r w d := by
  constructor
  · intro h i
    have e := h i
    change total r.nodes (fun j => reverse w i j * k) = d * k at e
    rw [total_mul r.nodes (reverse w i)] at e
    exact Nat.mul_right_cancel pos e
  · exact fun bal => constant_is_stationary bal k

theorem steady_iff_constant (bal : Balanced r w d) (c : Connected w) :
    Stationary r w d f ↔ Uniform f := by
  constructor
  · exact stationary_uniform bal c
  · intro u i
    change total r.nodes (fun j => reverse w i j * f j) = d * f i
    have eq : (fun j => reverse w i j * f j) = (fun j => reverse w i j * f i) := by
      funext j
      rw [u j i]
    rw [eq, total_mul r.nodes (reverse w i), bal i]

theorem uniform_mass (r : Roster X) (u : Uniform f) (i : X) :
    r.nodes.length * f i = total r.nodes f := by
  rw [← total_const]
  exact total_congr r.nodes (fun x _ => u i x)

theorem positive_and_equal (bal : Balanced r w d) (c : Connected w)
    (h : Stationary r w d f) (nonzero : 0 < total r.nodes f) (i j : X) :
    f i = f j ∧ 0 < f j ∧ r.nodes.length * f j = total r.nodes f := by
  have u := stationary_uniform bal c h
  have eq := uniform_mass r u j
  refine ⟨u i j, ?_, eq⟩
  apply Nat.pos_of_ne_zero
  intro zero
  have : f j = 0 := by omega
  rw [this, Nat.mul_zero] at eq
  omega

theorem reciprocity_balances (row : Row r w d) (reciprocal : ∀ i j, w i j = w j i) :
    Balanced r w d := by
  intro i
  exact (total_congr r.nodes (fun j _ => reciprocal j i)).trans (row i)

/-- A decision can pass through an arbitrary intermediary without changing
the net allocation. This is much stronger than permutation invariance. -/
def Idempotent (r : Roster X) (w : Matrix X) (d : Nat) :=
  ∀ i, Stationary r w d (w i)

theorem equal_concern (row : Row r w d) (pos : 0 < d) (bal : Balanced r w d)
    (c : Connected w) (stable : Idempotent r w d) (i j : X) :
    w i i = w i j ∧ 0 < w i j ∧ r.nodes.length * w i j = d := by
  have positive : 0 < total r.nodes (w i) := by rw [row i]; exact pos
  have result := positive_and_equal bal c (stable i) positive i j
  rw [row i] at result
  exact result

/-- Under connectedness and idempotence, row-stochasticity alone removes
dependence on the originator but need not remove a favored beneficiary. -/
theorem one_distribution (row : Row r w d) (c : Connected w)
    (stable : Idempotent r w d) (i k j : X) : w i j = w k j := by
  have harmonic : Harmonic r w d (fun z => w z j) := by
    intro a
    have test := stable a j
    unfold average at test ⊢
    exact (total_congr r.nodes (fun b _ => Nat.mul_comm (w a b) (w b j))).trans test
  exact harmonic_rigidity row c harmonic i k

def biased : Matrix Bool := fun _ j => if j then 2 else 1
def isolated : Matrix Bool := fun i j => if i = j then 3 else 0
def alternating : Matrix Bool := fun i j => if i = j then 0 else 3

theorem without_balance :
    Row pair biased 3 ∧ Connected biased ∧ Idempotent pair biased 3 ∧
    biased false false ≠ biased false true := by
  refine ⟨fun i => ?_, fun i j => .step .stay ?_, fun i j => ?_, by decide⟩
  · cases i <;> decide
  · change 0 < biased i j
    cases i <;> cases j <;> decide
  · cases i <;> cases j <;> decide

theorem without_connection :
    Row pair isolated 3 ∧ Balanced pair isolated 3 ∧ Idempotent pair isolated 3 ∧
    isolated false false ≠ isolated false true := by
  refine ⟨fun i => ?_, fun i => ?_, fun i j => ?_, by decide⟩
  · cases i <;> decide
  · cases i <;> decide
  · cases i <;> cases j <;> decide

theorem without_stability :
    Row pair alternating 3 ∧ Balanced pair alternating 3 ∧ Connected alternating ∧
    alternating false false ≠ alternating false true := by
  refine ⟨fun i => ?_, fun i => ?_, fun i j => ?_, by decide⟩
  · cases i <;> decide
  · cases i <;> decide
  · cases i <;> cases j
    · exact .stay
    · exact .step .stay (by decide)
    · exact .step .stay (by decide)
    · exact .stay

theorem indifference (bal : Balanced r w d) :
    Stationary r w d (fun _ => 0) ∧ total r.nodes (fun _ => 0) = 0 :=
  ⟨constant_is_stationary bal 0, by simp [total_const]⟩

end Logos.Flow
