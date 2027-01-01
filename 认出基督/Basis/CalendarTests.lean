import Basis.Range
/-! Retain *arbitrary* yes/no examples chosen in advance. Determine
their joint consistency, all forced verdicts and all possible verdicts.
Works with infinitely many training records. No finite search restriction. -/
namespace Basis.Verdict
set_option maxHeartbeats 5500000
set_option maxRecDepth 5800

abbrev Examples := Calendar → Prop
variable {X : Type} (p q : Examples)

def coherent := ∀ a b, p a → q b → ¬atLeast a b
def fits (f : Rule X) := regular f ∧ (∀ x a, p a → f x a) ∧ (∀ x a, q a → ¬f x a)
def lower : Rule X := fun _ a => ∃ b, p b ∧ atLeast b a
def upper : Rule X := fun _ a => ∀ b, q b → ¬atLeast a b

theorem least (h : coherent p q) : fits p q (lower p : Rule X) := by
  refine ⟨(monotone _).mpr ?_,fun _ a g => ⟨a,g,refl a⟩,?_⟩
  · rintro _ _ _ _ u ⟨j,k,r⟩
    exact ⟨j,k,trans r u⟩
  · rintro _ b n ⟨a,g,e⟩
    exact h a b g n e

theorem greatest (h : coherent p q) : fits p q (upper q : Rule X) := by
  refine ⟨(monotone _).mpr ?_,fun _ a g b n => h a b g n,?_⟩
  · exact fun _ _ _ _ v u b n w => u b n (trans v w)
  · exact fun _ b n u => u b n (refl b)

theorem consistent (x : X) : (∃ f : Rule X, fits p q f) ↔ coherent p q := by
  constructor
  · rintro ⟨f,h,y,n⟩ a b g d w
    exact n x b d ((monotone f).mp h x x _ _ w (y x a g))
  · exact fun h => ⟨_,least _ _ h⟩

theorem predictions (h : coherent p q) (x : X) (a) :
    ((∀ f : Rule X, fits p q f → f x a) ↔ ∃ b, p b ∧ atLeast b a) ∧
    ((∃ f : Rule X, fits p q f ∧ f x a) ↔ ∀ b, q b → ¬atLeast a b) := by
  refine ⟨⟨fun e => e _ (least p q h),?_⟩,⟨?_,fun e => ⟨_,greatest p q h,e⟩⟩⟩
  · rintro ⟨b,t,l⟩ f s
    exact (monotone f).mp s.1 x x b a l (s.2.1 x b t)
  · rintro ⟨f,s,w⟩ b r u
    exact s.2.2 x b r ((monotone f).mp s.1 x x a b u w)

theorem onlyStandards (i) (y : p i) (j) (n : q j) (f : Rule X) (s : fits p q f)
    (x : X) : standard f :=
  ⟨s.1,⟨_,_,s.2.1 x _ y⟩,⟨_,_,s.2.2 x _ n⟩⟩

def calibration (f : Rule X) := ∀ x a, p a → f x a

/-- The exact cost of asking for a positive profile that goes beyond
the answer itself on an already established lasting schedule. -/
theorem sameQuestion (x : X) (a) (u : lasts a) :
    (∀ f : Rule X, regular f → (calibration p f ↔ f x a)) ↔
    (∃ b, p b) ∧ ∀ b, p b → lasts b := by
  constructor
  · intro h
    have active : ∃ b, p b := by
      apply Classical.byContradiction
      intro n
      exact (h (fun _ _ => False) ((monotone _).mpr (fun _ _ _ _ _ z => z))).mp
        (fun _ b g => n ⟨b,g⟩)
    exact ⟨active,fun b g => (h _ (validNarrow x).1).mpr u x b g⟩
  · rintro ⟨⟨b,y⟩,all⟩ f g
    exact ⟨fun d => (truth f g x a u).mp ⟨_,_,d x b y⟩,
      fun v z c s => (truth f g z c (all c s)).mp ⟨x,a,v⟩⟩

theorem noReturn (x : X) (a b) (u : lasts a) (e : ¬ lasts b) (r : returns b) :
    (∀ f : Rule X, regular f → f x b → f x a) ∧
    (∃ f : Rule X, standard f ∧ overlap f ∧ f x a ∧ ¬ f x b) ∧
    (∃ f : Rule X, standard f ∧ overlap f ∧ f x a ∧ f x b) := by
  obtain ⟨s,v,w⟩ := witness x b r
  exact ⟨fun f h z => (truth f h x a u).mp ⟨x,b,z⟩,⟨_,validNarrow x,intersects,u,e⟩,
    _,s,v,must _ s x _ u,w⟩

theorem boundedIdentical (x : X) (a b) (m : bounded a) (n : bounded b)
    (f : Rule X) (g : regular f) : f x a ↔ f x b := by
  have d := (refusal f g x a m).symm.trans (refusal f g x b n)
  exact Classical.not_not.symm.trans ((not_congr d).trans Classical.not_not)

end Basis.Verdict
