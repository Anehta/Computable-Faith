import Basis.SharpCounts
namespace Basis.Weight
set_option maxHeartbeats 8400000
set_option maxRecDepth 7800


/- No empirical probabilities are assumed. The two conditional
populations may have different sizes. Prior odds are u : v, both
positive. For a joint observation, posterior odds are u*a*m : v*b*n.
The inequalities below use exact integer cross multiplication. -/
variable {n m u v : Nat} (xs ys : List Nat)

def increases (n m u v a b : Nat) :=
    u * (u*a*m + v*b*n) < (u+v) * (u*a*m)

theorem prior (g : 0 < u) (h : 0 < v) (a b : Nat) :
    increases n m u v a b ↔ b*n < a*m := by
  unfold increases
  rw [Nat.mul_add,Nat.add_mul,Nat.add_lt_add_iff_left]
  rw [Nat.mul_assoc v b n,Nat.mul_assoc u a m,← Nat.mul_assoc u,
    ← Nat.mul_assoc v,Nat.mul_comm v u]
  exact ⟨fun k => Nat.lt_of_mul_lt_mul_left k,
    fun k => Nat.mul_lt_mul_of_pos_left k (Nat.mul_pos g h)⟩

def uniform (n m u v : Nat) := ∀ a b,
  attainable n xs a → attainable m ys b → increases n m u v a b

def oneCase (n m u v : Nat) := ∃ a b,
  attainable n xs a ∧ attainable m ys b ∧ increases n m u v a b

def decisive (m : Nat) := ∀ b, attainable m ys b → b = 0
variable (tx : valid n xs) (fy : valid m ys)
include tx fy

theorem guaranteed (g : 0 < u) (h : 0 < v) :
    uniform xs ys n m u v ↔ most m ys * n < least n xs * m := by
  constructor
  · intro p
    exact (prior g h _ _).mp (p _ _ (possible n xs tx).1 (possible m ys fy).2)
  intro p a b t f
  have e := (sharp n xs tx a).mp t
  have d := (sharp m ys fy b).mp f
  exact (prior g h a b).mpr (Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ d.2)
    (Nat.lt_of_lt_of_le p (Nat.mul_le_mul_right _ e.1)))

theorem sometimes (g : 0 < u) (h : 0 < v) :
    oneCase xs ys n m u v ↔ least m ys * n < most n xs * m := by
  constructor
  · rintro ⟨a,b,t,f,p⟩
    have e := (sharp n xs tx a).mp t
    have d := (sharp m ys fy b).mp f
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ d.1)
      (Nat.lt_of_lt_of_le ((prior g h a b).mp p) (Nat.mul_le_mul_right _ e.2))
  exact fun p => ⟨_,_,(possible n xs tx).2,(possible m ys fy).1,(prior g h _ _).mpr p⟩

theorem observed (g : 0 < u) (h : 0 < v) (hm : 0 < m) :
    (∀ a b, attainable n xs a → attainable m ys b → 0 < a+b → increases n m u v a b)
      ↔ most m ys = 0 ∨ most m ys * n < least n xs * m := by
  constructor
  · intro p
    by_cases e : most m ys = 0
    · exact .inl e
    exact .inr ((prior g h _ _).mp (p _ _ (possible n xs tx).1
      (possible m ys fy).2 (by omega)))
  rintro (q|q) a b s t l
  · have d := ((sharp m ys fy b).mp t).2
    have z : b = 0 := by omega
    apply (prior g h _ _).mpr
    rw [z,Nat.zero_mul]
    exact Nat.mul_pos (by omega) hm
  exact (guaranteed xs ys tx fy g h).mpr q a b s t

omit tx in
theorem noErrors (hm : 0 < m) : decisive ys m ↔ 0 ∈ ys := by
  have q : 0 < most m ys ↔ 0 ∉ ys := by
    rw [nonzero m ys hm]
    constructor
    · exact fun h g => Nat.lt_irrefl _ (h _ g)
    intro g a p
    by_cases v : a = 0
    · exact (g (v ▸ p)).elim
    omega
  constructor
  · intro h
    have e := h _ (possible m ys fy).2
    exact Classical.byContradiction (fun t => (show ¬0 < most m ys by omega) (q.mpr t))
  intro r b a
  have u := ((sharp m ys fy b).mp a).2
  have k := mt q.mp (fun d => d r)
  omega

end Basis.Weight
