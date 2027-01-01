import Basis.Direct
import Basis.Single

namespace Basis.Audit
open Cert Canon.Free Variant

structure Ends (v : Setting) : Prop where
  t01 : v.a.goal .t01 := by exact from_principles _ (Test.witness False) .t01
  t02 : v.a.goal .t02 := by exact from_principles _ (Test.witness False) .t02
  t03 : v.a.goal .t03 := by exact from_principles _ (Test.witness False) .t03
  t04 : v.a.goal .t04 := by exact from_principles _ (Test.witness False) .t04
  t05 : v.a.goal .t05 := by exact from_principles _ (Test.witness False) .t05
  t06 : v.a.goal .t06 := by exact from_principles _ (Test.witness False) .t06
  t07 : v.a.goal .t07 := by exact from_principles _ (Test.witness False) .t07
  t08 : v.a.goal .t08 := by exact from_principles _ (Test.witness False) .t08
  t09 : v.a.goal .t09 := by exact from_principles _ (Test.witness False) .t09
  t10 : v.a.goal .t10 := by exact from_principles _ (Test.witness False) .t10
  t11 : v.a.goal .t11 := by exact from_principles _ (Test.witness False) .t11
  t12 : v.a.goal .t12 := by exact from_principles _ (Test.witness False) .t12
  t13 : v.a.goal .t13 := by exact from_principles _ (Test.witness False) .t13
  t14 : v.a.goal .t14 := by exact from_principles _ (Test.witness False) .t14
  t15 : v.a.goal .t15 := by exact from_principles _ (Test.witness False) .t15
  t16 : v.a.goal .t16 := by exact from_principles _ (Test.witness False) .t16
  t17 : v.a.goal .t17 := by exact from_principles _ (Test.witness False) .t17
  t18 : v.a.goal .t18 := by exact from_principles _ (Test.witness False) .t18
  t19 : v.a.goal .t19 := by exact from_principles _ (Test.witness False) .t19
  t20 : v.a.goal .t20 := by exact from_principles _ (Test.witness False) .t20
  t21 : v.a.goal .t21 := by exact from_principles _ (Test.witness False) .t21
  t22 : v.a.goal .t22 := by exact from_principles _ (Test.witness False) .t22
  t23 : v.a.goal .t23 := by exact from_principles _ (Test.witness False) .t23
  t24 : v.a.goal .t24 := by exact from_principles _ (Test.witness False) .t24
  t25 : v.a.goal .t25 := by exact from_principles _ (Test.witness False) .t25
  t26 : v.a.goal .t26 := by exact from_principles _ (Test.witness False) .t26
  t27 : v.a.goal .t27 := by exact from_principles _ (Test.witness False) .t27
  t28 : v.a.goal .t28 := by exact from_principles _ (Test.witness False) .t28
  t29 : v.a.goal .t29 := by exact from_principles _ (Test.witness False) .t29
  t30 : v.a.goal .t30 := by exact from_principles _ (Test.witness False) .t30
  t31 : v.a.goal .t31 := by exact from_principles _ (Test.witness False) .t31

theorem all {v : Setting} (h : Ends v) : v.a.Full := by
  intro i
  cases i with
  | t01 => exact h.t01
  | t02 => exact h.t02
  | t03 => exact h.t03
  | t04 => exact h.t04
  | t05 => exact h.t05
  | t06 => exact h.t06
  | t07 => exact h.t07
  | t08 => exact h.t08
  | t09 => exact h.t09
  | t10 => exact h.t10
  | t11 => exact h.t11
  | t12 => exact h.t12
  | t13 => exact h.t13
  | t14 => exact h.t14
  | t15 => exact h.t15
  | t16 => exact h.t16
  | t17 => exact h.t17
  | t18 => exact h.t18
  | t19 => exact h.t19
  | t20 => exact h.t20
  | t21 => exact h.t21
  | t22 => exact h.t22
  | t23 => exact h.t23
  | t24 => exact h.t24
  | t25 => exact h.t25
  | t26 => exact h.t26
  | t27 => exact h.t27
  | t28 => exact h.t28
  | t29 => exact h.t29
  | t30 => exact h.t30
  | t31 => exact h.t31

def Alternative (k : Key) := ∃ v, Rest v k ∧ Ends v ∧ ¬asks v k

def Recover (k : Key) := ∀ v : Setting, v.a.Full →
  (∀ j, Saving.keep j = true → j ≠ k → asks v j) → asks v k

theorem implicit (k : Key) (h : Direct k) : Recover k :=
  fun v answers _ => h v answers

theorem notRecover (k : Key) (w : Alternative k) : ¬Recover k := by
  obtain ⟨v,r,f,no⟩ := w
  exact fun ok => no (ok _ (all f) (fun j _ ne => remaining r j ne))

theorem notDirect (k : Key) (w : Alternative k) : ¬Direct k :=
  fun h => notRecover k w (implicit k h)

theorem strength {k : Key} (r : Recover k) (v : Setting)
    (h : ∀ j, Saving.keep j = true → j ≠ k → asks v j) :
    v.a.Full ↔ asks v k := by
  refine ⟨fun f => r v f h,?_⟩
  intro p
  apply Saving.sufficient
  intro j keep
  by_cases a : j = k
  · exact a.symm ▸ p
  · exact h _ keep a

end Basis.Audit
