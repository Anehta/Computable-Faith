import Basis.ThreeSignals
namespace Basis.Weight
set_option maxHeartbeats 8400000
set_option maxRecDepth 7800


/- A symmetric thought experiment only. No reliability percentage
is inferred from the verses or prescribed as a belief. -/
def triple (a : Nat) := [a,a,a]
theorem three {a n : Nat} (b : a ≤ n) :
    valid n (triple a) ∧ least n (triple a) = 3*a - 2*n ∧ most n (triple a) = a := by
  simp [valid,triple,least,most,b]
  omega

variable {n a u v : Nat} (h : a ≤ n) (r : 0 < u) (s : 0 < v)
include h r s
theorem cut :
    uniform (triple a) (triple (n-a)) n n u v ↔ 3*n < 4*a := by
  obtain ⟨t,e,_⟩ := three h
  obtain ⟨f,_,d⟩ := three (Nat.sub_le n a)
  rw [guaranteed _ _ t f r s,e,d]
  by_cases q : n = 0
  · simp [q]
    omega
  have k : 0 < n := by omega
  exact ⟨fun g => by have y := Nat.lt_of_mul_lt_mul_right g; omega,
    fun g => Nat.mul_lt_mul_of_pos_right (by omega) k⟩

omit h r s in
theorem reverse (r : 0 < u) (s : 0 < v) :
    exhibits True 10 7 7 7 1 ∧ exhibits True 10 7 7 7 7 ∧
    exhibits False 10 3 3 3 3 ∧ exhibits False 10 3 3 3 1 ∧
    increases 10 10 u v 7 1 ∧ increases 10 10 v u 3 1 := by
  have g := limits True (by decide : 7 ≤ 10) (by decide : 7 ≤ 10) (by decide : 7 ≤ 10)
  have d := limits False (by decide : 3 ≤ 10) (by decide : 3 ≤ 10) (by decide : 3 ≤ 10)
  exact ⟨(g _).mpr (by decide),(g _).mpr (by decide),(d _).mpr (by decide),
    (d _).mpr (by decide),(prior r s _ _).mpr (by decide),(prior s r _ _).mpr (by decide)⟩

theorem better (high : 3*n < 4*a) (fallible : a < n) :
    uniform (triple a) (triple (n-a)) n n u v ∧
    ¬decisive (triple (n-a)) n ∧ exhibits False n (n-a) (n-a) (n-a) (n-a) := by
  have b := Nat.sub_le n a
  refine ⟨(cut h r s).mpr high,?_,(limits False b b b _).mpr (by omega)⟩
  rw [noErrors _ (three b).1 (by omega)]
  simp [triple]
  omega

omit h r s in
theorem eight : uniform (triple 8) (triple 2) 10 10 1 1 ∧
    ¬decisive (triple 2) 10 ∧ exhibits False 10 2 2 2 2 :=
  better (by decide : 8 ≤ 10) (by decide) (by decide) (by decide) (by decide)

end Basis.Weight
