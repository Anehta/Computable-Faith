import Basis.FiveQuestions
namespace Basis.Anonymous
open Verdict
open Appointment (Fact seven)
set_option maxHeartbeats 7800000
set_option maxRecDepth 6800

variable {X : Type} (x y : X)
def fail (i : Principle) : Rule X :=
  match i with
  | .names => fun z _ => z ≠ x
  | .add => fun _ a => bounded a
  | .remove => fun _ a => ∀ t, a t
  | .yes => fun _ _ => False
  | .no => fun _ _ => True

theorem properties (d : y ≠ x) (i j) (n : j ≠ i) :
    ask (fail x i) j := by
  cases i with
  | names =>
    cases j with
    | names => contradiction
    | add => exact fun _ _ _ _ h => h
    | remove => exact fun _ _ _ h => h
    | yes => exact ⟨y,blank,d⟩
    | no => exact ⟨x,full,fun h => h rfl⟩
  | add =>
    cases j with
    | names => exact fun _ _ _ h => h
    | add => contradiction
    | remove =>
      rintro _ _ _ ⟨m,g⟩
      exact ⟨m,fun t u h => g t u h.1⟩
    | yes => exact ⟨x,blank,0,fun _ _ => id⟩
    | no => exact ⟨x,full,fun ⟨m,g⟩ => g m (Nat.le_refl m) trivial⟩
  | remove =>
    cases j with
    | names => exact fun _ _ _ h => h
    | add => exact fun _ _ _ s h t => s t (h t)
    | remove => contradiction
    | yes => exact ⟨x,full,fun _ => trivial⟩
    | no => exact ⟨x,blank,fun h => h 0⟩
  | yes =>
    cases j with
    | names => exact fun _ _ _ h => h
    | add => exact fun _ _ _ _ h => h
    | remove => exact fun _ _ _ h => h
    | yes => contradiction
    | no => exact ⟨x,blank,id⟩
  | no =>
    cases j with
    | names => exact fun _ _ _ h => h
    | add => exact fun _ _ _ _ h => h
    | remove => exact fun _ _ _ h => h
    | yes => exact ⟨x,blank,trivial⟩
    | no => contradiction

theorem omits (d : y ≠ x) (i) : ¬ask (fail x i) i := by
  cases i with
  | names => exact fun p => p y x full d rfl
  | add =>
    intro p
    obtain ⟨m,h⟩ := p x blank full (fun _ _ => trivial) ⟨0,fun _ _ => id⟩
    exact h m (Nat.le_refl m) trivial
  | remove => exact fun p => (p x full 0 (fun _ => trivial) 0).2 rfl
  | yes => exact fun ⟨_,_,h⟩ => h
  | no => exact fun ⟨_,_,h⟩ => h trivial

theorem notNamed (a : Calendar) (u : lasts a) (h : ∃ t, ¬a t) (j) (m : j ∈ four) :
    ¬fail x j x a := by
  cases j with
  | names => exact fun n => n rfl
  | add => exact fun g => (never _).mpr g (beyond a u)
  | remove =>
    obtain ⟨t,k⟩ := h
    exact fun f => k (f t)
  | yes => exact id
  | no => exact absurd m (by decide)

theorem notOnly (d : y ≠ x) (r : X → Calendar) (u : lasts (r x)) (h : ∃ t, ¬r x t) (j) :
    ¬LastDay.isOnly x (fun z => fail x j z (r z)) := by
  intro g
  by_cases a : j = .no
  · subst j
    exact d ((g y).mp trivial)
  · exact notNamed x _ u h j (by cases j <;> first | decide | contradiction) ((g x).mpr rfl)

end Basis.Anonymous
