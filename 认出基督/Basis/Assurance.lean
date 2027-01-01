import Basis.Narrative

/-! Historical warrant is tested separately, even if every question of
human reading is settled. Here profiles are descriptions, and "trueOf"
contains the descriptions judged independently true of an actual person.
Only interpret a lexical reading on true descriptions if that use is
intended. No actual title follows for a predicate of unspecified meaning. -/
namespace Basis.Assurance
open Criteria Words Pair Narrative

abbrev keys : List Mark := [.expected,.royal,.david,.overIsrael,.granted,.just,.enduring]
theorem list : keys.Nodup ∧ keys.length = 7 ∧ ∀ f, f ∈ keys ↔ concord f := by
  refine ⟨by decide,rfl,?_⟩
  intro f
  rfl

structure Inquiry where
  text : Report
  X : Type
  person : X
  trueOf : X → Profile Mark

variable (d : Inquiry)

def warrant (k : Mark) := read d.text k → d.trueOf d.person k
def credit (l : List Mark) := ∀ k ∈ l, warrant d k
def applies := ∀ w, reading w → w (d.trueOf d.person)

theorem interpretation :
    applies d ↔ below concord (d.trueOf d.person) := by
  rw [← exact_profile]
  exact ⟨fun h w a => h _ ((charge w).mpr a),fun h w a => h _ ((charge w).mp a)⟩

theorem faith (ok : aligned d.text) : applies d ↔ credit d keys := by
  rw [interpretation]
  exact ⟨fun h k m _ => h k m,fun h k m => h k m ((heard _).mpr ok k m)⟩

theorem extend (ok : attributed d.text) (c : credit d keys) : applies d :=
  (faith d ((assignment _).mp ok)).mpr c

abbrev vary (s : List Mark) : Inquiry := ⟨ordinary True True,Unit,(),fun _ i => i ∈ s⟩

theorem table (s : List Mark) : attributed (vary s).text ∧ credit (vary s) s ∧
    (applies (vary s) ↔ keys ⊆ s) :=
  ⟨(count _ _).mpr (.inl trivial),fun _ h _ => h,interpretation _⟩

theorem price (s : List Mark) :
    (∀ d, attributed d.text → credit d s → applies d) ↔ keys ⊆ s :=
  ⟨fun h => (table s).2.2.mp (h _ (table s).1 (table s).2.1),
   fun inc _ ok a => extend _ ok (fun i m => a i (inc m))⟩

/-- No proposition about a *free* actual title can be recovered from
these data when that title has no stipulated semantics. -/
theorem unassigned (ok : applies d) (b : Prop) :
    ∃ tag : d.X → Prop, applies d ∧ (tag d.person ↔ b) :=
  ⟨fun _ => b,ok,Iff.rfl⟩

/-- Actual qualification in the weakest language need not be exclusive. -/
theorem peers :
    ∃ (a : Inquiry) (x : a.X), x ≠ a.person ∧ attributed a.text ∧ credit a keys ∧
      applies a ∧ ∀ w, reading w → w (a.trueOf x) := by
  let a : Inquiry := ⟨ordinary True True,Bool,true,fun _ => concord⟩
  have ok : applies a := (interpretation _).mpr (fun _ h => h)
  exact ⟨a,false,Bool.false_ne_true,(count _ _).mpr (.inl trivial),fun _ m _ => m,ok,ok⟩

/-- Two turns of logic. A particular reading may require much less than
the full core. A claim across all compatible readings does not. -/
theorem one_use :
    ∃ w, reading w ∧ w ((vary [.royal]).trueOf ()) ∧ ¬applies (vary [.royal]) := by
  refine ⟨single .royal,⟨⟨?_,?_⟩,(one _).1,(one _).2⟩,?_,?_⟩
  · intro _
    unfold single psalms
    decide
  · intro _
    unfold single qumran
    decide
  · show Mark.royal ∈ [Mark.royal]
    decide
  · exact fun h => (by decide : ¬keys ⊆ [Mark.royal]) ((table _).2.2.mp h)

end Basis.Assurance
