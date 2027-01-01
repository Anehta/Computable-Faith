import Basis.SightCases

/-!
First choose a complete rule, before singling out the actual case.
It assigns a book of beliefs to each possible observation. Test it on
every profile. A true answer need not be given, and an authorization
to speak can be strictly stronger than the truth of the claim.
-/
namespace Basis.Sight.Fixed
open Replies
set_option maxHeartbeats 6500000
set_option maxRecDepth 7400

variable {X W Y : Type} (f : X → Y)
abbrev Rulebook (X Y : Type) := Y → Book X

def disciplined (b : Rulebook X Y) :=
  ∀ z, reads (b (f z)) f z ∧ paired (b (f z))
def allows (b : Rulebook X Y) (p : X → Prop) (z : X) := b (f z) p
def may (p : X → Prop) (y : Y) := ∃ z, f z = y ∧ p z

theorem compatible (b : Rulebook X Y) (h : disciplined f b)
    (p : X → Prop) (z : X) (a : allows f b p z) : may f p (f z) :=
  (exactlyAtWitness (h z).2 (h z).1 a)
where
  exactlyAtWitness {b : Book X} (s : paired b) (r : reads b f z) (t : b p) :
      may f p (f z) := s _ _ r t

theorem guarantee (b : Rulebook X Y) (h : disciplined f b)
    (p : X → Prop) (e : same f p) (z : X) (g : allows f b p z) : p z :=
  (test _ _).mpr e z _ (h z).2 (h z).1 g

def knowsSignal (u : Y → Prop) (p : X → Prop) : Rulebook X Y :=
  fun s q => q = (fun z => f z = s) ∨ (u s ∧ q = p)

/-- A book that contains the signal fact itself can be required to
accept the queried predicate when that predicate IS the signal fact.
No closure under implication is presumed. -/
theorem books (u : Y → Prop) (p : X → Prop)
    (m : ∀ z, u (f z) → may f p (f z)) :
    disciplined f (knowsSignal f u p) := by
  intro z
  refine ⟨.inl rfl,?_⟩
  rintro a c (rfl | ⟨s,rfl⟩) (rfl | ⟨t,rfl⟩)
  · exact ⟨z,rfl,rfl⟩
  · exact m z t
  · obtain ⟨y,g,q⟩ := m z s
    exact ⟨y,q,g⟩
  obtain ⟨y,_,q⟩ := m z s
  exact ⟨y,q,q⟩

theorem allBefore (p : X → Prop) :
    (∀ b, disciplined f b → ∀ z, allows f b p z → p z) ↔ same f p := by
  constructor
  · intro h
    have t := h _ (books f (may f p) p (fun _ => id))
    intro x y e
    exact ⟨fun a => t y (.inr ⟨⟨x,e,a⟩,rfl⟩),fun a => t x (.inr ⟨⟨y,e.symm,a⟩,rfl⟩)⟩
  exact fun d b s => guarantee f b s p d

theorem atOne (p : X → Prop) (x : X) (d : same f p) :
    (∃ b, disciplined f b ∧ allows f b p x) ↔ p x := by
  constructor
  · rintro ⟨b,h,a⟩
    exact guarantee f b h p d x a
  intro t
  exact ⟨_,books f (may f p) p (fun _ => id),.inr ⟨⟨x,rfl,t⟩,rfl⟩⟩

theorem exactAnswers (p v : X → Prop) :
    (∃ b, disciplined f b ∧ ∀ x, allows f b p x ↔ v x) ↔
    same f v ∧ (∀ x, v x → may f p (f x)) ∧
      (∀ x, p = (fun z => f z = f x) → v x) := by
  constructor
  · rintro ⟨b,g,a⟩
    refine ⟨?_,fun x t => compatible f b g p x ((a x).mpr t),?_⟩
    · intro x y e
      rw [←a x,←a y]
      unfold allows
      rw [e]
    intro x d
    apply (a x).mp
    unfold allows
    rw [d]
    exact (g x).1
  rintro ⟨s,q,e⟩
  have lift (x) : may f v (f x) ↔ v x :=
    ⟨fun ⟨y,d,a⟩ => (s y x d).mp a,fun t => ⟨x,rfl,t⟩⟩
  refine ⟨_,books f (may f v) p (fun x h => q x ((lift x).mp h)),?_⟩
  intro x
  exact ⟨fun a => a.elim (e x) (fun d => (lift x).mp d.1),
    fun t => .inr ⟨(lift x).mpr t,rfl⟩⟩

theorem range (p v : X → Prop) (s : separates f)
    (u t : X) (n : u ≠ t) (a : p u) (d : p t) :
    (∃ b, disciplined f b ∧ ∀ x, allows f b p x ↔ v x) ↔ ∀ z, v z → p z := by
  rw [exactAnswers]
  have eq := (separatesExactly _).mp s
  constructor
  · rintro ⟨_,h,_⟩ x k
    obtain ⟨y,r,g⟩ := h x k
    exact eq _ _ r ▸ g
  intro g
  refine ⟨fun x y e => ?_,fun x h => ⟨x,rfl,g _ h⟩,?_⟩
  · rw [eq x y e]
  intro x e
  rw [e] at a d
  exact False.elim (n (eq _ _ (a.trans d.symm)))

theorem mapped (c : X → W) (s : W → Y) (p : X → Prop) (g : separates s) :
    (∀ b, disciplined (s ∘ c) b → ∀ z, allows (s ∘ c) b p z → p z) ↔
      same c p :=
  (allBefore _ _).trans ((test _ _).symm.trans (price _ _ _ g))

end Basis.Sight.Fixed
