import Basis.UsageJointPrice
namespace Basis.UseTogether
open Anointed LastDay
open Appointment (Fact seven son out past peer)
set_option maxHeartbeats 10000000
set_option maxRecDepth 7400
open Previous

theorem local84 : foreground DirectText.check fragment DirectText.menu := by
  refine ⟨DirectText.exact,DirectText.size.2.1,fun _ f => f .t21 (by decide),?_⟩
  exact fun i => DirectText.narrower _ (fun k _ => JointWitness.accepted k) i (JointWitness.accepted i)

theorem read88 : foreground CloseRead.check fragment CloseRead.menu :=
  ⟨CloseRead.exact,CloseRead.size.2.1,fun _ f => f .t21 (by decide),JointWitness.accepted⟩

def full (v : Setting) := v.a.Full

theorem every31 : foreground Plain.use full Plain.plan :=
  ⟨Plain.exact,Plain.once,fun _ f => f .t21,JointWitness.All31.accepted⟩

open DirectText.Details
open Classical

def guarded : Judge Token := fun v j => j ∈ plan → law v j
theorem separate88 : foreground guarded fragment plan := by
  refine ⟨?_,DirectText.Details.count.2.2.2,fun _ f => f .t21 (by decide),?_⟩
  · intro xs
    constructor
    · intro h
      let ys := xs.filter (fun j : Token => @decide (j ∈ DirectText.Details.plan) (Classical.propDecidable _))
      have sub : ys ⊆ plan := fun i m => @of_decide_eq_true (i ∈ plan) (Classical.propDecidable _) (List.mem_filter.mp m).2
      have a : enough ys := fun v s => h v
        (fun i p q => s i (List.mem_filter.mpr ⟨p,@decide_eq_true (i ∈ plan) (Classical.propDecidable _) q⟩))
      exact fun _ t => (List.mem_filter.mp ((DirectText.Details.exact ys sub).mp a t)).1
    · exact fun d v h => amount.1 v (fun i m => h i (d m) m)
  · exact fun i m => (together _).mpr (fun k _ => local84.2.2.2 k) i m

def costWithA0 (n : Nat) (b u : Bool) (k : Anointed.King) :=
  n + number b u k + 1

theorem rows (b u k) :
    (list DirectText.menu b u k).length + 1 = costWithA0 84 b u k ∧
    (list plan b u k).length + 1 = costWithA0 88 b u k ∧
    (list CloseRead.menu b u k).length + 1 = costWithA0 88 b u k ∧
    (list Plain.plan b u k).length + 1 = costWithA0 107 b u k := by
  rw [(size _ b u local84.2.1 k).2,(size _ b u separate88.2.1 k).2,
    (size _ b u read88.2.1 k).2,(size _ b u every31.2.1 k).2]
  exact ⟨rfl,rfl,rfl,rfl⟩

theorem minima (b u) :
    (∀ xs, price DirectText.check fragment b u xs → 84 + add u ≤ xs.length) ∧
    (∀ xs, price guarded fragment b u xs → 88 + add u ≤ xs.length) ∧
    (∀ xs, price CloseRead.check fragment b u xs → 88 + add u ≤ xs.length) ∧
    (∀ xs, price Plain.use full b u xs → 107 + add u ≤ xs.length) :=
  ⟨fun _ h => (lower _ _ _ local84 b u _ h).1,
   fun _ h => (lower _ _ _ separate88 b u _ h).1,
   fun _ h => (lower _ _ _ read88 b u _ h).1,
   fun _ h => (lower _ _ _ every31 b u _ h).1⟩

theorem onEarth (b u) :
    let C := Anointed.King.cyrus
    Canon.Enough (Canon.Existence.law (entry DirectText.check b))
      (Canon.Existence.actual (target fragment u))
      (Canon.Existence.includeA0 (list DirectText.menu b u C)) ∧
    Canon.Enough (Canon.Existence.law (entry guarded b))
      (Canon.Existence.actual (target fragment u))
      (Canon.Existence.includeA0 (list plan b u C)) ∧
    Canon.Enough (Canon.Existence.law (entry Plain.use b))
      (Canon.Existence.actual (target full u))
      (Canon.Existence.includeA0 (list Plain.plan b u C)) :=
  ⟨(UseTogether.count _ _ _ local84 b u).1,(UseTogether.count _ _ _ separate88 b u).1,
    (UseTogether.count _ _ _ every31 b u).1⟩

end Basis.UseTogether
