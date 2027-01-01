import Logos.Questions
import Logos.Decision

/-!
A stricter counterfactual. With the four assumptions withheld there is a
pair agreeing at EVERY position except the event itself. Moreover, the
admissible changes of that single position are completely classified at
each fixed background. This is model-relative, not historical probability.
-/
namespace Logos.Event
open Logic Joint Theory

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

def clearOfEvent (b : Binding) := b.argument.premises.all (untouched 1 b.slots)
def relevant := (census withheld).filter (fun b => !clearOfEvent b)
def rest := (census withheld).filter clearOfEvent

theorem selected :
    relevant = [useAt bR06 1 false, useAt bR08 0 false, useAt bR10 1 false,
      bR04,bR05,bR12] := by rfl

theorem protected_rest : stable rest 1 = true := by decide

theorem split (v : Meaning) :
    Compatible withheld v ↔ jointly relevant v ∧ jointly rest v := by
  constructor
  · intro ok
    exact ⟨fun b m => ok b (List.mem_filter.mp m).1,fun b m => ok b (List.mem_filter.mp m).1⟩
  · rintro ⟨a,b⟩ x hx
    cases h : clearOfEvent x with
    | true => exact b _ (List.mem_filter.mpr ⟨hx,h⟩)
    | false => exact a _ (List.mem_filter.mpr ⟨hx,by simp [h]⟩)

theorem list_and (v : Meaning) (b : Binding) (bs : List Binding) :
    jointly (b::bs) v ↔ fits b v ∧ jointly bs v := by
  constructor
  · exact fun h => ⟨h _ (.head _),fun i hi => h i (.tail _ hi)⟩
  · rintro ⟨p,q⟩ i hi
    rcases List.mem_cons.mp hi with rfl|mem
    · exact p
    · exact q _ mem

theorem all_and (v : Meaning) (e : Expr) (es : List Expr) :
    Satisfies v (e::es) ↔ e.holds v ∧ Satisfies v es := by
  constructor
  · exact fun h => ⟨h _ (.head _),fun i hi => h i (.tail _ hi)⟩
  · rintro ⟨p,q⟩ i hi
    rcases List.mem_cons.mp hi with rfl|mem
    · exact p
    · exact q _ mem

def conditions (v : Meaning) :=
  (¬ v 0 → v 2) ∧
  (v 700 ∧ v 0 → v 701) ∧
  (v 704 ∧ (v 704 ∧ v 705 → v 0)) ∧
  ((¬ v 1 → ¬ v 0) ∧ (¬ v 0 → v 697)) ∧
  ((¬ v 1 → ¬ v 0) ∧ (¬ v 0 → v 2) ∧ (¬ v 0 → v 698)) ∧
  ((v 0 → v 709) ∧ (v 709 → ¬ v 710))

open Readings

theorem relevant_iff (v : Meaning) : jointly relevant v ↔ conditions v := by
  have nil : jointly [] v := fun _ h => by cases h
  have empty (x : Meaning) : Satisfies x [] := fun _ h => by cases h
  rw [selected]
  simp only [list_and,nil,and_true,fits,bR04,bR05,bR06,bR08,bR10,bR12,
    R04,R05,R06,R08,R10,R12,useAt,Bool.false_eq_true,if_false,List.eraseIdx,
    all_and,empty]
  exact Iff.rfl

/-- Changing only the event to true requires an instance of resurrection,
the consequent of the promise if applicable, and the no-further-death clause. -/
def CanAffirm (v : Meaning) := v 1 ∧ (v 700 → v 701) ∧ v 709

/-- Changing only the event to false requires the specified consequences
in R04 and R05 and the absence of guaranteed reliability in R10. -/
def CanDeny (v : Meaning) := v 697 ∧ v 2 ∧ v 698 ∧ ¬ v 705

theorem change_iff {v : Meaning} (ok : Compatible withheld v) (P : Prop) :
    Compatible withheld (Theory.flip 0 v P) ↔ conditions (Theory.flip 0 v P) := by
  have fixed : FixedOutside 1 v (Theory.flip 0 v P) := by
    intro i h
    have ne : i ≠ 0 := by rintro rfl; contradiction
    simp [Theory.flip,ne]
  have others := preserve fixed ((split v).mp ok).2 protected_rest
  rw [split,relevant_iff, and_iff_left others]

theorem possibilities {v : Meaning} (ok : Compatible withheld v) (P : Prop) :
    Compatible withheld (Theory.flip 0 v P) ↔ (P → CanAffirm v) ∧ (¬ P → CanDeny v) := by
  obtain ⟨_,_,⟨said,_⟩,_,_,_,enduring⟩ := (relevant_iff _).mp ((split _).mp ok).1
  rw [change_iff ok]
  simp only [conditions,Theory.flip,show (0 : Nat) = 0 from rfl,if_pos,show (2 : Nat) ≠ 0 by decide,
    show (1 : Nat) ≠ 0 by decide,Nat.succ_ne_zero,if_false]
  constructor
  · rintro ⟨d1,ifMine,⟨_,trueReport⟩,⟨instance',d2⟩,⟨_,_,d3⟩,finality,_⟩
    exact ⟨fun p => ⟨Classical.byContradiction fun no => instance' no p,
      fun mine => ifMine ⟨mine,p⟩,finality p⟩,
      fun n => ⟨d2 n,d1 n,d3 n,fun h => n (trueReport ⟨said,h⟩)⟩⟩
  · rintro ⟨yes,no⟩
    have forced (h : v 704 ∧ v 705) : P :=
      Classical.byContradiction fun n => (no n).2.2.2 h.2
    have instance' : ¬ v 1 → ¬ P := fun denied p => denied (yes p).1
    exact ⟨fun n => (no n).2.1,fun h => (yes h.2).2.1 h.1,⟨said,forced⟩,
      ⟨instance',fun n => (no n).1⟩,⟨instance',fun n => (no n).2.1,fun n => (no n).2.2.1⟩,
      fun p => (yes p).2.2,enduring⟩

def commonBits (i : Nat) : Bool :=
  if i = 705 then false else if i = 2 ∨ i = 697 ∨ i = 698 then true else affirm.testBit i

def holdsOn (bs : List Binding) (a : Val) : Bool :=
  bs.all fun b => b.argument.premises.all (fun e =>
    e.test (fun i => a (b.slots.getD i 0)))

theorem verified {bs : List Binding} {a : Val} (yes : holdsOn bs a = true) :
    jointly bs (interpret a) := by
  intro b hb p hp
  have ok := List.all_eq_true.mp (List.all_eq_true.mp yes b hb) p hp
  exact (p.corresponds _ (localMeaning b (interpret a)) (fun _ => Iff.rfl)).mp ok

def background := interpret commonBits

theorem common_model : Compatible withheld background :=
  verified (bs := census withheld) (a := commonBits) (by decide)

theorem admits_both : CanAffirm background ∧ CanDeny background ∧ Evidence background := by
  unfold CanAffirm CanDeny Evidence background interpret commonBits
  decide

theorem change_event (P : Prop) :
    Compatible withheld (Theory.flip 0 background P) :=
  (possibilities common_model P).mpr ⟨fun _ => admits_both.1,fun _ => admits_both.2.1⟩

theorem all_other_atoms :
    ∃ x y, Compatible withheld x ∧ Compatible withheld y ∧ Evidence x ∧ Evidence y ∧
      Risen x ∧ ¬ Risen y ∧ (∀ i, i ≠ 0 → x i = y i) := by
  refine ⟨_,_,change_event True,change_event False,?_,?_,?_,?_,?_⟩
  · simpa [Evidence,Theory.flip] using admits_both.2.2
  · simpa [Evidence,Theory.flip] using admits_both.2.2
  · simp [Risen,Theory.flip]
  · simp [Risen,Theory.flip]
  · intro i ne; simp [Theory.flip,ne]

/-- Make every local premise part of one global propositional theory. -/
abbrev Index (sw : Switches) :=
  {q : Binding × Expr // q.1 ∈ census sw ∧ q.2 ∈ q.1.argument.premises}

def laws (sw : Switches) (q : Index sw) :=
  Separation.rename (fun i => q.val.1.slots.getD i 0) q.val.2

theorem global_iff (sw : Switches) (v : Meaning) :
    Supports (laws sw) v ↔ Compatible sw v := by
  constructor
  · intro ok b hb e he
    exact (Separation.semantics (fun i => b.slots.getD i 0) e v).mp
      (ok ⟨(b,e),hb,he⟩)
  · intro ok q
    exact (Separation.semantics _ _ _).mpr (ok q.val.1 q.property.1 q.val.2 q.property.2)

universe u

theorem identifies_iff {J : Type u} (sw : Switches) (obs : J → Expr)
    (ind : ∀ j, Insensitive 0 (obs j)) :
    Separation.Identifies (laws sw) obs (.atom 0) ↔ enabledSome sw := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro off
    have z := silent_eq off
    subst sw
    obtain ⟨x,y,xok,yok,_,_,a,b,agree⟩ := all_other_atoms
    have e := h x y ((global_iff _ _).mpr xok) ((global_iff _ _).mpr yok)
      (fun j => ind j x y agree)
    exact b (e.mp a)
  · intro on x y hx hy _
    exact ⟨fun _ => four_routes ((global_iff _ _).mp hy) on,
            fun _ => four_routes ((global_iff _ _).mp hx) on⟩

/-- Even an infinite family of formula-valued reports is covered. The
quantifier is over reports which do not directly read the event bit. -/
theorem explicit_iff {J : Type u} (sw : Switches) (obs : J → Expr)
    (ind : ∀ j, Insensitive 0 (obs j)) :
    (∃ xs t, Decision.Check (laws sw) obs (.atom 0) xs t = true) ↔ enabledSome sw :=
  (Decision.definability _ _ _).symm.trans (identifies_iff sw obs ind)

/-- A sensitivity test. If 'he dies no more' is *also* read as presupposing
resurrection (the converse of R12's first implication), this observable
determines the event. That stronger reading still does not say whether the
observable itself is true. -/
def Stronger (v : Meaning) := Compatible withheld v ∧ (v 709 → Risen v)

theorem strengthened_equivalence {v : Meaning} (h : Stronger v) : v 709 ↔ Risen v :=
  ⟨h.2, ((relevant_iff _).mp ((split _).mp h.1).1).2.2.2.2.2.1⟩

theorem strengthened_difference :
    (∀ v w, Stronger v → Stronger w → (v 709 ↔ w 709) → (Risen v ↔ Risen w)) ∧
    (∃ v w, Stronger v ∧ Stronger w ∧ Evidence v ∧ Evidence w ∧ Risen v ∧ ¬ Risen w) := by
  obtain ⟨a,b,y,n⟩ := same_witnesses
  refine ⟨fun _ _ hv hw eq => (strengthened_equivalence hv).symm.trans
    (eq.trans (strengthened_equivalence hw)), mask affirm,mask alternate,
    ⟨all_switches_satisfiable withheld,fun _ => y⟩,⟨alternate_model,?_⟩,a,b,y,n⟩
  have notYet : ¬ mask alternate 709 := by unfold mask; decide
  exact fun bad => (notYet bad).elim

end Logos.Event
