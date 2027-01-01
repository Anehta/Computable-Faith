import Eidos.Pairing
import Eidos.Scenes

namespace Eidos.Cardinal
open Pairing Support Bearer
universe u v
variable {X : Type u} {Y : Type v}

theorem transport {a b c : X} (h : Trio a b c) (e : Iso X Y) :
    Trio (e.go a) (e.go b) (e.go c) := by
  refine ⟨fun r => h.1 (e.injective r),fun r => h.2.1 (e.injective r),
    fun r => h.2.2.1 (e.injective r),fun t => ?_⟩
  obtain ⟨x,rfl⟩ := e.onto t
  rcases h.2.2.2 x with rfl|rfl|rfl
  · exact .inl rfl
  · exact .inr (.inl rfl)
  · exact .inr (.inr rfl)

theorem any_pair (t : Three X) {x y : X} (d : x ≠ y) :
    ∃ z, Trio x y z := by
  obtain ⟨a,b,c,h⟩ := t
  obtain ⟨e,hx,hy⟩ := Symmetry.pair h.1 d
  exact ⟨e.go c,by simpa only [hx,hy] using transport h e⟩

theorem answer (t : Three X) (x y : X) : One (Returns x y) := by
  by_cases d : x = y
  · subst y
    exact ⟨x,.inl ⟨rfl,rfl⟩,fun _ h => h.elim And.right (fun r => False.elim (r.1 rfl))⟩
  · obtain ⟨z,h⟩ := any_pair t d
    refine ⟨z,.inr ⟨d,h.2.1,h.2.2.1⟩,?_⟩
    rintro v (⟨s,_⟩|⟨_,a,b⟩)
    · exact False.elim (d s)
    · rcases h.2.2.2 v with e|e|e
      · exact False.elim (a e)
      · exact False.elim (b e)
      · exact e

theorem construct (t : Three X) : One (Law (X := X)) := by
  let b := fun x y : X => Classical.choose (answer t x y)
  have spec (x y) : Returns x y (b x y) := (Classical.choose_spec (answer t x y)).1
  have uniq (x y z) (a : Returns x y z) : z = b x y :=
    (Classical.choose_spec (answer t x y)).2 z a
  have law : Law b := by
    constructor
    · intro x y
      apply uniq
      rcases spec x y with ⟨rfl,h⟩|⟨d,l,r⟩
      · exact .inl ⟨rfl,h⟩
      · exact .inr ⟨Ne.symm d,r,l⟩
    · intro e x y
      symm
      apply uniq
      rcases spec x y with ⟨rfl,h⟩|⟨d,l,r⟩
      · exact .inl ⟨rfl,congrArg _ h⟩
      · exact .inr ⟨fun h => d (e.injective h),fun h => l (e.injective h),
          fun h => r (e.injective h)⟩
  exact ⟨b,law,fun _ g => determined g law⟩

theorem exact_three (m : Many X) : (∃ b : Op X, Law b) ↔ Three X :=
  ⟨fun ⟨_,h⟩ => size h m,fun t => (construct t).imp fun _ h => h.1⟩

theorem unrestricted (X : Type u) :
    One (Law (X := X)) ↔ (∀ x y : X, x = y) ∨ Three X := by
  constructor
  · rintro ⟨b,h,_⟩
    by_cases m : Many X
    · exact .inr (size h m)
    · exact .inl fun x y => Classical.byContradiction fun d => m ⟨x,y,d⟩
  · rintro (u|t)
    · have h : Law (fun x _ : X => x) := ⟨u,fun _ _ _ => rfl⟩
      exact ⟨_,h,fun _ g => determined g h⟩
    · exact construct t

theorem few_names : Three (Option Bool) := by
  refine ⟨none,some false,some true,by decide,by decide,by decide,?_⟩
  rintro (_|(_|_)) <;> simp

theorem not_two : ¬ ∃ b : Op Bool, Law b := by
  rintro ⟨b,h⟩
  obtain ⟨l,r⟩ := neither h Bool.false_ne_true
  cases eq : b false true
  · exact l eq
  · exact r eq

theorem independent : (∃ b : Op Bool, Comm b) ∧ (∃ b : Op Bool, Neutral b) ∧
    ¬ ∃ b : Op Bool, Law b :=
  ⟨⟨fun _ _ => true,fun _ _ => rfl⟩,⟨fun a _ => a,fun _ _ _ => rfl⟩,not_two⟩

theorem actual_model :
    Filled (Scenes.copies (Option Bool)) ∧ Shared (Scenes.copies (Option Bool)) ∧
    (¬ ∃ a, Climb (Scenes.copies (Option Bool)) a) ∧
    Three (Core (Scenes.copies (Option Bool))) ∧
    One (Law (X := Core (Scenes.copies (Option Bool)))) := by
  obtain ⟨e⟩ := Scenes.exact_copies (Option Bool)
  obtain ⟨x,y,z,t⟩ := few_names
  have k : Three (Core (Scenes.copies (Option Bool))) := ⟨_,_,_,transport t e⟩
  have h := Scenes.common (show Nonempty (Option Bool) from ⟨none⟩)
  exact ⟨h.1,h.2.1,h.2.2.1,k,construct k⟩

theorem single_profile {V : Y → X → Prop} (m : Many (Core V))
    {b : Op (Core V)} (law : Law b) :
    One (fun p => ∃ r : Core V, p = Profile V r.val) ∧ Three (Core V) ∧
      ¬ One (Always V) := by
  obtain ⟨a,c,d⟩ := m
  exact ⟨one_profile ⟨a⟩,size law ⟨a,c,d⟩,fun z => d ((individuals ⟨a⟩).mp z a c)⟩

end Eidos.Cardinal
