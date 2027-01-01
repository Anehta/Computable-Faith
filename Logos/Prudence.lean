import Logos.Perspectives

/-!
A single decision maker allocates a fixed number of identical units to
positions. The only payoff is u(the amount at the position I will occupy).
Integer weights encode unnormalised probabilities for this single agent.
There is no benefit term for anyone else. Robustness means simultaneous
optimality for every nondecreasing discretely concave utility. It does not
say ordinary rationality obliges anyone to use this decision criterion.
-/
namespace Logos.Prudence
open Finite Flow Perspectives

def gain (u : Nat → Nat) (n : Nat) := u (n+1) - u n
def Concave (u : Nat → Nat) :=
  (∀ n, u n ≤ u (n+1)) ∧ (∀ i j, i ≤ j → gain u j ≤ gain u i)

theorem linear : Concave id := by simp [Concave,gain]; intros; omega
def cap (k i : Nat) := min i k

theorem saturation (k : Nat) : Concave (cap k) := by
  constructor
  · intro n; unfold cap; omega
  · intro i j h; unfold gain cap; omega

theorem accumulated {u : Nat → Nat} (h : Concave u) (n t : Nat) :
    gain u (n+t) * t + u n ≤ u (n+t) ∧ u (n+t) ≤ u n + gain u n * t := by
  induction t with
  | zero => simp
  | succ t ih =>
    have step : u (n+t+1) = u (n+t) + gain u (n+t) := by
      have := h.1 (n+t)
      unfold gain; omega
    have one := h.2 (n+t) (n+t+1) (by omega)
    have two := h.2 n (n+t) (by omega)
    have three := Nat.mul_le_mul_right t one
    rw [← Nat.add_assoc n t 1,Nat.mul_succ,Nat.mul_succ]
    omega

theorem supporting_line {u : Nat → Nat} (h : Concave u) (m n : Nat) :
    u n + gain u m * m ≤ u m + gain u m * n := by
  rcases Nat.le_total m n with ge|le
  · obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le ge
    have := (accumulated h m t).2
    rw [Nat.mul_add]
    omega
  · obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le le
    have := (accumulated h n t).1
    rw [Nat.mul_add]
    omega

theorem touching {u : Nat → Nat} (h : Concave u) {m x : Nat}
    (lo : m ≤ x) (hi : x ≤ m+1) (y : Nat) :
    u y + gain u m * x ≤ u x + gain u m * y := by
  have bound := supporting_line h m y
  rcases (show x = m ∨ x = m+1 by omega) with rfl|rfl
  · exact bound
  · have : u (m+1) = u m + gain u m := by
      have := h.1 m
      unfold gain; omega
    rw [Nat.mul_succ]
    omega

variable {I : Type} {r : Roster I} {μ x : I → Nat} {b : Nat}

def score (r : Roster I) (μ x : I → Nat) (u : Nat → Nat) :=
  total r.nodes (fun i => μ i * u (x i))

def Optimal (r : Roster I) (μ : I → Nat) (b : Nat) (x : I → Nat) (u : Nat → Nat) :=
  ∀ y, total r.nodes y = b → score r μ y u ≤ score r μ x u

def Robust (r : Roster I) (μ : I → Nat) (b : Nat) (x : I → Nat) :=
  total r.nodes x = b ∧ ∀ u, Concave u → Optimal r μ b x u

def Full (μ : I → Nat) := ∀ i, 0 < μ i
def Evenly (x : I → Nat) := ∀ i j, x i ≤ x j + 1
def EvenOn (μ x : I → Nat) := ∀ i j, 0 < μ j → x i ≤ x j + 1
def AtTop (μ x : I → Nat) := ∀ i, 0 < x i → ∀ j, μ j ≤ μ i

/-- Linear utility alone requires every funded position to be maximally
likely. Comparing with one allocation at a most likely position suffices. -/
theorem only_top (cost : total r.nodes x = b)
    (best : Optimal r μ b x id) : AtTop μ x := by
  classical
  intro i hi j
  apply Nat.le_of_not_gt
  intro lt
  obtain ⟨p,high⟩ := maximum r j μ
  have strict : μ i < μ p := Nat.lt_of_lt_of_le lt (high j)
  let y := fun k => hit p k * b
  have eq : total r.nodes y = b := by
    unfold y
    rw [total_mul,unique_hit (r.complete p) r.distinct,Nat.one_mul]
  have full : score r μ y id = μ p * b := by
    unfold score
    have line : ∀ k ∈ r.nodes, μ k * id (y k) = μ p * y k := by
      intro k _
      by_cases e : p = k
      · subst k; rfl
      · simp [y,hit,e]
    rw [total_congr _ line,mul_total,eq]
  have a := best y eq
  rw [full] at a
  have less := total_strict (f := fun k => μ k * x k) (g := fun k => μ p * x k)
    (fun k _ => Nat.mul_le_mul_right _ (high k)) (r.complete i)
    (Nat.mul_lt_mul_of_pos_right strict hi)
  rw [mul_total,cost] at less
  exact Nat.not_le.mpr less a

/-- Any gap of two or more can be improved for a capped utility.
This test needs no comparison of the positive likelihoods. -/
theorem no_gap (cost : total r.nodes x = b)
    (best : ∀ k, Optimal r μ b x (cap k)) : EvenOn μ x := by
  classical
  intro i j pos
  apply Nat.le_of_not_gt
  intro gap
  have ne : i ≠ j := fun e => by subst i; omega
  let y := fun z => if z = i then x z - 1 else if z = j then x z + 1 else x z
  have eq : total r.nodes y = b := by
    have balance : ∀ k ∈ r.nodes, y k + hit i k = x k + hit j k := by
      intro k _
      by_cases e : k = i
      · subst k; simp [y,hit,ne.symm]; omega
      by_cases f : k = j
      · subst k; simp [y,hit,ne,ne.symm]
      · simp [y,hit,e,f,Ne.symm e,Ne.symm f]
    have a := total_congr _ balance
    rw [total_add,total_add,unique_hit (r.complete i) r.distinct,
      unique_hit (r.complete j) r.distinct,cost] at a
    omega
  let k := x j + 1
  have up : ∀ z ∈ r.nodes, μ z * cap k (x z) ≤ μ z * cap k (y z) := by
    intro z _
    apply Nat.mul_le_mul_left
    unfold cap k y
    split
    · rename_i e; subst z; omega
    · split <;> omega
  have gainHere : μ j * cap k (x j) < μ j * cap k (y j) := by
    apply Nat.mul_lt_mul_of_pos_left _ pos
    simp [cap,k,y,ne.symm]
  exact Nat.not_le.mpr (total_strict up (r.complete j) gainHere) (best k y eq)

theorem weighted_line {u : Nat → Nat} (c : Concave u)
    {m x a M : Nat} (le : a ≤ M) (top : 0 < x → M ≤ a)
    (bracket : 0 < a → m ≤ x ∧ x ≤ m+1) (y : Nat) :
    a * u y + (M * gain u m) * x ≤ a * u x + (M * gain u m) * y := by
  by_cases active : 0 < a
  · have bound := Nat.mul_le_mul_left a
      (touching c (bracket active).1 (bracket active).2 y)
    rw [Nat.mul_add,Nat.mul_add,← Nat.mul_assoc a (gain u m),
      ← Nat.mul_assoc a (gain u m)] at bound
    by_cases pos : 0 < x
    · rw [Nat.le_antisymm (top pos) le]; exact bound
    · have z : x = 0 := by omega
      rw [z,Nat.mul_zero] at bound ⊢
      exact Nat.le_trans bound
        (Nat.add_le_add_left (Nat.mul_le_mul_right y (Nat.mul_le_mul_right _ le)) _)
  · have eq : a = 0 := by omega
    by_cases pos : 0 < x
    · have zero : M = 0 := by have := top pos; omega
      simp [zero,eq]
    · have zero : x = 0 := by omega
      simp [zero,eq]

theorem sufficient (cost : total r.nodes x = b) (top : AtTop μ x) (near : EvenOn μ x) :
    Robust r μ b x := by
  refine ⟨cost,?_⟩
  intro u c y byCost
  by_cases any : ∃ i, 0 < μ i
  · obtain ⟨i,hi⟩ := any
    obtain ⟨p,high⟩ := maximum r i μ
    let restricted := fun k => if 0 < μ k then x k else b+1
    obtain ⟨q,low⟩ := minimum r i restricted
    have live : 0 < μ q := by
      have small := low i
      have size := le_total (r.complete i) x
      apply Classical.byContradiction
      intro stop
      simp [restricted,stop,hi] at small
      omega
    have bound : ∀ k ∈ r.nodes, μ k * u (y k) + (μ p * gain u (x q)) * x k ≤
        μ k * u (x k) + (μ p * gain u (x q)) * y k := by
      intro k _
      apply weighted_line c (high k) (fun h => top k h p) _ (y k)
      intro hk
      exact ⟨by simpa [restricted,live,hk] using low k, near k q live⟩
    have t := total_mono _ bound
    rw [total_add,total_add,mul_total _ _ x,mul_total _ _ y,cost,byCost] at t
    exact Nat.le_of_add_le_add_right t
  · have all : ∀ i, μ i = 0 := fun i => Nat.eq_zero_of_not_pos fun h => any ⟨i,h⟩
    simp [score,all]

/-- Complete classification, including zero likelihoods and indivisible goods.
The first condition uses linear utility, the second only truncations. -/
theorem characterization (r : Roster I) (μ x : I → Nat) (b : Nat) :
    Robust r μ b x ↔ total r.nodes x = b ∧ AtTop μ x ∧ EvenOn μ x := by
  constructor
  · rintro ⟨cost,h⟩
    exact ⟨cost,only_top cost (h id linear),no_gap cost (fun k => h _ (saturation k))⟩
  · rintro ⟨cost,t,e⟩
    exact sufficient cost t e

theorem caps_are_complete (r : Roster I) (μ x : I → Nat) (b : Nat) :
    Robust r μ b x ↔ total r.nodes x = b ∧
      Optimal r μ b x id ∧ ∀ k, Optimal r μ b x (cap k) := by
  constructor
  · rintro ⟨cost,h⟩
    exact ⟨cost,h _ linear,fun k => h _ (saturation k)⟩
  · rintro ⟨cost,a,c⟩
    exact sufficient cost (only_top cost a) (no_gap cost c)

theorem enough {x : I → Nat} (near : Evenly x)
    (size : r.nodes.length ≤ total r.nodes x) : ∀ i, 0 < x i := by
  intro i
  apply Nat.lt_of_not_ge
  intro h
  have bound : ∀ j ∈ r.nodes, x j ≤ 1 := fun j _ => by have := near j i; omega
  have strict := total_strict (f := x) (g := fun _ => 1) bound (r.complete i) (show x i < 1 by omega)
  rw [total_const,Nat.mul_one] at strict
  omega

theorem full_classification (positive : Full μ) (size : r.nodes.length ≤ b) :
    Robust r μ b x ↔ total r.nodes x = b ∧ Uniform μ ∧ Evenly x := by
  rw [characterization]
  constructor
  · rintro ⟨cost,top,near⟩
    have e : Evenly x := fun i j => near i j (positive j)
    have all := enough e (cost.symm ▸ size : r.nodes.length ≤ total r.nodes x)
    exact ⟨cost,fun i j => Nat.le_antisymm (top j (all j) i) (top i (all i) j),e⟩
  · rintro ⟨cost,u,near⟩
    exact ⟨cost,fun i _ j => Nat.le_of_eq (u _ _),fun i j _ => near i j⟩

theorem exact_shares {d : Nat} (cost : total r.nodes x = r.nodes.length * d)
    (near : Evenly x) : ∀ i, x i = d := by
  intro i
  rcases Nat.lt_trichotomy (x i) d with h|h|h
  · have upper : ∀ j ∈ r.nodes, x j ≤ d := fun j _ => by have := near j i; omega
    have less := total_strict (f := x) (g := fun _ => d) upper (r.complete i) h
    rw [total_const,cost] at less
    exact (Nat.lt_irrefl _ less).elim
  · exact h
  · have lower : ∀ j ∈ r.nodes, d ≤ x j := fun j _ => by have := near i j; omega
    have more := total_strict (f := fun _ => d) (g := x) lower (r.complete i) h
    rw [total_const,cost] at more
    exact (Nat.lt_irrefl _ more).elim

theorem divisible (positive : Full μ) {d : Nat} (hd : 0 < d) :
    Robust r μ (r.nodes.length * d) x ↔ Uniform μ ∧ ∀ i, x i = d := by
  have size : r.nodes.length ≤ r.nodes.length * d := Nat.le_mul_of_pos_right _ hd
  rw [full_classification positive size]
  constructor
  · rintro ⟨cost,sym,even⟩
    exact ⟨sym,exact_shares cost even⟩
  · rintro ⟨sym,eq⟩
    have e : x = fun _ => d := funext eq
    rw [e]
    exact ⟨total_const _ _,sym,fun _ _ => Nat.le_succ _⟩

theorem two_traces (r : Roster I) (d : Nat) (positive : Full μ) :
    Robust r μ (r.nodes.length * d) x ↔
      total r.nodes x = r.nodes.length * d ∧
      Optimal r μ (r.nodes.length * d) x id ∧ Optimal r μ (r.nodes.length * d) x (cap d) := by
  constructor
  · rintro ⟨cost,h⟩
    exact ⟨cost,h _ linear,h _ (saturation d)⟩
  · rintro ⟨cost,a,c⟩
    have lo : ∀ i, d ≤ x i := by
      intro i
      apply Nat.le_of_not_gt
      intro bad
      have weak : ∀ j ∈ r.nodes, μ j * cap d (x j) ≤ μ j * cap d d :=
        fun j _ => Nat.mul_le_mul_left _ (by unfold cap; omega)
      have lt : μ i * cap d (x i) < μ i * cap d d :=
        Nat.mul_lt_mul_of_pos_left (by unfold cap; omega) (positive i)
      have less := total_strict weak (r.complete i) lt
      exact Nat.not_le.mpr less (c (fun _ => d) (total_const _ _))
    have eq : ∀ i, x i = d := by
      intro i
      refine Nat.le_antisymm (Nat.le_of_not_gt fun h => ?_) (lo i)
      have more := total_strict (f := fun _ => d) (g := x)
        (fun j _ => lo j) (r.complete i) h
      rw [total_const,cost] at more
      exact Nat.lt_irrefl _ more
    have top := only_top cost a
    exact sufficient cost top (fun i j _ => by rw [eq i,eq j]; omega)

end Logos.Prudence
