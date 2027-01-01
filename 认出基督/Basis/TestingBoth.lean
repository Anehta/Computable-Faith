import Basis.Groups
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400


def separate (s : Probe → Prop) : Links :=
  fun i v => (i = .peter ∧ v = .well) ∨ (s i ∧ v = .court)

theorem paired (s : Probe → Prop) :
    resists (separate s) id 1 ↔ ∃ i, i ≠ Probe.peter ∧ s i := by
  rw [distinct]
  constructor
  · rintro ⟨i,j,d,⟨rfl,_⟩|⟨_,h⟩,b⟩
    · exact ⟨j,Ne.symm d,(b.resolve_left (fun e => by cases e.2)).1⟩
    contradiction
  exact fun ⟨i,d,h⟩ => ⟨_,i,Ne.symm d,.inl ⟨rfl,rfl⟩,.inr ⟨h,rfl⟩⟩

theorem exactPair (r) (s : ∀ i, tested r i) (a : Links) :
    (∀ w, twoScenes w → applies a id 1 r w → named w) ↔ two a := by
  rw [← distinct]
  constructor
  · intro u
    apply Classical.byContradiction
    intro n
    obtain ⟨w,d,b,g⟩ := (complete a id 1 r s False).mpr n
    exact g.mp (u w d.2.2.2.2.1 b)
  exact fun u w x g => (decideAt a id 1 r w s x).mp g u

def blocked (i : Item) : Option Probe :=
  match i with
  | .inl j => some j
  | .inr _ => none

theorem shared (r) (s : ∀ i, tested r i) (a : Links) :
    (∃ w, fixed w ∧ applies a blocked 1 r w ∧ ¬named w) ∧
    (∃ w, fixed w ∧ applies a blocked 1 r w ∧ named w) := by
  obtain ⟨w,f,b,u⟩ := (complete a blocked 1 r s False).mpr (sameSource _ _ rfl)
  obtain ⟨z,g,c,t⟩ := (complete a blocked 1 r s True).mpr (fun _ => trivial)
  exact ⟨⟨w,f,b,u.mp⟩,z,g,c,t.mpr trivial⟩

theorem presupposed (a : Links) (h : two a) (r) (s : ∀ i, tested r i) (w)
    (g : twoScenes w) : applies a id 1 r w ↔ named w :=
  (decideAt a id 1 r w s g).trans ⟨fun p => p ((distinct a).mpr h),fun p _ => p⟩

theorem bothBad (a : Links) (r) (s : ∀ i, tested r i) (n) (g : 2 ≤ n) (q : Prop) :
    ∃ w, fixed w ∧ applies a id n r w ∧ (named w ↔ q) :=
  (complete _ _ _ _ s _).mpr (fun t => (budgetTwo _ _ n g t).elim)

end Basis.Outcomes
