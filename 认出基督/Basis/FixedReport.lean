import Basis.AnyReport

/-! Given the vector, freeze the ENTIRE report before choosing the
truth of the conclusion. The unaltered archive includes both the
recorded and the actual utterance fields and the source's judgments. -/
namespace Basis.Bethlehem.Prescribe
open Appointment (son past peer out)
open Components (Part check)
set_option maxHeartbeats 9600000
set_option maxRecDepth 8200
noncomputable section
open Classical

variable (p : Answers)

def refusal (c : Claim X) := c = (.birth,out) ∨ (p .knowledge ∧ ¬fact (all p) c)

abbrev account : Report X where
  Speech := Bool
  first := false
  repeated := if p .retold then false else true
  term _ := label p
  about b := if b then retold p else first p
  found := found p
  eighth := eighth p
  meaning _ := meaning p
  heard _ := hearing p
  entrusted b := if b then (.birth,out) else origin p
  occurs b := if b then True else p .event
  commissioned b := if b then ¬p .honest else p .commission
  rejects := refusal p
  office t := t ≠ out
  born t := t ≠ out

abbrev build (q : Prop) := bld (holds q) (account p)

theorem identified (q) : named (build p q) ↔ q :=
  ⟨fun h => Or.resolve_left h (fun d => d rfl),fun y => .inr y⟩

theorem actualEq (q c) : actual (holds q) (account p) c ↔ fact q c := by
  rcases c with ⟨k,_⟩
  cases k <;> rfl

theorem honest : sincere (account p) ↔ p .honest := by
  constructor
  · intro h
    exact Classical.byContradiction fun n => h true trivial n (.inl rfl)
  intro h b
  change Bool at b
  cases b with
  | true => exact fun _ n => (n h).elim
  | false =>
    change p .event → p .commission → ¬refusal p (origin p)
    rintro a u (e|⟨k,m⟩)
    · exact refers p (congrArg Prod.snd e)
    exact m (weakest p h k a u)

theorem knowledge (q : Prop) (h : all p → q) : clear (holds q) (account p) ↔ p .knowledge := by
  constructor
  · intro t
    have d : ¬actual (holds q) (account p) (.office,out) := fun n => n rfl
    exact ((t _ d).resolve_left (by decide)).1
  intro k c no
  right
  refine ⟨k,fun f => no ((actualEq _ _ _).mpr ?_)⟩
  rcases c with ⟨i,z⟩
  cases i with
  | finalKing => exact f.imp_right h
  | _ => exact f

theorem repeats : (account p).repeated = (account p).first ↔ p .retold := by
  by_cases d : p .retold <;> simp [account,d]

theorem pointing : (account p).about (account p).repeated = found p ↔ p .pointing := by
  have x : (account p).about (account p).repeated = retold p := by
    by_cases d : p .retold <;> simp [account,d,first,next]
  rw [x]
  exact retained _ _

theorem pattern (q : Prop) (h : all p → q) (i) : check (build p q) i ↔ p i := by
  cases i with
  | word => exact word p
  | retold => exact repeats p
  | pointing => exact pointing p
  | child => exact retained _ _
  | naming => exact retained _ _
  | sense => exact sense p
  | event | commission => rfl
  | copyWhat | gaveWhat => exact eq_comm.trans (retainedKind _ _)
  | copyWho | gaveWho => exact eq_comm.trans (retained _ _)
  | honest => exact honest p
  | knowledge => exact knowledge p _ h

theorem matchesAll (q : Prop) (h : all p → q) :
    civil (build p q) = JointWitness.base ∧ (civil (build p q)).a.Full ∧
    (named (build p q) ↔ q) ∧ check (build p q) = p :=
  ⟨rfl,all31 _ _,identified p q,funext (fun i => propext (pattern _ _ h i))⟩

end
end Basis.Bethlehem.Prescribe
