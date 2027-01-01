import Basis.Answer101
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open JointWitness (base)
open Variant

def fewer := extras.filter (fun i => decide (i ≠ Key.sonAlone))

theorem directCost : fewer.length = 23 ∧ fewer ⊆ otherMenu ∧
    (otherMenu.filter (fun k => decide (k = Key.son ∨ mark k = .contained))).length = 76 ∧
    (otherMenu.filter (fun k => decide (mark k = .context))) = contexts := by
  refine ⟨rfl,?_,rfl,rfl⟩
  intro i m
  obtain ⟨e,d⟩ := List.mem_filter.mp m
  exact List.mem_cons_of_mem _ ((fixedMem i).mpr ⟨((extraMem i).mp e).1,of_decide_eq_true d⟩)

theorem also (v : Setting) (h : v.a.Full) : check v .son :=
  show v.a.begotten v.a.word from (h .t05).1 ▸ (h .t05).2.1

theorem readOther (v) : accept v otherMenu ↔ v.a.Full ∧ accept v fewer := by
  constructor
  · exact fun a => ⟨optimum.2.1 _ a,fun _ m => a _ (directCost.2.1 m)⟩
  rintro ⟨h,e⟩ k m
  rcases List.mem_cons.mp m with rfl|m
  · exact also v h
  obtain ⟨a,d⟩ := (fixedMem k).mp m
  cases c : mark k with
  | contained => exact restore _ a c _ h
  | extra => exact e k (List.mem_filter.mpr ⟨(extraMem k).mpr ⟨a,c⟩,decide_eq_true d⟩)
  | context =>
    have z : k ∈ contexts := by
      unfold mark at c
      split at c <;> first | contradiction | split at c <;> first | contradiction | assumption
    simp only [contexts,List.mem_cons,List.not_mem_nil,or_false] at z
    rcases z with rfl|rfl
    · have l : v.a.ascent ≤ v.a.coming := e .arrive (by decide)
      intro p seat i _
      have u := Option.some.inj (((h .t21) _ l).symm.trans seat)
      exact u ▸ (h .t20).1 i
    · obtain ⟨i,_,_,m,_⟩ := (h .t27).2
      have p : Transport.parent v := e .earlier (by decide)
      exact ((h .t28).1 _ (Transport.first _ p i m)).1

theorem missingOther (k) (m : k ∈ fewer) :
    ∃ w : Setting, w.a.Full ∧ ¬check w k ∧ ∀ j ∈ otherMenu, j ≠ k → check w j := by
  obtain ⟨w,u,g,r⟩ := extraLoss k (List.mem_filter.mp m).1
  refine ⟨w,u,g,?_⟩
  intro j y d
  rcases List.mem_cons.mp y with rfl|t
  · exact also w u
  exact r _ ((fixedMem _).mp t).1 d

theorem exactOther (xs) (m : xs ⊆ otherMenu) :
    (∀ v : Setting, v.a.Full → accept v xs → accept v otherMenu) ↔ fewer ⊆ xs := by
  constructor
  · intro q k a
    obtain ⟨w,g,n,h⟩ := missingOther k a
    apply Classical.byContradiction
    intro d
    exact n (q w g (fun _ p => h _ (m p) (by rintro rfl; exact d p)) k (directCost.2.1 a))
  exact fun t v f s => (readOther v).mpr ⟨f,fun _ b => s _ (t b)⟩

theorem strict : (∀ v, accept v menu → accept v otherMenu) ∧
    ∃ v, accept v otherMenu ∧ ¬accept v menu := by
  constructor
  · intro v h
    exact (readOther v).mpr ⟨all _ h,fun _ m =>
      ((balance v).mp h).2 _ (List.mem_filter.mp m).1⟩
  obtain ⟨v,g,n,h⟩ := extraLoss .sonAlone (by decide)
  refine ⟨v,(readOther v).mpr ⟨g,?_⟩,fun s => n (s _ (by decide))⟩
  intro i m
  obtain ⟨u,t⟩ := List.mem_filter.mp m
  exact h i ((extraMem i).mp u).1 (of_decide_eq_true t)

theorem laterHumanity : ∃ v, accept v menu ∧ ¬asks v .sonAlone := by
  refine ⟨audit .son,(balance _).mpr ⟨keeps _,?_⟩,?_⟩
  · intro i m
    exact keepsExtras _ _ m (by rintro rfl; exact absurd m (by decide))
  · intro u
    exact (by decide : F ≠ J) (u F 2 (.inr (.inr ⟨rfl,.inr ⟨rfl,rfl⟩⟩)))

theorem strictlyWeaker : (∀ v, Plain.accepts v Plain.plan → accept v menu) ∧
    ∃ v, accept v menu ∧ ¬Plain.accepts v Plain.plan := by
  obtain ⟨w,g,n⟩ := laterHumanity
  exact ⟨before,w,g,fun p => n (p .sonAlone (by decide))⟩

end Basis.Role
