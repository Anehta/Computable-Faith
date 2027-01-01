import Basis.AlternatingNames
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

theorem uniqueWays (xs) : justOne xs ↔ byOffice ⊆ xs ∨ byLife ⊆ xs := by
  constructor
  · intro h
    have u := notOnly xs h
    have b := mustSource _ u
    have a := constraints _ h
    by_cases d : dates ⊆ xs
    · exact .inl (List.append_subset.mpr ⟨List.append_subset.mpr ⟨b,d⟩,a⟩)
    have i : Entry.identify ∈ xs := Classical.byContradiction fun n => d (startCost xs h n)
    have p : people ⊆ xs := (useBoth xs u).resolve_right (fun g => d g.1)
    have g : withName ⊆ xs := List.append_subset.mpr ⟨b,p⟩
    exact .inr (List.append_subset.mpr ⟨List.append_subset.mpr
      ⟨List.append_subset.mpr ⟨g,a⟩,timeCost _ h⟩,by simp [i]⟩)
  · rintro (d|d) w h
    · exact office w (fun _ m => h _ (d m))
    exact life w (fun _ m => h _ (d m))

theorem lower :
    guarantees withName ∧ justOne byOffice ∧ justOne byLife ∧
      (∀ xs, guarantees xs → 12 ≤ xs.length ∧ (xs.length ≤ 12 → xs.Perm withName)) ∧
      (∀ xs, justOne xs → 17 ≤ xs.length ∧ (xs.length ≤ 17 → xs.Perm byOffice)) := by
  obtain ⟨p,q,t,_,x,y,z,_⟩ := fees
  refine ⟨person,office,life,?_,?_⟩
  · intro xs h
    rcases (combinations _).mp h with d|d
    · rw [←p]; exact Canon.compare x d
    have a := (Canon.compare y d).1
    constructor
    · omega
    intro d0; omega
  · intro xs h
    rcases (uniqueWays _).mp h with d|d
    · rw [←q]; exact Canon.compare y d
    have a := (Canon.compare z d).1
    constructor
    · omega
    intro d0; omega

open Canon.Existence

theorem existence :
    (Canon.Enough (law observe) (Canon.Existence.actual named) (includeA0 withName) ∧
      (includeA0 withName).length = 13 ∧ ∀ ys,
        Canon.Enough (law observe) (Canon.Existence.actual named) ys → 13 ≤ ys.length) ∧
    (Canon.Enough (law observe) (Canon.Existence.actual sole) (includeA0 byOffice) ∧
      (includeA0 byOffice).length = 18 ∧ ∀ ys,
        Canon.Enough (law observe) (Canon.Existence.actual sole) ys → 18 ≤ ys.length) ∧
    Canon.Enough (law observe) (Canon.Existence.actual sole) (includeA0 byLife) ∧
    (includeA0 byLife).length = 20 :=
  ⟨minimum lower.1 (fun _ g => (lower.2.2.2.1 _ g).1),
   minimum lower.2.1 (fun _ g => (lower.2.2.2.2 _ g).1),
   (normal _ _ _).mpr lower.2.2.1,rfl⟩

theorem allAtOnce : ∃ w, (civil w).a.Full ∧ (∀ i, observe w i) ∧ named w ∧ sole w := by
  let w := agreement
  have g (i) : observe w i := by
    cases i with
    | record k => exact realized.2.1 k
    | identify => exact fun _ a => Option.some.inj a
    | time j => exact stored .word True (by decide) (.time j) (by intro e; contradiction)
  exact ⟨w,realized.1,g,person _ (fun _ _ => g _),realized.2.2⟩

end Basis.Bethlehem
