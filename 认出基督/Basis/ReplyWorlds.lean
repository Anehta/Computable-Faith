import Basis.Replies
import Basis.AllReports

/-! Prescribe all 19 answers. For testing only, use a third scene to
witness a failure of a general rule. False uptake allows a recording
with no messianic content. No bad assertion is forced to be true. -/
namespace Basis.Replies.Samples
open Bethlehem.Prescribe (next target retained)
open Bethlehem (X)
open Appointment (son past)
set_option maxHeartbeats 8800000
set_option maxRecDepth 7700
noncomputable section
open Classical

abbrev Status := Step → Prop
variable (p : Status)
abbrev loc (v) := fun k => p (.atPlace v k)
def said (v) := p .uptake ∧ loc p v .word ∧ loc p v .sense ∧ loc p v .link ∧ loc p v .yes
def onPage (v) := said p v ∧ loc p v .name
def spoke (v) := onPage p v ∧ loc p v .event ∧ loc p v .person ∧ loc p v .copy
def passes := (∃ v, spoke p v) ∧ p .honest ∧ p .discerning

def vocabulary : Scene → String → Prop
  | some v,u => loc p v .word ∧ u = term v
  | none,u => u = "某人"
def meaning : Scene → String → Topic
  | some v,_ => if loc p v .sense then .messiah else .ordinary
  | none,_ => .ordinary
def responds : Scene → Scene
  | some v => if loc p v .link then some v else none
  | none => none
def speaker : Scene → X
  | some v => next (loc p v .name) son
  | none => son
def actor : Scene → X
  | some v => next (loc p v .person) (speaker p (some v))
  | none => son
def ascribes : Scene → Topic → Prop
  | some v,.messiah => said p v
  | some _,.ordinary => True
  | none,.ordinary => p .uptake
  | _,_ => False
def declares : Scene → Topic → Prop
  | some v,.messiah => said p v ∧ loc p v .copy
  | some v,.ordinary => loc p v .copy
  | none,.witness => True
  | _,_ => False
def convinced : Topic → Prop
  | .messiah => p .honest ∧ ∃ v, spoke p v
  | .ordinary => True
  | .witness => p .honest
  | .rival => ¬p .discerning

abbrev scene : Dialogue X where
  vocabulary := vocabulary p
  meaning := meaning p
  responds := responds p
  affirms s := match s with
    | some v => loc p v .yes
    | none => True
  speaker := speaker p
  ascribes := ascribes p
  occurs s := match s with
    | some v => loc p v .event
    | none => True
  actor := actor p
  declares := declares p
  convinced := convinced p
  fact k := k ≠ .rival

theorem address (v) : speaker p (some v) = son ↔ loc p v .name := by
  simp only [speaker,target,and_true]
theorem person (v) : actor p (some v) = son ↔ loc p v .person ∧ loc p v .name := by
  simp only [actor,target,address]

theorem readingAt (v) : narrative son (scene p) v ↔ onPage p v :=
  (and_congr (address _ _) Iff.rfl).trans and_comm

theorem wordAt (v) : historical son (scene p) v ↔ spoke p v := by
  change loc p v .event ∧ actor p (some v) = son ∧ said p v ∧ loc p v .copy ↔ _
  rw [person]
  exact ⟨fun ⟨a,⟨b,c⟩,d,e⟩ => ⟨⟨d,c⟩,a,b,e⟩,fun ⟨⟨d,c⟩,a,b,e⟩ => ⟨a,⟨b,c⟩,d,e⟩⟩

theorem adoption : uptake (scene p) ↔ p .uptake := by
  constructor
  · intro h
    exact h none trivial "某人" rfl
  intro a s t u
  cases s with
  | none => exact fun _ => a
  | some v =>
    change vocabulary p (responds p (some v)) u → ascribes p (some v) (meaning p (responds p (some v)) u)
    simp only [responds]
    split
    · rename_i e
      intro g
      rw [meaning]
      split
      · exact ⟨a,g.1,by assumption,e,t⟩
      exact trivial
    exact fun _ => trivial

theorem truthfulness : sincere son (scene p) ↔ p .honest := by
  constructor
  · intro s
    exact s none trivial rfl .witness trivial
  intro h i e a k t
  cases i with
  | none =>
    cases k <;> first | exact False.elim t | exact h
  | some v =>
    cases k with
    | ordinary => exact trivial
    | messiah => exact ⟨h,v,(wordAt p v).mp ⟨e,a,t⟩⟩
    | _ => exact False.elim t

theorem accuracy (q) (a : passes p → q) : discerns q (scene p) ↔ p .discerning := by
  constructor
  · intro s
    exact Classical.byContradiction fun n => s .rival n rfl
  intro h k b
  cases k with
  | ordinary => exact (by decide : Topic.ordinary ≠ Topic.rival)
  | witness => exact (by decide : Topic.witness ≠ Topic.rival)
  | messiah => exact a ⟨b.2,b.1,h⟩
  | rival => exact (b h).elim

theorem allSteps (q) (a : passes p → q) :
    test son q (scene p) = p := by
  funext i
  apply propext
  cases i with
  | uptake => exact adoption _
  | honest => exact truthfulness _
  | discerning => exact accuracy _ _ a
  | atPlace v i =>
    cases i with
    | word => exact ⟨And.left,fun e => ⟨e,rfl⟩⟩
    | sense =>
      change meaning p (some v) (term v) = .messiah ↔ loc p v .sense
      simp [meaning]
    | link =>
      change responds p (some v) = some v ↔ loc p v .link
      simp [responds]
    | name => exact address p v
    | person => exact retained _ _
    | copy =>
      constructor
      · exact fun h => h .ordinary trivial
      intro t k h
      cases k with
      | ordinary => exact t
      | messiah => exact ⟨h,t⟩
      | _ => exact False.elim h
    | _ => rfl

end
end Basis.Replies.Samples
