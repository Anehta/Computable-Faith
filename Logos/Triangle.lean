import Logos.Generation

/-!
The three-element algebra is an initial object among pointed systems
satisfying the five identities. It is constructed AFTER the unbounded
generation theorem. It is a complete decision procedure for equality of
closed terms in every non-degenerate system.
-/
namespace Logos.Triangle
open Generation Communion
open Profile

universe u v
variable {X : Type u} {Y : Type v}

def turn : Profile → Profile
  | unoriginate => begotten
  | begotten => unoriginate
  | proceeding => proceeding

def combine : Profile → Profile → Profile
  | unoriginate, unoriginate => unoriginate
  | begotten, begotten => begotten
  | proceeding, proceeding => proceeding
  | unoriginate, begotten | begotten, unoriginate => proceeding
  | unoriginate, proceeding | proceeding, unoriginate => begotten
  | begotten, proceeding | proceeding, begotten => unoriginate

def base : System Profile := ⟨unoriginate,turn,combine⟩

theorem obeys : Laws base := by
  constructor
  · intro x; cases x <;> rfl
  · intro x; cases x <;> rfl
  · intro x y; cases x <;> cases y <;> rfl
  · intro x y; cases x <;> cases y <;> rfl
  · intro x y; cases x <;> cases y <;> rfl

theorem change : Moves base := by unfold Moves other base turn; decide

theorem reaches : Generated base := by
  intro x
  apply (normal_forms obeys x).mpr
  cases x
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)

structure Preserves (g : System X) (h : System Y) (f : X → Y) : Prop where
  point : f g.seed = h.seed
  image : ∀ x, f (g.image x) = h.image (f x)
  pair : ∀ x y, f (g.share x y) = h.share (f x) (f y)

theorem natural {g : System X} {h : System Y} {f : X → Y}
    (hom : Preserves g h f) (t : Term) : f (eval g t) = eval h t := by
  induction t with
  | point => exact hom.point
  | reflect _ ih => rw [eval,hom.image,ih,eval]
  | pair _ _ h₁ h₂ => rw [eval,hom.pair,h₁,h₂,eval]

theorem determined {g : System X} {h : System Y} (all : Generated g) {f k : X → Y}
    (p : Preserves g h f) (q : Preserves g h k) : f = k := by
  funext x
  obtain ⟨t,rfl⟩ := all x
  exact (natural p t).trans (natural q t).symm

def interpret (g : System X) : Profile → X
  | unoriginate => g.seed
  | begotten => other g
  | proceeding => together g

variable {g : System X}

theorem realizes (laws : Laws g) : Preserves base g (interpret g) := by
  have bc : g.share (other g) (together g) = g.seed := by
    unfold together
    rw [laws.exchange g.seed,laws.recover]
  refine ⟨rfl,?_,?_⟩
  · intro x
    cases x
    · rfl
    · exact (laws.reflect _).symm
    · exact (reflection_fixes_third laws).symm
  · intro x y
    cases x <;> cases y
    · exact (laws.alike _).symm
    · rfl
    · exact (laws.recover _ _).symm
    · exact laws.exchange _ _
    · exact (laws.alike _).symm
    · exact bc.symm
    · exact (laws.recover g.seed (other g)).symm.trans (laws.exchange _ _)
    · exact bc.symm.trans (laws.exchange _ _)
    · exact (laws.alike _).symm

theorem initial (laws : Laws g) : ExactlyOne (Preserves base g) :=
  ⟨interpret g, realizes laws, fun _ h => determined reaches h (realizes laws)⟩

theorem faithful (laws : Laws g) (m : Moves g) :
    ∀ a b, interpret g a = interpret g b → a = b := by
  obtain ⟨d,e,f⟩ := three_witnesses laws m
  intro x y
  cases x <;> cases y <;> simp [interpret,d,e,f,Ne.symm d,Ne.symm e,Ne.symm f]

theorem range_iff (laws : Laws g) (x : X) :
    (∃ p, interpret g p = x) ↔ Expressible g x := by
  constructor
  · rintro ⟨p,rfl⟩
    obtain ⟨t,rfl⟩ := reaches p
    exact ⟨t,(natural (realizes laws) _).symm⟩
  · rintro ⟨t,rfl⟩
    exact ⟨eval base t,natural (realizes laws) _⟩

theorem isomorphism (laws : Laws g) (m : Moves g) (all : Generated g) :
    ∀ x, ExactlyOne (fun p => interpret g p = x) := by
  intro x
  obtain ⟨p,h⟩ := (range_iff laws _).mpr (all x)
  exact ⟨p,h,fun z e => faithful laws m z p (e.trans h.symm)⟩

theorem completeness (laws : Laws g) (m : Moves g) (s t : Term) :
    eval g s = eval g t ↔ eval base s = eval base t := by
  rw [← natural (realizes laws) s, ← natural (realizes laws) t]
  exact ⟨faithful laws m _ _,congrArg _⟩

/-- The very same judgment works for systems on different types. -/
theorem same_equations {h : System Y} (lg : Laws g) (mg : Moves g)
    (lh : Laws h) (mh : Moves h) (s t : Term) :
    eval g s = eval g t ↔ eval h s = eval h t :=
  (completeness lg mg _ _).trans (completeness lh mh _ _).symm

def equalTest (s t : Term) := decide (eval base s = eval base t)

theorem test_exact (laws : Laws g) (m : Moves g) (s t : Term) :
    equalTest s t = true ↔ eval g s = eval g t := by
  unfold equalTest
  rw [decide_eq_true_eq, completeness laws m]

/-- On any generated system there is no remaining freedom in maps that
preserve the marked point and both operations. -/
theorem rigid (all : Generated g) (f : X → X) (p : Preserves g g f) : f = id :=
  determined all p ⟨rfl,fun _ => rfl,fun _ _ => rfl⟩

end Logos.Triangle
