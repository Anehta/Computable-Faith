import Basis.BoardInputs
namespace Basis.SixCases
open Anointed LastDay
open Appointment (Fact seven son past out)
set_option maxHeartbeats 8200000
set_option maxRecDepth 5000
noncomputable section
open Classical

def given (w : Inquiry) := UseTogether.reg w.file = JointWitness.base ∧ UseTogether.honest w.file
def pattern (i : Input) (q : Prop) (w : Inquiry) :=
    (title w ↔ q) ∧ (q → unique w) ∧ ¬observe w i ∧ ∀ j, j ≠ i → observe w j

theorem signed (v : Answer) : v .finalBoth → unique (model v) := by
  intro p
  exact (LastDay.exactly _ _ _ (ordinary v).1.1 (ordinary v).2).2.mp ((name v).mpr p)

theorem modelReady (v) : given (model v) :=
  ⟨rfl,(knownFacts v).2.2.1⟩

theorem skipLaw (k) (q : Prop) :
    ∃ w, given w ∧ pattern (.law k) q w := by
  obtain ⟨v,d,f,h,l⟩ : ∃ v : Answer, (v .finalBoth ↔ q) ∧ v .first ∧
      exceptOne v k ∧ ¬principle v k := by
    by_cases e : q
    · obtain ⟨a,b,c,d⟩ := inessential k
      exact ⟨_,⟨fun _ => e,fun _ => b⟩,a,c,d⟩
    · obtain ⟨a,b,c⟩ := cannotOmit k
      refine ⟨_,iff_of_false b e,a,c,?_⟩
      intro h
      apply b
      exact finish _ a (fun i => by
        by_cases m : i = k
        · exact m.symm ▸ h
        · exact c i m)
  refine ⟨model v,modelReady v,(name v).trans d,fun g => signed v (d.mpr g),?_,?_⟩
  · change ¬principle (question (model v)) k
    rw [all]
    exact l
  intro j n
  cases j with
  | date => exact keepDate _ _
  | license => exact f
  | law i =>
    change principle (question (model v)) i
    rw [all]
    exact h i (by rintro rfl; exact n rfl)
  | _ => trivial

theorem skipStart (q : Prop) : ∃ w, given w ∧ pattern .license q w := by
  let v := fun i : Case => i = .finalBoth ∧ q
  have e : v .finalBoth ↔ q := ⟨And.right,fun h => ⟨rfl,h⟩⟩
  refine ⟨model v,modelReady v,(name v).trans e,fun g => signed v (e.mpr g),
    fun g => (by decide : Case.first ≠ .finalBoth) g.1,?_⟩
  intro j n
  cases j with
  | date => exact keepDate _ _
  | license => contradiction
  | law i =>
    change principle (question (model v)) i
    rw [all]
    exact fun t _ g => (absurd g.1 (by cases t <;> decide))
  | _ => trivial

abbrev missing (i : Input) (q : Prop) : Inquiry :=
  ⟨rewrite UseTogether.standard (fun _ => True) (fun y => y = son ∧ q)
    (i ≠ .grant) (i ≠ .spirit) False,True,True⟩

theorem skipEvidence (i) (d : i = Input.grant ∨ i = .spirit) (q : Prop) :
    ∃ w, given w ∧ pattern i q w := by
  let w := missing i q
  have a : restricted w := (ordinary (fun _ => q)).2
  have t : question w .finalBoth := by
    intro _ _ g s
    exact (d.elim g s).elim
  refine ⟨w,⟨rfl,fun _ _ e => Option.some.inj e⟩,name (fun _ => q),signed (fun _ => q),?_,?_⟩
  · rcases d with rfl|rfl <;> exact fun h => h rfl
  intro j n
  cases j with
  | date k =>
    refine admitted _ ?_ a _
    intro j m
    exact (sameDate _ _ _ _ _ _ false _ m).mpr
      ((sameDate _ _ _ _ _ _ false _ m).mp (keepDate (fun _ => q) j))
  | law j => exact atTop w trivial trivial trivial trivial trivial t j
  | license => trivial
  | grant => exact Ne.symm n
  | spirit => exact Ne.symm n

theorem details (i) (m : i ∈ method) (q : Prop) :
    ∃ w, given w ∧ pattern i q w := by
  cases i with
  | date j => simp [method] at m
  | license => exact skipStart q
  | grant => exact skipEvidence _ (.inl rfl) q
  | spirit => exact skipEvidence _ (.inr rfl) q
  | law k => exact skipLaw k q

end
end Basis.SixCases
