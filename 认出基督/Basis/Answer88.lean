import Basis.Audit88
namespace Basis.CloseRead
open Canon.Free Previous Logos
set_option maxHeartbeats 6500000
set_option maxRecDepth 6000

open Variant
open Inverse (exampleGoals)

def back (k) := ∀ v, fragment v → check v k
def withRest (k) := ∀ v, fragment v → (∀ i ∈ menu, i ≠ k → check v i) → check v k

abbrev sooner : Setting := {model bright False with
  a := {scene bright False with tick := fun t => if t = 3 then 2 else t}}

theorem wrongIndex : fragment sooner ∧ ¬check sooner .trulyDead := by
  constructor
  · intro i m
    simp only [old,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact exampleGoals .t01
    · exact exampleGoals .t02
    · exact exampleGoals .t03
    · exact exampleGoals .t06
    · exact exampleGoals .t07
    · exact exampleGoals .t11
    · exact exampleGoals .t12
    · exact exampleGoals .t13
    · exact exampleGoals .t14
    · have h := exampleGoals .t15
      exact ⟨h.1,h.2.1,by decide,by decide,by decide,h.2.2.2.2.2⟩
    · exact exampleGoals .t16
    · exact exampleGoals .t19
    · exact exampleGoals .t20
    · exact exampleGoals .t21
    · exact exampleGoals .t24
    · exact exampleGoals .t25
    · exact exampleGoals .t26
    · exact exampleGoals .t27
    · exact exampleGoals .t28
    · exact exampleGoals .t29
    · exact exampleGoals .t30
    · exact exampleGoals .t31
  · exact fun h => h J rfl rfl (.inr ⟨rfl,by decide,by decide,by decide⟩)

theorem not_back (k) (h : mark k = .context) : ¬back k := by
  rcases contexts _ h with rfl|rfl|rfl
  · exact fun t => wrongIndex.2 (t _ wrongIndex.1)
  · intro t
    have g : Refund.back .jurisdiction := fun v f => t v f
    have b := (Refund.answer .jurisdiction (by decide)).1.mp g
    contradiction
  · intro t
    have g : Refund.back .dedicated := fun v f => t v f
    have b := (Refund.answer .dedicated (by decide)).1.mp g
    contradiction

theorem answer (k : Key) (a : k ∈ menu) :
    (back k ↔ mark k = .contained) ∧
    (withRest k ↔ mark k ≠ .extra) ∧
    (lost k ↔ mark k = .extra) := by
  have ex (l : lost k) : ¬withRest k := by
    obtain ⟨v,g,no,h⟩ := l
    exact fun u => no (u v g h)
  by_cases x : mark k = .extra
  · have e := extra_loss k ((contains k).mpr ⟨a,x⟩)
    simp [x,e,ex e,show ¬back k from fun t => ex e (fun v f _ => t v f)]
  have w : withRest k := by
    intro v f s
    apply (balance v).mpr _ k a
    exact ⟨f,fun i m => s _ ((contains i).mp m).1
      (by rintro rfl; exact x ((contains i).mp m).2)⟩
  refine ⟨⟨?_,fun e v f => restoreOne v k a e f⟩,
    ⟨fun _ => x,fun _ => w⟩,⟨fun l => (ex l w).elim,fun c => (x c).elim⟩⟩
  intro y
  cases g : mark k with
  | contained => rfl
  | context => exact (not_back k g y).elim
  | extra => exact (x g).elim

theorem cost (k) (m : k ∈ menu) :
    (∀ v, (∀ i ∈ menu, i ≠ k → check v i) → (check v k ↔ fragment v)) ↔
      mark k ≠ .extra := by
  rw [← (answer k m).2.1]
  constructor
  · exact fun e v f r => (e v r).mpr f
  · intro h v r
    constructor
    · intro g
      apply all
      intro i a
      by_cases w : i = k
      · exact w.symm ▸ g
      · exact r _ a w
    · exact fun f => h v f r

theorem extras_exact (xs) (m : xs ⊆ menu) :
    (∀ v, fragment v → accept v xs → accept v menu) ↔ extras ⊆ xs := by
  constructor
  · intro g k a
    obtain ⟨v,f,no,b⟩ := extra_loss k a
    apply Classical.byContradiction
    intro n
    exact no (g _ f (fun _ h => b _ (m h) (by rintro rfl; exact n h)) k ((contains k).mp a).1)
  · exact fun d v f s => (balance v).mpr ⟨f,fun _ h => s _ (d h)⟩

end Basis.CloseRead
