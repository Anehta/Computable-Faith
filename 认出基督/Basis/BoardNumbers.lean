import Basis.BoardJointPrice
namespace Basis.BoardsTogether
open Anointed LastDay SixCases
open UseTogether (Judge reg honest foreground)
set_option maxHeartbeats 8500000
set_option maxRecDepth 6400
open Canon.Existence
noncomputable section

theorem narrow22 (u : Bool) :
    Canon.Enough (law (entry DirectText.check u)) (actual (goal Previous.fragment u))
      (includeA0 (order DirectText.menu u)) ∧
    (includeA0 (order DirectText.menu u)).length = (if u then 94 else 92) ∧
    ∀ xs, Canon.Enough (law (entry DirectText.check u)) (actual (goal Previous.fragment u)) xs →
      (if u then 94 else 92) ≤ xs.length := by
  cases u <;> exact count _ _ _ UseTogether.local84 _


theorem detail22 (u : Bool) :
    Canon.Enough (law (entry UseTogether.guarded u)) (actual (goal Previous.fragment u))
      (includeA0 (order DirectText.Details.plan u)) ∧
    (includeA0 (order DirectText.Details.plan u)).length = (if u then 98 else 96) ∧
    ∀ xs, Canon.Enough (law (entry UseTogether.guarded u)) (actual (goal Previous.fragment u)) xs →
      (if u then 98 else 96) ≤ xs.length := by
  cases u <;> exact count _ _ _ UseTogether.separate88 _


theorem every31 (u : Bool) :
    Canon.Enough (law (entry Plain.use u)) (actual (goal UseTogether.full u))
      (includeA0 (order Plain.plan u)) ∧
    (includeA0 (order Plain.plan u)).length = (if u then 117 else 115) ∧
    ∀ xs, Canon.Enough (law (entry Plain.use u)) (actual (goal UseTogether.full u)) xs →
      (if u then 117 else 115) ≤ xs.length := by
  cases u <;> exact count _ _ _ UseTogether.every31 _

theorem realized (u : Bool) :
    ∃ w, honest w.file ∧
      (∀ i, entry Plain.use u w i) ∧ goal UseTogether.full u w ∧
      (∀ i, entry DirectText.check u w i) ∧ goal Previous.fragment u w := by
  obtain ⟨w,⟨e,d⟩,s,_⟩ := existsAll
  have p (i) : entry Plain.use u w i := by
    cases i with
    | inl k =>
      change Plain.use (reg w.file) k
      rw [e]; exact JointWitness.All31.accepted k
    | inr k => exact fun _ => s k
  have n (i) : entry DirectText.check u w i := by
    cases i with
    | inl k =>
      change DirectText.check (reg w.file) k
      rw [e]; exact UseTogether.local84.2.2.2 k
    | inr k => exact fun _ => s k
  exact ⟨w,d,p,upper _ _ _ UseTogether.every31 u _ (fun i _ => p i),n,
    upper _ _ _ UseTogether.local84 u _ (fun i _ => n i)⟩
end
end Basis.BoardsTogether
