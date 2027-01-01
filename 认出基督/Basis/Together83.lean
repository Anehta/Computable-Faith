import Basis.TableChecks
import Basis.Choice83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Replies
noncomputable section

theorem anchor (i) : check JointWitness.base i := by
  have a := UseTogether.local84.2.2.2
  by_cases b : i ∈ change
  · exact before _ (fun j _ => a j) i (size.2.2.2 b)
  rw [ordinary _ _ b]; exact a i

theorem cost22 (v) :
    Combine.price check fragment menu v 95 ∧
    Combine.price check ordered chronological v 96 :=
  ⟨Combine.amount _ _ anchor _ _ all (fun _ h =>
    (Canon.compare size.2.1 ((exact _).mp h)).1),
   Combine.amount _ _ anchor _ _ inOrder.2.2.1 (fun _ h =>
    (Canon.compare inOrder.2.1 ((orderedPrice _).mp h)).1)⟩

theorem identically (q : Prop) : ∃ w, full w ∧ unmixed w ∧
    (∀ k, check (reg w) k) ∧ (∀ k, Role.check (reg w) k) ∧
    Erase.sharedBackground w ∧ (named w ↔ q) := by
  let w := model JointWitness.base
  obtain ⟨_,u,e,a,_⟩ := attach JointWitness.base
  have k : Bethlehem.clear w.a.h.christ w.a.r := e (.inl .knowledge)
  have d : elsewhere w :=
    ((lastStep w ⟨.well,speech (x w) (named w) w.d .well (fun i _ => e (.inr i))⟩
      (e (.inr .honest))).mp (e (.inr .discerning))).2
  have b : Erase.sharedBackground w := ⟨fun i _ _ => e i,fun i _ => k i,d⟩
  exact ⟨Erase.overwrite w q,Plain.ready _ (fun i _ => JointWitness.All31.accepted i),
    u,anchor,Role.every,Erase.fixed _ _ b,Erase.what _ _⟩

theorem combineTable (w : Inquiry) (s : accept (reg w) menu)
    (a : (∃ c p v, Sight.firstTen w v ∧ ∀ j, Sight.Table.selfData w c p j) ∨
     (∃ c p, Sight.sent w ∧ ∀ j, Sight.Table.msgData w c p j)) :
    fragment (reg w) ∧ named w := ⟨all _ s,Sight.Table.joined w (all _ s) a⟩

theorem tableCount : menu.length + 10 + Sight.Table.checks.length + 1 = 98 ∧
    chronological.length + 10 + Sight.Table.checks.length + 1 = 99 := ⟨rfl,rfl⟩

end
end Basis.Rooted
