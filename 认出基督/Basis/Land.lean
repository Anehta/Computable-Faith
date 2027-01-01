import Basis.Scope
import Basis.Warrant

/-!
The fourth mark concerns the task of distributing land by tribe (PsSol
17:28). We do not assert that it is absent from the subject's mission.
We show how the conclusion changes if a classifier requires it.
-/
namespace Basis.Land
open Scope Warrant

inductive Mark where
  | role (i : Axis) | parcel
  deriving DecidableEq, Repr

abbrev Card := Description Mark

def high : Card := fun _ => True
def low : Card
  | .role _ => True
  | .parcel => False

def first : Rule Mark := fun p => ∀ i, p (.role i)
def second : Rule Mark := fun p => first p ∧ p .parcel
def band (r : Rule Mark) := increasing r ∧ r high ∧ ∀ x, r x → first x

theorem up_first : increasing first := fun _ _ h p i => h _ (p i)
theorem up_second : increasing second :=
  fun _ _ h p => ⟨up_first _ _ h p.1,h _ p.2⟩

theorem charter : band first ∧ band second :=
  ⟨⟨up_first,fun _ => trivial,fun _ => id⟩,
   ⟨up_second,⟨fun _ => trivial,trivial⟩,fun _ p => p.1⟩⟩

theorem exact_fork (r : Rule Mark) (h : band r) :
    (r low ∧ (∀ x, r x ↔ first x)) ∨ (¬r low ∧ (∀ x, r x ↔ second x)) := by
  by_cases ok : r low
  · left
    refine ⟨ok,fun x => ⟨h.2.2 x,fun core => h.1 low x ?_ ok⟩⟩
    rintro (i|_)
    · exact fun _ => core i
    · exact False.elim
  right
  refine ⟨ok,fun x => ⟨?_,?_⟩⟩
  · intro t
    refine ⟨h.2.2 x t,?_⟩
    apply Classical.byContradiction
    intro no
    apply ok
    refine h.1 x low ?_ t
    rintro (_|_)
    · exact fun _ => trivial
    · exact no
  · intro a
    refine h.1 high x ?_ h.2.1
    rintro (i|_)
    · exact fun _ => a.1 i
    · exact fun _ => a.2

theorem disagree : first low ∧ ¬second low := ⟨fun _ => trivial,fun h => h.2⟩

theorem not_a_refutation (l : Prop) :
    ∃ x, first x ∧ (x .parcel ↔ l) ∧ (second x ↔ l) := by
  let x : Card := fun i => match i with
    | .role _ => True
    | .parcel => l
  have k : first x := fun _ => trivial
  exact ⟨x,k,Iff.rfl,⟨fun h => h.2,fun h => ⟨k,h⟩⟩⟩

def extend (f : Face) (l : Prop) : Card
  | .role i => f i
  | .parcel => l

theorem application {d : Dossier} (h : Warrant.panel d) (trust : credit d) (l : Prop) :
    first (extend (d.actual d.candidate) l) ∧
      (second (extend (d.actual d.candidate) l) ↔ l) :=
  ⟨in_fact h trust,⟨fun a => a.2,fun a => ⟨in_fact h trust,a⟩⟩⟩

/-- There is no silent way to declare the additional task irrelevant. -/
theorem ignore_price (r : Rule Mark) (h : band r) :
    (∀ x y, (∀ i, x (Mark.role i) ↔ y (.role i)) → (r x ↔ r y)) ↔ r low := by
  constructor
  · exact fun same => (same high low (fun _ => Iff.rfl)).mp h.2.1
  · intro ok x y eq
    rcases exact_fork r h with ⟨_,ext⟩|⟨b,_⟩
    · rw [ext,ext]
      exact ⟨fun a i => (eq i).mp (a i),fun a i => (eq i).mpr (a i)⟩
    · exact (b ok).elim

/-- A negative conclusion would require positive grounds for excluding
some mandate. A silent record only narrows the interval. -/
theorem all_criteria (x : Card) (core : first x) :
    (∀ r, band r → r x) ↔ x .parcel := by
  constructor
  · exact fun h => (h second charter.2).2
  · intro l r h
    rcases exact_fork r h with ⟨_,a⟩|⟨_,b⟩
    · exact (a _).mpr core
    · exact (b _).mpr ⟨core,l⟩

end Basis.Land
