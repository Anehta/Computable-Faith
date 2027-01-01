import Logos.Bridges

/-!
The three remaining answers are allowed to vary across explicit model
families. The model of the archive ranges over a proposed inventory of
historical assertions. It is not an extraction of that inventory from the
canon. In particular, an inconsistent inventory is not certified true.
-/
namespace Logos.ReadingSpace

/- T07. The strong claim about every use of a title is tested across
personal addresses. It differs both from joint reference in one context
and from sharing a nature. The address to the Father is an extra reading. -/
open Bridges Communion Generation

def GodAt (o : OriginReading) (p : o.P) :=
  p = o.b.algebra.seed ∨ p = together o.b.algebra

def T07 (o : OriginReading) := ∀ p, GodAt o p → p = together o.b.algebra

theorem reference (o : OriginReading) :
    GodAt o (together o.b.algebra) ∧ ¬ T07 o ∧
    o.b.essence o.b.algebra.seed = o.b.essence (together o.b.algebra) :=
  ⟨.inr rfl,fun all => (naming o).1.2.1 (all _ (.inl rfl)),
    Expression.one_essence _ _ _⟩

/-- W04. A coarse setting where "answer" is a single act. With a
finer action set, a non-imitative correction can meet both aims. -/
structure Encounter where
  imitation : Prop
  conceit : Prop

def W04 (e : Encounter) := e.imitation ∧ e.conceit
def crude (e : Encounter) (reply : Bool) :=
  (e.imitation → reply = false) ∧ (e.conceit → reply = true)

theorem dilemma (e : Encounter) : W04 e ↔ ¬ ∃ r, crude e r := by
  constructor
  · rintro ⟨i,c⟩ ⟨_,a,b⟩
    exact Bool.false_ne_true ((a i).symm.trans (b c))
  · intro blocked
    by_cases h : e.imitation
    · exact ⟨h,Classical.byContradiction fun n =>
        blocked ⟨false,fun _ => rfl,fun k => (n k).elim⟩⟩
    · exact (blocked ⟨true,fun k => (h k).elim,fun _ => rfl⟩).elim

structure Reply where
  imitates : Bool
  corrects : Bool

def wise (e : Encounter) (r : Reply) :=
  (e.imitation → r.imitates = false) ∧ (e.conceit → r.corrects = true)

theorem two_aims (e : Encounter) : ∃ r, wise e r :=
  ⟨⟨false,true⟩,fun _ => rfl,fun _ => rfl⟩

theorem available (acts : Reply → Prop) (e : Encounter) (both : W04 e) :
    (∃ r, acts r ∧ wise e r) ↔ acts ⟨false,true⟩ := by
  constructor
  · rintro ⟨⟨i,c⟩,a,hi,hc⟩
    have x : i = false := hi both.1
    have y : c = true := hc both.2
    rwa [x,y] at a
  · exact fun a => ⟨_,a,fun _ => rfl,fun _ => rfl⟩

/-- G12. Final participation is distinguished from a universal offer.
This is one conditional interpretation, not a characterization of all
schools of soteriology. -/
structure Invitation where
  Person : Type
  will : Person → Prop
  serves : Nat → Person → Prop
  receives : Person → Prop
  saved : Person → Prop
  universal : ∀ i, will i
  one : ExactlyOne (fun m => ∀ i, serves m i)
  fulfilled : ∀ i, saved i ↔ will i ∧ (∃ m, serves m i) ∧ receives i

def G12 (m : Invitation) := ∀ i, m.saved i

theorem response (m : Invitation) : G12 m ↔ ∀ i, m.receives i := by
  obtain ⟨x,all,_⟩ := m.one
  exact ⟨fun h i => ((m.fulfilled i).mp (h i)).2.2,
    fun h i => (m.fulfilled i).mpr ⟨m.universal i,⟨x,all i⟩,h i⟩⟩

/-- D13. "Says it is inspired" and "teaches" are properties of the text.
One affirmed event is required as an anchor. The truth of other proposed
historical assertions remains a separate parameter of this abstraction. -/
structure Archive where
  Claim : Type
  avows : Prop
  useful : Prop
  records : Claim → Prop
  happened : Claim → Prop
  central : Claim
  testimony : avows ∧ useful
  included : records central
  anchored : happened central

def D13 (a : Archive) := ∀ x, a.records x → a.happened x

theorem remainder (a : Archive) :
    D13 a ↔ ∀ x, x ≠ a.central → a.records x → a.happened x := by
  refine ⟨fun h x _ => h x,?_⟩
  intro h x included
  by_cases eq : x = a.central
  · exact eq.symm ▸ a.anchored
  · exact h x eq included

structure OpenCases where
  answer : Encounter
  invitation : Invitation
  archive : Archive

def sample (w g d : Bool) : OpenCases where
  answer := ⟨w = true, w = true⟩
  invitation := {
    Person := Bool
    will := fun _ => True
    serves := fun m _ => m = 0
    receives := fun i => i = true ∨ g = true
    saved := fun i => i = true ∨ g = true
    universal := fun _ => trivial
    one := ⟨0,fun _ => rfl,fun _ h => h true⟩
    fulfilled := fun _ => ⟨fun h => ⟨trivial,⟨0,rfl⟩,h⟩,fun h => h.2.2⟩ }
  archive := {
    Claim := Bool
    avows := True
    useful := True
    records := fun _ => True
    happened := fun i => i = true ∨ d = true
    central := true
    testimony := ⟨trivial,trivial⟩
    included := trivial
    anchored := .inl rfl }

theorem possibilities (w g d : Bool) :
    W04 (sample w g d).answer = (w = true) ∧ G12 (sample w g d).invitation = (g = true) ∧
    D13 (sample w g d).archive = (d = true) := by
  refine ⟨propext ⟨fun h => h.1,fun h => ⟨h,h⟩⟩,propext ?_,propext ?_⟩
  · exact ⟨fun h => (h false).resolve_left Bool.false_ne_true,fun h _ => .inr h⟩
  · exact ⟨fun h => (h false trivial).resolve_left Bool.false_ne_true,fun h _ _ => .inr h⟩

end Logos.ReadingSpace
