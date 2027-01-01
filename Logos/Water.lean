import Logos.Contingent

/-!
One cup divisible into TWO equal portions. a is the joint weight of
each correctly labelled state; b the corresponding incorrect weight.
Only u(own portions) enters utility. Equal sharing below is an optimal
action, not an inference to benevolence or an obligation.
-/
namespace Logos.Water
open Finite Prudence Contingent

def matrix (a b : Nat) (s i : Bool) := if s = i then a else b
def equal (_ _ : Bool) := 1
def follow (s i : Bool) := if s = i then 2 else 0
def reverse (s i : Bool) := if s = i then 0 else 2

theorem same_prior (a b : Nat) (i : Bool) :
    marginal pair (matrix a b) i = a + b := by
  cases i <;> simp [marginal,pair,total,matrix,Nat.add_comm]

theorem fixed (a b : Nat) (nonzero : 0 < a + b) (x : Bool → Nat) :
    Robust pair (marginal pair (matrix a b)) 2 x ↔ ∀ i, x i = 1 := by
  have full : Full (marginal pair (matrix a b)) := fun i => (same_prior a b i).symm ▸ nonzero
  have flat : Flow.Uniform (marginal pair (matrix a b)) := fun i j =>
    (same_prior _ _ _).trans (same_prior _ _ _).symm
  exact (divisible (r := pair) (x := x) full (d := 1) (by decide)).trans (and_iff_right flat)

theorem fair (a b : Nat) (s : Bool) (x : Bool → Nat) (u : Nat → Nat) :
    score pair (matrix a b s) x u = a * u (x s) + b * u (x (!s)) := by
  cases s <;> simp [score,pair,total,matrix,Nat.add_comm]

theorem alternatives (s : Bool) (x : Bool → Nat) (budget : total pair.nodes x = 2) :
    (x s = 2 ∧ x (!s) = 0) ∨ (x s = 1 ∧ x (!s) = 1) ∨ (x s = 0 ∧ x (!s) = 2) := by
  cases s <;> simp [pair,total] at budget ⊢ <;> omega

theorem prices (a b : Nat) {u : Nat → Nat} (good : Concave u) :
    a * u 2 + b * u 0 ≤ a * u 1 + b * u 1 ↔ a * gain u 1 ≤ b * gain u 0 := by
  have first : u 1 = u 0 + gain u 0 := by
    have h : u 0 ≤ u 1 := good.1 0
    exact (Nat.add_sub_of_le h).symm
  have second : u 2 = u 1 + gain u 1 := by
    have h : u 1 ≤ u 2 := good.1 1
    exact (Nat.add_sub_of_le h).symm
  simp only [second,first,Nat.mul_add]
  omega

theorem threshold (a b : Nat) {u : Nat → Nat} (good : Concave u) :
    Preferred pair pair (matrix a b) 2 equal u ↔
      a * gain u 1 ≤ b * gain u 0 ∧ b * gain u 1 ≤ a * gain u 0 := by
  rw [← prices a b good,← prices b a good]
  constructor
  · intro h
    have t := one_row h false
    have l := t (follow false) rfl
    have r := t (reverse false) rfl
    rw [fair,fair] at l r
    refine ⟨l,?_⟩
    rw [Nat.add_comm (b * u 2),Nat.add_comm (b * u 1)]
    exact r
  · rintro ⟨ab,ba⟩
    refine ⟨fun _ => rfl,fun p feasibleP => total_mono _ ?_⟩
    intro s _
    change score pair (matrix a b s) (p s) u ≤ score pair (matrix a b s) (equal s) u
    rw [fair,fair]
    rcases alternatives _ _ (feasibleP s) with ⟨x,y⟩|⟨x,y⟩|⟨x,y⟩ <;> rw [x,y]
    · exact ab
    · exact Nat.le_refl _
    · rw [Nat.add_comm (a * u 0),Nat.add_comm (a * u (equal s s))]
      exact ba

theorem nine (u : Nat → Nat) (good : Concave u) :
    Preferred pair pair (matrix 9 1) 2 equal u ↔ 9 * gain u 1 ≤ gain u 0 := by
  rw [threshold _ _ good]
  simp only [Nat.one_mul]
  have dec := good.2 0 1 (by decide)
  omega

theorem live (a b : Nat) (pa : 0 < a) (pb : 0 < b) (p : Bool → Bool → Nat) :
    Flexible pair pair (matrix a b) 2 p ↔ a = b ∧ p = equal := by
  have pos : ∀ s, Full (matrix a b s) := by
    intro s i; unfold matrix; split <;> assumption
  rw [show 2 = pair.nodes.length * 1 from rfl,full_support _ _ _ _ pos (by decide)]
  constructor
  · exact fun ⟨u,h⟩ => ⟨u false false true,funext fun s => funext (h s)⟩
  · rintro ⟨rfl,rfl⟩
    exact ⟨fun _ _ _ => by simp [matrix],fun _ _ => rfl⟩

theorem perfectly_informed (n : Nat) (pos : 0 < n) (p : Bool → Bool → Nat) :
    (Flexible pair pair (matrix n 0) 2 p ↔ p = follow) ∧
    (Flexible pair pair (matrix 0 n) 2 p ↔ p = reverse) := by
  have yes : ∀ s i, 0 < matrix n 0 s i ↔ s = i := by
    intro s i; unfold matrix; split <;> simp_all
  have no : ∀ s i, 0 < matrix 0 n s i ↔ (!s) = i := by
    intro s i; cases s <;> cases i <;> simp [matrix,pos]
  rw [reveals _ _ _ id yes, reveals _ _ _ Bool.not no]
  constructor
  · constructor
    · intro h; funext s i
      by_cases eq : s = i
      · subst i; simpa [follow] using (h s).1
      · simpa [follow,eq] using (h s).2 i eq
    · rintro rfl s; simp [follow]
  · constructor
    · intro h; funext s i
      cases s <;> cases i
      · exact (h false).2 _ (by decide)
      · exact (h false).1
      · exact (h true).1
      · exact (h true).2 _ (by decide)
    · rintro rfl s
      cases s <;> constructor
      · rfl
      · intro i; cases i <;> decide
      · rfl
      · intro i; cases i <;> decide

theorem same_marginals_opposite :
    marginal pair (matrix 2 0) = marginal pair (matrix 0 2) ∧
    marginal pair (matrix 0 2) = marginal pair (matrix 1 1) ∧
    ∀ p, (Flexible pair pair (matrix 2 0) 2 p ↔ p = follow) ∧
         (Flexible pair pair (matrix 0 2) 2 p ↔ p = reverse) ∧
         (Flexible pair pair (matrix 1 1) 2 p ↔ p = equal) := by
  constructor
  · funext i; rw [same_prior,same_prior]
  constructor
  · funext i; rw [same_prior,same_prior]
  intro p
  obtain ⟨x,y⟩ := perfectly_informed 2 (by decide) p
  exact ⟨x,y,(live 1 1 (by decide) (by decide) _).trans (and_iff_right rfl)⟩

theorem compares (a b : Nat) {u : Nat → Nat} (good : Concave u) :
    (a * u 1 + b * u 1 ≤ a * u 2 + b * u 0 ↔ b * gain u 0 ≤ a * gain u 1) ∧
    (a * u 2 + b * u 0 = a * u 1 + b * u 1 ↔ a * gain u 1 = b * gain u 0) := by
  have first : u 1 = u 0 + gain u 0 := (Nat.add_sub_of_le (good.1 0)).symm
  have second : u 2 = u 1 + gain u 1 := (Nat.add_sub_of_le (good.1 1)).symm
  simp only [second,first,Nat.mul_add]
  omega

/-- If a is the more likely weight, following the label is optimal
exactly on the other side of the same threshold, with a tie on the boundary. -/
theorem follow_iff {a b : Nat} (reliable : b ≤ a) {u : Nat → Nat} (good : Concave u) :
    Preferred pair pair (matrix a b) 2 follow u ↔ b * gain u 0 ≤ a * gain u 1 := by
  rw [← (compares a b good).1]
  constructor
  · intro h
    have l := one_row h false (equal false) rfl
    rw [fair,fair] at l
    exact l
  · intro gainful
    have low : b * gain u 1 ≤ a * gain u 0 :=
      Nat.mul_le_mul reliable (good.2 0 1 (by decide))
    have worse := (prices _ _ good).mpr low
    rw [Nat.add_comm (b * u 2),Nat.add_comm (b * u 1)] at worse
    refine ⟨fun s => by cases s <;> rfl,fun p valid => total_mono _ ?_⟩
    intro s _
    change score pair (matrix a b s) (p s) u ≤ score pair (matrix a b s) (follow s) u
    have x : follow s s = 2 := by simp [follow]
    have y : follow s (!s) = 0 := by cases s <;> rfl
    rw [fair,fair,x,y]
    rcases alternatives _ _ (valid s) with ⟨l,r⟩|⟨l,r⟩|⟨l,r⟩ <;> rw [l,r]
    · exact Nat.le_refl _
    · exact gainful
    · exact Nat.le_trans worse gainful

theorem tie {a b : Nat} (reliable : b ≤ a) {u : Nat → Nat} (good : Concave u) :
    (Preferred pair pair (matrix a b) 2 follow u ∧ Preferred pair pair (matrix a b) 2 equal u) ↔
      b * gain u 0 = a * gain u 1 := by
  rw [follow_iff reliable good,threshold _ _ good]
  have h : b * gain u 1 ≤ a * gain u 0 := Nat.mul_le_mul reliable (good.2 0 1 (by decide))
  omega

end Logos.Water
