import Logos.Communion
import Logos.Subject

/-!
Can a pair single out a distinct shared other without a name, ordering,
or numerical cap? We work on an unlabelled carrier. If a third can be
singled out using just the pair, swapping two unmarked people cannot
change that third. This is a substantive determinacy assumption.
It is not a statement that Father, Son and Spirit are interchangeable
when their relations of origin are retained.
-/
namespace Logos.Third
open Communion Subject

universe u
variable {P : Type u}

/-- No choice of names, orientation, chronology, or origin is supplied. -/
def FixedOutside (a b c : P) :=
  a ≠ c ∧ b ≠ c ∧
  ∀ f : P → P, Involutive f → f a = a → f b = b → f c = c

def Canonical (a b : P) := ∃ c, FixedOutside a b c

theorem covers_of_fixed {a b c : P} (h : FixedOutside a b c) : Covers a b c := by
  classical
  intro z
  by_cases x : z = a
  · exact Or.inl x
  by_cases y : z = b
  · exact Or.inr (Or.inl y)
  have e := h.2.2 (swap c z) (swap_twice _ _)
    (swap_fixes h.1 (Ne.symm x)) (swap_fixes h.2.1 (Ne.symm y))
  rw [swap_left] at e
  exact Or.inr (Or.inr e)

theorem fixed_of_covers {a b c : P} (d : Distinct a b c) (all : Covers a b c) :
    FixedOutside a b c := by
  refine ⟨d.2.1,d.2.2,fun f inv fa fb => ?_⟩
  rcases all (f c) with x|y|z
  · exact False.elim (d.2.1 (cancel inv (fa.trans x.symm)))
  · exact False.elim (d.2.2 (cancel inv (fb.trans y.symm)))
  · exact z

/-- One pair suffices. The type may at first be finite or infinite. -/
theorem one_pair_iff (P : Type u) :
    (∃ a b : P, a ≠ b ∧ Canonical a b) ↔ Three P := by
  constructor
  · rintro ⟨a,b,ab,c,h⟩
    exact ⟨a,b,c,⟨ab,h.1,h.2.1⟩,covers_of_fixed h⟩
  · rintro ⟨a,b,c,d,all⟩
    exact ⟨a,b,d.1,c,fixed_of_covers d all⟩

theorem no_unmarked_choice {a b : P} (ab : a ≠ b) :
    ¬ ∃ x : P, ∀ f : P → P, Involutive f → f x = x := by
  classical
  rintro ⟨x,h⟩
  have e (y : P) := (swap_left x y).symm.trans (h _ (swap_twice x y))
  exact ab ((e a).trans (e b).symm)

theorem one_name_insufficient {a b c : P} (d : Distinct a b c) :
    ¬ ∃ x : P, a ≠ x ∧ ∀ f : P → P, Involutive f → f a = a → f x = x := by
  classical
  rintro ⟨x,ax,h⟩
  have e (y : P) (ne : a ≠ y) : y = x :=
    (swap_left x y).symm.trans (h _ (swap_twice x y) (swap_fixes ax ne))
  exact d.2.2 ((e b d.1).trans (e c d.2.1).symm)

noncomputable def tag (a b : P) : P → Profile := by
  classical
  exact fun x => if x = a then .unoriginate else if x = b then .begotten else .proceeding

theorem marked {a b c : P} (d : Distinct a b c) :
    tag a b a = .unoriginate ∧ tag a b b = .begotten ∧ tag a b c = .proceeding := by
  simp [tag,Ne.symm d.1,Ne.symm d.2.1,Ne.symm d.2.2]

theorem separates {a b c : P} (d : Distinct a b c) (all : Covers a b c) :
    Separates (tag a b) := by
  intro x y eq
  obtain ⟨ea,eb,ec⟩ := marked d
  rcases all x with hx|hx|hx <;> rcases all y with hy|hy|hy <;>
    subst x <;> subst y <;> simp_all

theorem any_three_cover {a b c : P} (three : Three P) (d : Distinct a b c) : Covers a b c := by
  obtain ⟨x,y,z,e,all⟩ := three
  have k := separates e all
  intro t
  rcases profiles_cover _ k d (tag x y t) with h|h|h
  · exact Or.inl (k _ _ h)
  · exact Or.inr (Or.inl (k _ _ h))
  · exact Or.inr (Or.inr (k _ _ h))

def SharedOther (L : P → P → Prop) (a b c : P) :=
  FixedOutside a b c ∧ L a c ∧ L b c

/-- A theological reading of strong determinacy. Love alone admits a fourth.
One invariant shared other for one distinct pair is equivalent, in this
setting, to a unique such other for EVERY distinct pair. -/
theorem shared_characterization {L : P → P → Prop} (h : Shared L (fun _ => True)) :
    (∃ a b : P, a ≠ b ∧ Canonical a b) ↔
    OpenLove L ∧ (∀ a b, a ≠ b → ExactlyOne (SharedOther L a b)) := by
  constructor
  · intro pair
    have three := (one_pair_iff P).mp pair
    obtain ⟨x,y,z,d,all⟩ := three
    have full := full_from_sharing h _ (separates d all)
    refine ⟨full,fun a b ab => ?_⟩
    obtain ⟨c,_,ac,bc,ca,cb⟩ := h.2.2 a b True.intro True.intro ab (full a b ab)
    have spread := any_three_cover ((one_pair_iff P).mp pair) (a := a) (b := b) (c := c)
      ⟨ab,ac,bc⟩
    refine ⟨c,⟨fixed_of_covers ⟨ab,ac,bc⟩ spread,ca,cb⟩,fun t ht => ?_⟩
    exact ((spread t).resolve_left (Ne.symm ht.1.1)).resolve_left (Ne.symm ht.1.2.1)
  · rintro ⟨_,each⟩
    obtain ⟨a,b,c,_,_,_,d⟩ := at_least_three h
    obtain ⟨z,hz,_⟩ := each _ _ d.1
    exact ⟨a,b,d.1,z,hz.1⟩

theorem four_has_no_canonical_pair :
    Shared (fun i j : Fin 4 => i ≠ j) (fun _ => True) ∧
    ¬ ∃ a b : Fin 4, a ≠ b ∧ Canonical a b :=
  ⟨fourth_not_excluded.1,fun h => fourth_not_excluded.2.2 ((one_pair_iff _).mp h)⟩

/-- Naming two distinct persons supplies information that cardinality alone
cannot provide. The extra structure admits exactly one name for each profile. -/
theorem names_after_pair {L : P → P → Prop} (h : Shared L (fun _ => True))
    {a b : P} (ne : a ≠ b) (other : Canonical a b) :
    Three P ∧ OpenLove L ∧ ∀ k, ExactlyOne (fun p => tag a b p = k) := by
  obtain ⟨c,k⟩ := other
  have sep := separates (a := a) (b := b) (c := c) ⟨ne,k.1,k.2.1⟩ (covers_of_fixed k)
  have result := from_relations h _ sep
  exact ⟨result.1, full_from_sharing h _ sep,result.2⟩

end Logos.Third
