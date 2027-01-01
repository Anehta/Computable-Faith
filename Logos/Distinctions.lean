import Logos.Grace
import Logos.Attributes

/-!
A conflict is a property of requirements, a permission is a property of
a policy, and a metaphor transfers selected predicates. Here six questions
are interpreted at those types rather than as unanalysed Boolean atoms.
-/
namespace Logos.Distinctions
open Grace Capacity

def M04 := ∀ act : Act, Light act → ¬ Sincere act

theorem purpose : ¬ M04 := by
  obtain ⟨a,h,good⟩ := public_good_private_motive
  exact fun denied => denied a h good

/-- K08. Liberal permission is the absence of a duty to forgive.
The number k is left arbitrary, including either reading of the numeral. -/
def Initial (k : Nat) (must : Nat → Prop) := ∀ i, i ≤ k → must i
def CanRefuse (must : Nat → Prop) (i : Nat) := ¬ must i
def Entitled (k : Nat) := ∀ must, Initial k must → CanRefuse must (k+1)
def K08 := ∃ k, 7 < k ∧ Entitled k

theorem neither (k : Nat) :
    ¬ Entitled k ∧ ¬ (∀ must, Initial k must → ¬ CanRefuse must (k+1)) := by
  obtain ⟨bounded,unbounded,h,stop,more⟩ := arbitrary_quota k
  exact ⟨fun a => a unbounded (fun _ g => (h _ g).2) (more _),
    fun b => b bounded (fun _ g => (h _ g).1) stop⟩

theorem no_license : ¬ K08 := by
  rintro ⟨k,_,right⟩
  exact (neither k).1 right

/- B11. Both classes must be populated in a countermodel. -/
variable {X : Type}
def Acceptable (decline welcome receive : X → Prop) :=
  (∀ x, decline x → ¬ receive x) ∧ (∀ x, welcome x → receive x)

theorem hospitality (decline welcome : X → Prop) :
    (∃ receive, Acceptable decline welcome receive) ↔ ∀ x, ¬ (decline x ∧ welcome x) := by
  constructor
  · rintro ⟨_,no,yes⟩ x ⟨d,w⟩
    exact no x d (yes x w)
  · intro apart
    exact ⟨welcome,fun x d w => apart x ⟨d,w⟩,fun _ w => w⟩

def B11 := ∀ decline welcome : Bool → Prop, (∃ x, decline x) → (∃ x, welcome x) →
  ¬ ∃ receive, Acceptable decline welcome receive

theorem two_guests : ¬ B11 := by
  intro impossible
  apply impossible (fun x => x = false) (fun x => x = true) ⟨false,rfl⟩ ⟨true,rfl⟩
  exact (hospitality _ _).mpr (fun _ h => Bool.false_ne_true (h.1.symm.trans h.2))

/-- N02. One model of ability attains every possible target while
attaining no contradiction, even with more than one possible outcome. -/
def N02 := ∀ able : Bool → Prop, Attributes.AllAchievable (fun _ => True) able →
  ∃ p : Bool → Prop, Feasible able (fun x => p x ∧ ¬ p x)

theorem consistency : ¬ N02 := by
  intro claim
  obtain ⟨p,achieves⟩ := claim (fun _ => True) (fun _ f => f)
  exact Attributes.impossible_target _ p achieves

/-- Q16. Losing and finding are witnessed at two coordinates, each
identifying both a time and a sense of the term. -/
structure Occasion where
  later : Bool
  finalLife : Bool
  deriving DecidableEq

def lossAndGain (keep : Occasion → Prop) (lose gain : Occasion) := ¬ keep lose ∧ keep gain
def Q16 := ¬ ∃ keep lose gain, lossAndGain keep lose gain

theorem distinct (lose gain : Occasion) :
    (∃ keep, lossAndGain keep lose gain) ↔ lose ≠ gain := by
  constructor
  · rintro ⟨keep,no,yes⟩ rfl
    exact no yes
  · intro apart
    exact ⟨fun x => x = gain,apart,rfl⟩

theorem over_time : ¬ Q16 := by
  intro impossible
  obtain ⟨k,h⟩ := (distinct ⟨false,false⟩ ⟨true,true⟩).mpr (by decide)
  exact impossible ⟨k,_,_,h⟩

/-- J11. The role predicates record access and care. Material constitution
of the source object need not be preserved by such a comparison. -/
structure Subject where
  admits : Bool
  protects : Bool
  material : Nat

def TwoImages (door shepherd person : Subject) :=
  door.admits = true ∧ shepherd.protects = true ∧
  person.admits = door.admits ∧ person.protects = shepherd.protects

def J11 := ∀ door shepherd person, TwoImages door shepherd person →
  person.material = door.material ∧ person.material = shepherd.material

theorem limited_transfer : ¬ J11 := by
  intro all
  have : (1:Nat) = 0 := (all ⟨true,false,0⟩ ⟨false,true,1⟩ ⟨true,true,1⟩
    ⟨rfl,rfl,rfl,rfl⟩).1
  contradiction

end Logos.Distinctions
