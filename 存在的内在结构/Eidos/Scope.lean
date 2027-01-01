import Eidos.Symmetry

/-!
An additional coherence law across populations. Reading R x y as inclusion in
a list of beneficiaries is optional. No fact about values is used.
-/
namespace Eidos.Scope
abbrev Family := ∀ X : Type, X → X → Prop

def Merges (R : Family) :=
  ∀ {X Y : Type} (f : X → Y), Onto f → ∀ x b, R Y (f x) b ↔ ∃ y, f y = b ∧ R X x y

def NoneIn (R : Family) := ∀ X x y, ¬ R X x y
def SelfOnly (R : Family) := ∀ X x y, R X x y ↔ x = y
def Everyone (R : Family) := ∀ X x y, R X x y
def ReachesOther (R : Family) := ∃ X x y, x ≠ y ∧ R X x y

variable {R : Family} {X : Type}

theorem renames (h : Merges R) : Symmetry.Neutral (R X) := by
  intro e x y
  rw [h e.go e.onto]
  exact ⟨fun hy => ⟨_,rfl,hy⟩,fun ⟨z,eq,hz⟩ => e.injective eq ▸ hz⟩

theorem test (h : Merges R) (x y z : X) (d : z ≠ y) [DecidableEq X] :
    R X x y ↔ R Bool (if x = y then true else false) true := by
  let f (a : X) : Bool := if a = y then true else false
  have fy (a) : f a = true ↔ a = y := by simp [f]
  have onto : Onto f := by
    intro b
    cases b
    · exact ⟨z,by simp [f,d]⟩
    · exact ⟨y,(fy y).mpr rfl⟩
  change R X x y ↔ R Bool (f x) true
  rw [h f onto]
  exact ⟨fun r => ⟨y,(fy y).mpr rfl,r⟩,fun ⟨a,e,ha⟩ => (fy a).mp e ▸ ha⟩

theorem other (h : Merges R) {x y : X} (d : x ≠ y) :
    R X x y ↔ R Bool false true := by
  classical
  simpa [d] using test h x y x d

theorem two_to_one (h : Merges R) (o : R Bool false true) : R Bool true true := by
  let f : Option Bool → Bool := fun a => a.isSome
  have onto : Onto f := by
    intro b
    cases b
    · exact ⟨none,rfl⟩
    · exact ⟨some false,rfl⟩
  have r : R (Option Bool) (some false) (some true) :=
    (other h (by decide : some false ≠ some true)).mpr o
  exact (h f onto (some false) true).mpr ⟨some true,rfl,r⟩

theorem self (h : Merges R) (x : X) : R X x x ↔ R Bool true true := by
  classical
  by_cases diff : ∃ z, z ≠ x
  · obtain ⟨z,d⟩ := diff
    simpa using test h x x z d
  · have onto : Onto (fun _ : Bool => x) := by
      intro y
      exact ⟨true,Classical.byContradiction fun n => diff ⟨y,Ne.symm n⟩⟩
    rw [show R X x x ↔ _ from h (fun _ : Bool => x) onto true x]
    constructor
    · rintro ⟨b,_,r⟩
      cases b
      · exact two_to_one h ((other h (by decide : true ≠ false)).mp r)
      · exact r
    · exact fun r => ⟨_,rfl,r⟩

theorem universal (h : Merges R) (someOther : ReachesOther R) : Everyone R := by
  obtain ⟨_,_,_,d,r⟩ := someOther
  have o := (other h d).mp r
  intro X x y
  by_cases e : x = y
  · subst y; exact (self h x).mpr (two_to_one h o)
  · exact (other h e).mpr o

theorem classification (R : Family) :
    Merges R ↔ NoneIn R ∨ SelfOnly R ∨ Everyone R := by
  constructor
  · intro h
    by_cases away : ReachesOther R
    · exact Or.inr (Or.inr (universal h away))
    have eq {X : Type} (x y : X) (r : R X x y) : x = y :=
      Classical.byContradiction fun d => away ⟨X,x,y,d,r⟩
    by_cases a : R Bool true true
    · exact Or.inr (Or.inl fun _ x y =>
        ⟨eq x y,fun e => e ▸ (self h x).mpr a⟩)
    · exact Or.inl fun _ x y r => a ((self h x).mp ((eq _ _ r).symm ▸ r))
  · intro law X Y f onto x b
    rcases law with n|d|e
    · exact ⟨fun r => False.elim (n _ _ _ r),fun ⟨_,_,r⟩ => False.elim (n _ _ _ r)⟩
    · rw [d]
      constructor
      · intro r; exact ⟨x,r,(d _ _ _).mpr rfl⟩
      · rintro ⟨y,h,r⟩; exact (congrArg f ((d _ _ _).mp r)).trans h
    · obtain ⟨y,hy⟩ := onto b
      exact ⟨fun _ => ⟨y,hy,e _ _ _⟩,fun _ => e _ _ _⟩

theorem selfish : Merges (fun _ x y => x = y) ∧ ¬ Everyone (fun _ x y => x = y) := by
  refine ⟨(classification _).mpr (.inr (.inl fun _ _ _ => Iff.rfl)),fun all => ?_⟩
  exact Bool.false_ne_true (all Bool false true)

theorem others_fail : (∀ X : Type, Symmetry.Neutral (fun x y : X => x ≠ y)) ∧
    ¬ Merges (fun _ x y => x ≠ y) := by
  refine ⟨fun _ => (Symmetry.classification _).mpr (.inr (.inr (.inl fun _ _ => Iff.rfl))),?_⟩
  intro h
  exact two_to_one h Bool.false_ne_true rfl

end Eidos.Scope
