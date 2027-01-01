import Logos.Subject

/-!
A finite two-error minor obstruction inspired by the question in Arithmetic
tensor geometry. This is an elementary integer calculation. It uses neither
the manuscript's asymptotic theorem nor a result about number fields.
-/
namespace Logos.Tensor

structure Block where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq

def diagonal (own other : Int) : Block := ⟨own, other, other, own⟩
def det (m : Block) := m.a * m.d - m.b * m.c
def outer (x y u v : Int) : Block := ⟨x*u, x*v, y*u, y*v⟩
def Single (m : Block) := ∃ x y u v, m = outer x y u v

def add (m e : Block) : Block :=
  ⟨m.a + e.a, m.b + e.b, m.c + e.c, m.d + e.d⟩

def scale (q : Int) (e : Block) : Block := ⟨q*e.a, q*e.b, q*e.c, q*e.d⟩

theorem single_zero {m : Block} (h : Single m) : det m = 0 := by
  obtain ⟨x, y, u, v, rfl⟩ := h
  change x*u*(y*v) - x*v*(y*u) = 0
  have e : x*u*(y*v) = x*v*(y*u) := by ac_rfl
  omega

theorem diagonal_det (a b : Int) : det (diagonal a b) = (a-b)*(a+b) := by
  change a*a - b*b = _
  rw [Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_comm b a]
  omega

theorem one_channel_iff {a b : Int} (nz : a + b ≠ 0) :
    Single (diagonal a b) ↔ a = b := by
  constructor
  · intro h
    have z := single_zero h
    rw [diagonal_det, Int.mul_eq_zero] at z
    rcases z with e | e
    · omega
    · exact False.elim (nz e)
  · intro e
    subst b
    exact ⟨a, a, 1, 1, by simp [diagonal, outer]⟩

def Small (m : Block) (H : Nat) : Prop :=
  m.a.natAbs ≤ H ∧ m.b.natAbs ≤ H ∧ m.c.natAbs ≤ H ∧ m.d.natAbs ≤ H

def crossTerm (m e : Block) : Int :=
  (m.a*e.d + e.a*m.d) - (m.b*e.c + e.b*m.c)

theorem expand (m e : Block) :
    det (add m e) = det m + crossTerm m e + det e := by
  simp only [det, add, crossTerm, Int.add_mul, Int.mul_add]
  omega

theorem cross_scale (m e : Block) (q : Int) :
    crossTerm m (scale q e) = q * crossTerm m e := by
  simp only [crossTerm, scale, Int.mul_sub, Int.mul_add, Int.mul_assoc]
  rw [Int.mul_left_comm m.a q, Int.mul_left_comm m.b q]

theorem det_scale (e : Block) (q : Int) : det (scale q e) = q * (q * det e) := by
  simp only [det, scale, Int.mul_sub, Int.mul_assoc]
  rw [Int.mul_left_comm e.a q, Int.mul_left_comm e.b q]

theorem multiple (m e : Block) (q : Int) :
    det (add m (scale q e)) = det m + q * (crossTerm m e + q * det e) := by
  rw [expand, cross_scale, det_scale, Int.mul_add, Int.add_assoc]

theorem product_bound {x y : Int} {a b : Nat} (hx : x.natAbs ≤ a) (hy : y.natAbs ≤ b) :
    (x*y).natAbs ≤ a*b := by
  rw [Int.natAbs_mul]
  exact Nat.mul_le_mul hx hy

theorem mixed_bound {x y s t : Int} {H E : Nat} (hx : x.natAbs ≤ H)
    (hy : y.natAbs ≤ E) (hs : s.natAbs ≤ E) (ht : t.natAbs ≤ H) :
    (x*y+s*t).natAbs ≤ 2*(H*E) := by
  have h1 := product_bound hx hy
  have h2 := product_bound hs ht
  rw [Nat.mul_comm E H] at h2
  have := Int.natAbs_add_le (x*y) (s*t)
  omega

def tolerance (H E : Nat) := 4*(H*E) + 2*(E*E)

theorem perturbation {m e : Block} {H E : Nat} (big : Small m H) (tiny : Small e E) :
    (det (add m e) - det m).natAbs ≤ tolerance H E := by
  rcases big with ⟨ma, mb, mc, md⟩
  rcases tiny with ⟨ea, eb, ec, ed⟩
  have c1 := mixed_bound ma ed ea md
  have c2 := mixed_bound mb ec eb mc
  have cross : (crossTerm m e).natAbs ≤ 4*(H*E) := by
    unfold crossTerm
    have := Int.natAbs_sub_le (m.a*e.d + e.a*m.d) (m.b*e.c + e.b*m.c)
    omega
  have smallDet : (det e).natAbs ≤ 2*(E*E) := by
    unfold det
    have := Int.natAbs_sub_le (e.a*e.d) (e.b*e.c)
    have := product_bound ea ed
    have := product_bound eb ec
    omega
  have combined : det (add m e) - det m = crossTerm m e + det e := by
    rw [expand]; omega
  rw [combined]
  have := Int.natAbs_add_le (crossTerm m e) (det e)
  unfold tolerance
  omega

theorem small_multiple_zero {x q z : Int} (eq : x + q*z = 0) (lt : x.natAbs < q.natAbs) :
    x = 0 := by
  by_cases zero : z = 0
  · rw [zero, Int.mul_zero] at eq; omega
  · have pos : 0 < z.natAbs := Int.natAbs_pos.mpr zero
    have big := Nat.mul_le_mul_left q.natAbs (show 1 ≤ z.natAbs from pos)
    have abs : (q*z).natAbs = x.natAbs := by omega
    rw [Int.natAbs_mul] at abs
    omega

/-- The second error may be arbitrarily large in the ordinary absolute value.
The ordinary error need not be divisible. A single channel still cannot fit. -/
theorem two_error_nonsingular {m e : Block} {q : Int} {H E : Nat}
    (big : Small m H) (tiny : Small e E)
    (visible : tolerance H E < (det m).natAbs)
    (separated : (det m).natAbs + tolerance H E < q.natAbs) (z : Block) :
    det (add (add m e) (scale q z)) ≠ 0 := by
  intro bad
  rw [multiple] at bad
  have err := perturbation big tiny
  have small : (det (add m e)).natAbs < q.natAbs := by omega
  have exactZero := small_multiple_zero bad small
  omega

theorem two_error_obstruction {m e : Block} {q : Int} {H E : Nat}
    (big : Small m H) (tiny : Small e E)
    (visible : tolerance H E < (det m).natAbs)
    (separated : (det m).natAbs + tolerance H E < q.natAbs) (z : Block) :
    ¬ Single (add (add m e) (scale q z)) :=
  fun one => two_error_nonsingular big tiny visible separated z (single_zero one)

theorem example_16_4 {e : Block} (noise : Small e 1) (z : Block) :
    ¬ Single (add (add (diagonal 16 4) e) (scale (2^9) z)) := by
  exact two_error_obstruction (H := 16) (by unfold Small diagonal; decide)
    noise (by decide) (by decide) z

/-- Coordinate restrictions of an outer product are still outer products. -/
def restrict {X Y : Type} (m : X → Y → Int) (i k : X) (j l : Y) : Block :=
  ⟨m i j, m i l, m k j, m k l⟩

def RankOne {X Y : Type} (m : X → Y → Int) :=
  ∃ (f : X → Int) (g : Y → Int), ∀ i j, m i j = f i * g j

theorem restrict_single {X Y : Type} {m : X → Y → Int} (h : RankOne m)
    (i k : X) (j l : Y) : Single (restrict m i k j l) := by
  obtain ⟨f,g,h⟩ := h
  exact ⟨f i, f k, g j, g l, by simp [restrict, outer, h]⟩

/-- Passage from the orbit theorem to the minor obstruction. -/
theorem anonymous_factorization {X : Type} [DecidableEq X] (m : X → X → Int)
    (sym : Subject.Anonymous m) (i j : X) (ne : i ≠ j) (nz : m i i + m i j ≠ 0) :
    RankOne m ↔ ∀ x y, m x y = m x x := by
  constructor
  · intro h
    have e := (Subject.classification m ne).mp sym
    have tile : restrict m i j i j = diagonal (m i i) (m i j) := by
      have h1 := congrFun (congrFun e j) i
      have h2 := congrFun (congrFun e j) j
      simp only [Subject.twoLevels, if_neg (Ne.symm ne), if_true] at h1 h2
      simp [restrict, diagonal, h1, h2]
    have sub := restrict_single h i j i j
    rw [tile] at sub
    have eq := (one_channel_iff nz).mp sub
    intro x y
    have h1 := congrFun (congrFun e x) y
    have h2 := congrFun (congrFun e x) x
    simp [Subject.twoLevels, eq] at h1 h2
    exact h1.trans h2.symm
  · intro h
    exact ⟨fun x => m x x, fun _ => 1, fun x y => by simp [h x y]⟩

end Logos.Tensor
