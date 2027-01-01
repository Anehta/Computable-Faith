import Logos.Sharing
import Logos.GoldenRule

/-!
A non-numerical, explicitly conditional ethic of provision.
We order feasible policies by inclusion of EACH person's protected options.
Declaring dominated policies inadmissible is normative. The mathematics
determines which consequences follow and exactly how scarcity intervenes.
-/
namespace Logos.Obligation
open Sharing Freedom Capacity Finite

variable {I Need A : Type}

structure Situation (I Need A : Type) where
  possible : A → Prop
  provides : A → I → Need → Prop

variable (s : Situation I Need A)

def Below (a b : A) := Improves (s.provides a) (s.provides b)
def Best (a : A) := s.possible a ∧ ∀ b, s.possible b → Below s b a
def Permitted (a : A) :=
  s.possible a ∧ ¬ ∃ b, s.possible b ∧ StrictlyExtends (s.provides a) (s.provides b)

def Ought (p : A → Prop) :=
  (∃ a, Permitted s a) ∧ ∀ a, Permitted s a → p a

def JointlyFeasible :=
  ∀ a b, s.possible a → s.possible b →
    ∃ c, s.possible c ∧ Below s a c ∧ Below s b c

def CanHelp (i : I) (n : Need) := ∃ a, s.possible a ∧ s.provides a i n

theorem finite_compatibility (r : Roster A) (somePolicy : ∃ a, s.possible a)
    (joint : JointlyFeasible s) : ∃ a, Best s a := by
  have aux : ∀ xs : List A,
      ∃ a, s.possible a ∧ ∀ b ∈ xs, s.possible b → Below s b a := by
    intro xs
    induction xs with
    | nil =>
      obtain ⟨a,h⟩ := somePolicy
      exact ⟨a,h,by simp⟩
    | cons b xs ih =>
      obtain ⟨a,ha,cover⟩ := ih
      by_cases hb : s.possible b
      · obtain ⟨c,hc,ac,bc⟩ := joint a b ha hb
        refine ⟨c,hc,fun i hi viable => ?_⟩
        rcases List.mem_cons.mp hi with e|h
        · exact e.symm ▸ bc
        · exact improvement_trans (cover i h viable) ac
      · refine ⟨a,ha,fun i hi viable => ?_⟩
        rcases List.mem_cons.mp hi with e|h
        · exact False.elim (hb (e ▸ viable))
        · exact cover i h viable
  obtain ⟨a,ha,top⟩ := aux r.nodes
  exact ⟨a,ha,fun b => top b (r.complete b)⟩

theorem compatibility_iff (r : Roster A) (nonempty : ∃ a, s.possible a) :
    JointlyFeasible s ↔ ∃ a, Best s a := by
  refine ⟨finite_compatibility s r nonempty, ?_⟩
  rintro ⟨a,ha,h⟩ x y hx hy
  exact ⟨a,ha,h x hx,h y hy⟩

theorem best_permitted {a : A} (h : Best s a) : Permitted s a := by
  refine ⟨h.1,?_⟩
  rintro ⟨b,hb,_,i,n,more,miss⟩
  exact miss (h.2 _ hb i n more)

theorem cover_every_person (joint : JointlyFeasible s)
    {a : A} (ok : Permitted s a) {i : I} {n : Need} (feasible : CanHelp s i n) :
    s.provides a i n := by
  obtain ⟨b,hb,offers⟩ := feasible
  obtain ⟨c,hc,ac,bc⟩ := joint _ _ ok.1 hb
  apply Classical.byContradiction
  intro missing
  exact ok.2 ⟨c,hc,ac,i,n,bc _ _ offers,missing⟩

/-- Equivalence, not just a one-way implication. An alternative that can
help one person without taking an option from anyone rules out omission. -/
theorem sufficient_and_necessary (joint : JointlyFeasible s) (a : A) :
    Permitted s a ↔ Best s a := by
  constructor
  · intro h
    exact ⟨h.1, fun b hb i n given => cover_every_person s joint h ⟨b,hb,given⟩⟩
  · exact best_permitted s

theorem consistent_duty (r : Roster A) (nonempty : ∃ a, s.possible a)
    (joint : JointlyFeasible s) (i : I) (n : Need) :
    Ought s (fun a => s.provides a i n) ↔ CanHelp s i n := by
  constructor
  · rintro ⟨⟨a,ha⟩,req⟩
    exact ⟨a,ha.1,req a ha⟩
  · intro can
    obtain ⟨a,best⟩ := finite_compatibility s r nonempty joint
    exact ⟨⟨a,best_permitted s best⟩,fun _ h => cover_every_person s joint h can⟩

/-- Two persons, including an adversary, with the same available form of
help have the same entitlement in this model. No graph of friendships occurs. -/
theorem as_yourself (r : Roster A) (nonempty : ∃ a, s.possible a)
    (joint : JointlyFeasible s) (i j : I) (n : Need)
    (equalAccess : CanHelp s i n ↔ CanHelp s j n) :
    Ought s (fun a => s.provides a i n) ↔ Ought s (fun a => s.provides a j n) :=
  (consistent_duty s r nonempty joint i n).trans
    (equalAccess.trans (consistent_duty s r nonempty joint j n).symm)

/-- This weaker, local theorem does not ask that every pair of alternatives
be combinable. It covers one specific unserved need. -/
theorem aid_even_to_an_enemy (enemy : I → I → Prop) (me : I) (n : Need)
    (viable : ∃ a, Permitted s a)
    (canAdd : ∀ p, enemy me p → ∀ a, s.possible a → ¬ s.provides a p n →
      ∃ b, s.possible b ∧ Below s a b ∧ s.provides b p n) :
    ∀ p, enemy me p → Ought s (fun a => s.provides a p n) := by
  intro p e
  refine ⟨viable,fun a h => ?_⟩
  apply Classical.byContradiction
  intro missing
  obtain ⟨b,hb,ab,give⟩ := canAdd p e a h.1 missing
  exact h.2 ⟨b,hb,ab,p,n,give,missing⟩

theorem equivalent_by_every_goal (a b : A) :
    Below s a b ↔ ∀ i g, Feasible (s.provides a i) g → Feasible (s.provides b i) g :=
  order_by_every_goal _ _

/-- A resource usable by just one of the two individuals. -/
def lastLoaf : Situation Bool Unit Bool where
  possible _ := True
  provides a i _ := a = i

theorem scarce_counterexample :
    (∀ i, CanHelp lastLoaf i ()) ∧ ¬ JointlyFeasible lastLoaf ∧
    (∀ a, Permitted lastLoaf a) ∧
    (∀ i, ¬ Ought lastLoaf (fun a => lastLoaf.provides a i ())) := by
  have allowed : ∀ a, Permitted lastLoaf a := by
    intro a
    refine ⟨True.intro,?_⟩
    rintro ⟨b,_,up,i,n,yes,no⟩
    have e : b = a := up a () rfl
    exact no (e ▸ yes)
  refine ⟨fun i => ⟨i,True.intro,rfl⟩,?_,allowed,?_⟩
  · intro h
    obtain ⟨c,_,x,y⟩ := h false true True.intro True.intro
    exact GoldenRule.scarcity c ⟨x false () rfl,y true () rfl⟩
  · rintro i ⟨_,req⟩
    have e : (!i) = i := req _ (allowed (!i))
    cases i <;> contradiction

/-- Transferred ownership alone can fail the no-deprivation requirement.
A change in who should rightfully hold the object needs a separate standard. -/
theorem redistribution_limit (a b : Bool) (h : a ≠ b) : ¬ Below lastLoaf a b :=
  fun le => h (Eq.symm (le _ () rfl))

end Logos.Obligation
