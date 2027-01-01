import Basis.BoardTests
namespace Basis.SixCases
open Anointed LastDay
open Appointment (Fact seven son past out)
set_option maxHeartbeats 8200000
set_option maxRecDepth 5000
noncomputable section
open Classical

abbrev place (v : Appointment.File) : Inquiry :=
  ⟨rewrite v (fun _ => True) (eligible (Appointment.holds v)) True True False,True,True⟩

theorem ready (v) (j) (p : ∀ i ∈ seven, j = Input.date i → Appointment.tells v i) :
    observe (place v) j := by
  cases j with
  | date i =>
    by_cases h : i ∈ seven
    · exact (sameDate _ _ _ _ _ _ false _ h).mpr (p i h rfl)
    · exact enoughScope _ _ _ _ _ _ false (fun _ t => t) _ h
  | law k => exact atTop (place v) trivial trivial trivial trivial trivial (fun _ t _ _ => t) k
  | _ => trivial

theorem skipDay (i) (m : i ∈ seven) (q : Prop) :
    ∃ w, pattern (.date i) q w := by
  let z := fun j : Fact => j ≠ i
  let v := Appointment.trial z q
  have h : Appointment.tells v = z := Appointment.response _ _ (fun g => (g i rfl).elim)
  have p : ¬Appointment.complete z := fun a => a i m rfl
  have e : only (Appointment.holds v) (Appointment.last z q) :=
    steady _ _ (Appointment.cutoff z q)
  have j : Appointment.last z q = son ↔ q := by
    unfold Appointment.last
    by_cases a : q
    · simp [a]
    · simp [a,p,show Appointment.peer ≠ son by decide]
  refine ⟨place v,⟨fun a => j.mp (e.2 _ a).symm,fun a => show eligible (Appointment.holds v) son from (j.mpr a) ▸ e.1⟩,?_,?_,?_⟩
  · intro g y
    have s := j.mpr g
    exact ⟨fun t => (e.2 y t).trans s,fun f => (f.trans s.symm).symm ▸ e.1⟩
  · change ¬check false (place v).file (.date i)
    rw [sameDate _ _ _ _ _ _ _ _ m,h]
    exact fun u => u rfl
  · intro l n
    apply ready
    intro a _ k
    rw [h]
    exact fun r => n (r ▸ k)

theorem allLosses (i) (m : i ∈ path) (q : Prop) : ∃ w, pattern i q w := by
  rcases List.mem_append.mp m with d|a
  · obtain ⟨j,r,rfl⟩ := List.mem_map.mp d
    exact skipDay _ r q
  · obtain ⟨w,_,e⟩ := details i a q
    exact ⟨w,e⟩

theorem freeBlocks (ys : List Input) (m : ys ⊆ path) (a : ∃ i, i ∈ ys) :
    ∀ q : Prop, ∃ w, (title w ↔ q) ∧ (q → unique w) ∧
      (∀ j, j ∉ ys → observe w j) ∧ ¬(∀ i ∈ ys, observe w i) := by
  obtain ⟨i,t⟩ := a
  intro q
  obtain ⟨w,h,u,n,r⟩ := allLosses _ (m t) q
  exact ⟨w,h,u,fun j e => r j (by rintro rfl; exact e t),fun g => n (g i t)⟩

theorem exactPath (xs) : Canon.Enough observe title xs ↔ path ⊆ xs := by
  constructor
  · intro h i m
    obtain ⟨w,n,_,_,s⟩ := allLosses i m False
    apply Classical.byContradiction
    intro d
    exact n.mp (h w (fun _ g => s _ (by rintro rfl; exact d g)))
  · exact fun d w g => enough w (fun _ m => g _ (d m))

theorem existsAll : ∃ w, given w ∧ (∀ j, observe w j) ∧ unique w := by
  let v : Answer := fun _ => True
  refine ⟨model v,modelReady _,?_,signed _ trivial⟩
  intro i
  cases i with
  | date => exact keepDate _ _
  | law k =>
    change principle (question (model v)) k
    rw [all]
    exact fun _ _ _ => trivial
  | _ => trivial

end
end Basis.SixCases
