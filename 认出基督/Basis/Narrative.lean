import Basis.Words
import Basis.Citations

/-! Conditional reference of pronouns and the two readings of "just".
The convention for aligning an ancient use is explicit and independent of
the later reports. "Later" is not a test for an actual person. -/
namespace Basis.Narrative
open Pair Criteria Words Citations Letters

structure Report where
  X : Type
  jesus : X
  child : X
  heir : X
  king : X
  centurionSaw : X
  rejectedOne : X
  house : Prop
  fatherMeansLine : Prop
  lukeJustice : Prop
  actsJustice : Prop

variable (r : Report)

def heir := r.heir = r.child ∧ r.child = r.jesus
def king := r.king = r.heir ∧ heir r
def just := (r.centurionSaw = r.jesus ∧ r.lukeJustice) ∨
  (r.rejectedOne = r.jesus ∧ r.actsJustice)

/-- No change to the quoted words if a referent or reading is changed.
The spirit entry is kept even though the proof does not need it. -/
def read : Profile Mark
  | .expected => heir r ∧ has Clues.descend "要把"
  | .royal => king r ∧ has foreverHouse "作雅各家的王"
  | .david => heir r ∧ r.fatherMeansLine ∧ has Clues.descend "他祖大卫"
  | .overIsrael => king r ∧ r.house ∧ has foreverHouse "雅各家"
  | .granted => heir r ∧ has Clues.descend "主神要把他祖大卫的位给他"
  | .just => just r
  | .enduring => king r ∧ has foreverHouse "他的国也没有穷尽"
  | .spirit => has inPower "耶稣满有圣灵的能力"
  | _ => False

def aligned := king r ∧ r.house ∧ r.fatherMeansLine ∧ just r

set_option maxRecDepth 18000
set_option maxHeartbeats 9000000
theorem heard : below concord (read r) ↔ aligned r := by
  constructor
  · intro h
    exact ⟨(h .royal (by unfold concord; decide)).1,
      (h .overIsrael (by unfold concord; decide)).2.1,
      (h .david (by unfold concord; decide)).2.1,h .just (by unfold concord; decide)⟩
  · rintro ⟨k,i,d,j⟩ f h
    cases f
    · exact ⟨k.2,by decide⟩
    · exact ⟨k,by decide⟩
    · exact ⟨k.2,d,by decide⟩
    · exact ⟨k,i,by decide⟩
    · exact ⟨k.2,by decide⟩
    · exact j
    · exact ⟨k,by decide⟩
    all_goals simp [concord] at h

/-- An attestation in the earlier works must be applicable in the
*same* royal use. Orthography cannot discharge this interpretive price. -/
def acceptsUse (w : Sense) :=
  ((∀ b, "χριστος" ∈ greek b) → w psalms) ∧ ("משיח" ∈ hebrew → w qumran)
def reading (w : Sense) := acceptsUse w ∧ upward w ∧ together w

theorem charge (w : Sense) : reading w ↔ valid w laws := by
  constructor
  · rintro ⟨⟨p,q⟩,up,meet⟩ i _
    cases i
    · exact p spelled.1
    · exact q spelled.2
    · exact up
    · exact meet
  · exact fun h => ⟨⟨fun _ => h .first (by decide),fun _ => h .second (by decide)⟩,
      h .more (by decide),h .both (by decide)⟩

def attributed := titleFree ∧ phrase ∧ tokens ∧ ∀ w, reading w → w (read r)

theorem assignment : attributed r ↔ aligned r := by
  rw [← heard,← exact_profile]
  constructor
  · exact fun h w a => h.2.2.2 _ ((charge w).mpr a)
  · exact fun h => ⟨no_declaration,follows,spelled,fun w a => h _ ((charge w).mp a)⟩

abbrev ordinary (l a : Prop) : Report :=
  ⟨Unit,(),(),(),(),(),(),True,True,l,a⟩

theorem count (l a : Prop) : attributed (ordinary l a) ↔ l ∨ a := by
  simp [assignment,aligned,king,heir,just,ordinary]

/-- Reassign only the reference of the new ruler. The exact same
Chinese lines can be present without this intended reading. -/
def alternative : Report := ⟨Bool,true,true,true,false,true,true,True,True,True,True⟩

theorem disagreement : titleFree ∧ phrase ∧ tokens ∧ ¬ attributed alternative :=
  ⟨no_declaration,follows,spelled,fun h => Bool.false_ne_true ((assignment _).mp h).1.1⟩

theorem second_source : attributed (ordinary False True) :=
  (count False True).mpr (.inr trivial)

theorem unidentified : ¬ attributed (ordinary False False) :=
  fun h => ((count False False).mp h).elim id id

end Basis.Narrative
