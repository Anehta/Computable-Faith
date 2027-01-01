import Logos.Practice

/-!
A natural binary treatment rule takes my preferred treatment and yours as
input. It commutes with every change of labels (even coarse-graining).
This is a strong condition, expressing that no other data are available.
The proof evaluates the rule only on the generic pair false,true.
-/
namespace Logos.GoldenRule

structure Policy where
  apply : {A : Type} → A → A → A
  natural : ∀ {A B : Type} (f : A → B) (x y : A),
    f (apply x y) = apply (f x) (f y)

def selfRule : Policy := ⟨fun x _ => x, fun _ _ _ => rfl⟩
def recipientRule : Policy := ⟨fun _ y => y, fun _ _ _ => rfl⟩

def StandsBySelf (p : Policy) := ∀ {A : Type} (x y : A), p.apply x y = x
def TakesRecipientsView (p : Policy) := ∀ {A : Type} (x y : A), p.apply x y = y

/-- The two policies from the earlier discussion exhaust all natural ones. -/
theorem classification (p : Policy) : StandsBySelf p ∨ TakesRecipientsView p := by
  cases test : p.apply false true with
  | false =>
    left
    intro A x y
    have e := p.natural (fun b => if b then y else x) false true
    rw [test] at e
    exact e.symm
  | true =>
    right
    intro A x y
    have e := p.natural (fun b => if b then y else x) false true
    rw [test] at e
    exact e.symm

theorem diagonal (p : Policy) {A : Type} (x : A) : p.apply x x = x := by
  rcases classification p with own | other
  · exact own _ _
  · exact other _ _

theorem exactly_two_behaviors :
    StandsBySelf selfRule ∧ TakesRecipientsView recipientRule ∧
    (∀ p : Policy, ¬ (StandsBySelf p ∧ TakesRecipientsView p)) := by
  refine ⟨fun _ _ => rfl, fun _ _ => rfl, ?_⟩
  rintro p ⟨a,b⟩
  exact Bool.noConfusion ((a false true).symm.trans (b false true))

/-- Every participant cares only whether THEIR OWN reception is their
favorite. No interpersonal comparison or scalar value function is used. -/
def WantsMet {A : Type} (p : Policy) (me other : A) := p.apply other me = me

def Dominates {A : Type} (alternative chosen : Policy) (x y : A) :=
  (WantsMet chosen x y → WantsMet alternative x y) ∧
  (WantsMet chosen y x → WantsMet alternative y x) ∧
  ((¬ WantsMet chosen x y ∧ WantsMet alternative x y) ∨
   (¬ WantsMet chosen y x ∧ WantsMet alternative y x))

def Efficient {A : Type} (p : Policy) (x y : A) :=
  ¬ ∃ q, Dominates q p x y

theorem simultaneous_ideal {A : Type} (p : Policy) (x y : A) :
    Efficient p x y ↔ WantsMet p x y ∧ WantsMet p y x := by
  constructor
  · intro eff
    have ideal (a b : A) : WantsMet recipientRule a b := rfl
    constructor
    · apply Classical.byContradiction
      intro missed
      exact eff ⟨recipientRule, fun _ => ideal _ _, fun _ => ideal _ _,
        Or.inl ⟨missed,ideal _ _⟩⟩
    · apply Classical.byContradiction
      intro missed
      exact eff ⟨recipientRule, fun _ => ideal _ _, fun _ => ideal _ _,
        Or.inr ⟨missed,ideal _ _⟩⟩
  · rintro ⟨hx,hy⟩ ⟨_,_,_,w⟩
    rcases w with h | h
    · exact h.1 hx
    · exact h.1 hy

/-- A single heterogeneous test determines the rule on EVERY set of
treatments, provided the very same natural policy is used in each setting. -/
theorem one_disagreement_suffices {A : Type} {x y : A} (different : x ≠ y)
    (p : Policy) : Efficient p x y ↔ TakesRecipientsView p := by
  constructor
  · intro ok
    rcases classification p with own | other
    · have e : p.apply x y = y := ((simultaneous_ideal p x y).mp ok).2
      exfalso
      exact different ((own x y).symm.trans e)
    · exact other
  · intro other
    exact (simultaneous_ideal p x y).mpr ⟨other _ _,other _ _⟩

/-- If parties want the same thing, efficiency cannot choose between rules. -/
theorem copies_are_insufficient {A : Type} (x : A) :
    Efficient selfRule x x ∧ Efficient recipientRule x x ∧ ¬ TakesRecipientsView selfRule := by
  refine ⟨(simultaneous_ideal _ _ _).mpr ⟨rfl,rfl⟩,
    (simultaneous_ideal _ _ _).mpr ⟨rfl,rfl⟩, ?_⟩
  intro h
  exact Bool.noConfusion (h false true)

/-- A single resource with two incompatible claims makes the pair of top
outcomes impossible, so the costless derivation does not transfer. -/
theorem scarcity (giveTo : Bool) : ¬ (giveTo = false ∧ giveTo = true) :=
  fun h => Bool.noConfusion (h.1.symm.trans h.2)

/-- The common-policy assumption is also real. With a fixed independent
counterpart, switching my own costless action cannot alter my receipt. -/
def received {A : Type} (p q : Policy) (x y : A) : A × A :=
  (q.apply y x, p.apply x y)

def NoUnilateralGain {A : Type} (p q : Policy) (x y : A) :=
  (∀ other, (received other q x y).1 = x → (received p q x y).1 = x) ∧
  (∀ other, (received p other x y).2 = y → (received p q x y).2 = y)

theorem independent_response {A : Type} (p q : Policy) (x y : A) :
    NoUnilateralGain p q x y := ⟨fun _ h => h,fun _ h => h⟩

theorem inefficient_equilibrium :
    NoUnilateralGain selfRule selfRule false true ∧ ¬ Efficient selfRule false true ∧
    Dominates recipientRule selfRule false true := by
  refine ⟨independent_response _ _ _ _, ?_, fun _ => rfl, fun _ => rfl,
    Or.inl ⟨fun h => Bool.noConfusion h, rfl⟩⟩
  intro h
  have met := ((simultaneous_ideal _ _ _).mp h).1
  exact Bool.noConfusion met

end Logos.GoldenRule
