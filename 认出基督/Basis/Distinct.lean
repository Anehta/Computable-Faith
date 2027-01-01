import Basis.FixedRecord

/-! Two satisfiable backgrounds for the ten-question check. These are
formal valuations built over the older sorts. F is a toy value of
Variant.Position; there is no assignment of Solomon to a divine person.
-/
namespace Basis.TenMore
open Variant Threefold
set_option maxHeartbeats 6000000
set_option maxRecDepth 7000

def change : Setting :=
  {good with a := {good.a with throne := fun t => if t = 2 then some F else good.a.throne t}}

theorem stays : asks change .succession := by
  intro p t head next
  change (if t = 2 then some F else good.a.throne t) = some p at head
  change (if t + 1 = 2 then some F else good.a.throne (t+1)) = some p
  by_cases eq : t = 2
  · subst t
    obtain rfl : F = p := Option.some.inj head
    exact (next.elim (by decide : ¬(false = true))
      (fun v => (by decide : F ≠ J) v.1)).elim
  · rw [if_neg eq] at head
    by_cases u : t+1=2
    · have n : t = 1 := by omega
      rw [n] at head
      exact Option.noConfusion (show none = some p from head)
    · rw [if_neg u]
      exact Basis.Test.witness False .succession _ _ head next

theorem initial : Ready change := by
  intro i
  have h := Basis.Test.witness False i
  cases i <;> rename_i j <;> cases j <;> first | exact h | exact stays

abbrev sample (v : Setting) := Supplement.everyone (Casebook.embed v)

theorem twoPeople : previous (sample change) := by
  refine ⟨F,by change F ≠ J; decide,⟨2,?_⟩,⟨(),trivial⟩⟩
  unfold Fusion.roll
  split
  · rfl
  · rename_i n; exact (n rfl).elim

theorem onePerson : onlyPast (sample good) := by
  rintro z ⟨t,e⟩
  unfold Fusion.roll at e
  have r : (sample good).world.song = (sample good).world.b.m .exalted := rfl
  rw [if_pos r] at e
  change (good.a.throne t).map id = some z at e
  by_cases k : 6 ≤ t <;> simp [good,model,scene,bright,k] at e
  exact e.symm

theorem allOld (v) (h : Ready v) :
    (∀ i, Plain.use v i) ∧ (∀ i, Short.useAt v i) ∧ v.a.Full ∧
    (∀ i, test (sample v) i) ∧ found (sample v) := by
  have a := Price113.already _ h
  have b (i) := Short.shift _ (fun _ _ => a _) _ (a i)
  have c := from_principles _ h
  have t (i) : test (sample v) i := by
    cases i with
    | ascend => exact (c .t19).1
    | alive => exact b .report (c .t19).1
    | forever => exact b .permanent
    | honor => exact h .honor
    | enter => exact h .installation
    | reign => exact h .succession
    | song => rfl
    | oath => rfl
    | retain => exact fun _ _ _ _ => trivial
    | _ => trivial
  exact ⟨a,b,c,t,make _ t⟩

theorem old_complete :
    (∀ i, Plain.use change i) ∧ (∀ i, Short.useAt change i) ∧ change.a.Full ∧
    ∀ (f : Ticket → Prop) (q : Prop),
      (∃ h, h.body.story = sample change ∧ extra h = f ∧
          (Named.named h ↔ q) ∧ (Named.combined h ↔ q)) ↔ ((∀ i, f i) → q) := by
  obtain ⟨a,b,c,_,d⟩ := allOld _ initial
  exact ⟨a,b,c,fun f q => fixed _ f q d twoPeople⟩

theorem issue (h : Named.Hearing) (g : h.body.story = sample good)
    (w : Portfolio.royalOnly h.body.usage) (k : ∀ i, i ≠ .transfer → extra h i) :
    Named.transfer h ↔ Named.named h := by
  have p : found (sample good) := (allOld good (Basis.Test.witness False)).2.2.2.2
  exact danger h (g.symm ▸ onePerson) w k (g.symm ▸ p)

end Basis.TenMore
