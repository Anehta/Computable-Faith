import Logos.Third

/-!
Generate terms from ONE marked point, an involution, and a binary operation.
There is no field specifying the size of the carrier. The binary laws are
the Steiner quasigroup identities. The involution is an automorphism.

The result is about a generated relational structure. Applying the roles
to divine persons is an extra interpretation. The binary operation is NOT
a relation of eternal procession, birth, rank, or temporal production.
-/
namespace Logos.Generation
open Communion

universe u
variable {X : Type u}

structure System (X : Type u) where
  seed : X
  image : X → X
  share : X → X → X

structure Laws (g : System X) : Prop where
  reflect : ∀ x, g.image (g.image x) = x
  alike : ∀ x, g.share x x = x
  exchange : ∀ x y, g.share x y = g.share y x
  recover : ∀ x y, g.share x (g.share x y) = y
  respect : ∀ x y, g.image (g.share x y) = g.share (g.image x) (g.image y)

inductive Term where
  | point
  | reflect (t : Term)
  | pair (t s : Term)
  deriving DecidableEq

def eval (g : System X) : Term → X
  | .point => g.seed
  | .reflect t => g.image (eval g t)
  | .pair t s => g.share (eval g t) (eval g s)

variable (g : System X)

def other := g.image g.seed
def together := g.share g.seed (other g)
def Moves := g.seed ≠ other g
def Expressible (x : X) := ∃ t, eval g t = x
def Generated := ∀ x, Expressible g x
def Closed (p : X → Prop) := p g.seed ∧ (∀ x, p x → p (g.image x)) ∧
  ∀ x y, p x → p y → p (g.share x y)

theorem term_closed : Closed g (Expressible g) := by
  refine ⟨⟨.point,rfl⟩,?_,?_⟩
  · rintro x ⟨t,rfl⟩
    exact ⟨.reflect t,rfl⟩
  · rintro x y ⟨t,rfl⟩ ⟨s,rfl⟩
    exact ⟨.pair t s,rfl⟩

theorem term_least {p : X → Prop} (h : Closed g p) (x : X) (e : Expressible g x) :
    p x := by
  obtain ⟨t,rfl⟩ := e
  induction t with
  | point => exact h.1
  | reflect _ ih => exact h.2.1 _ ih
  | pair _ _ it is' => exact h.2.2 _ _ it is'

theorem generation_iff : Generated g ↔ ∀ p, Closed g p → ∀ x, p x :=
  ⟨fun all _ h x => term_least g h x (all x), fun all => all _ (term_closed g)⟩

variable {g}

theorem separate (laws : Laws g) {a b : X} (ne : a ≠ b) :
    Distinct a b (g.share a b) := by
  have off (x y : X) (diff : x ≠ y) (same : x = g.share x y) : False :=
    diff ((laws.alike x).symm.trans ((congrArg (g.share x) same).trans (laws.recover x y)))
  exact ⟨ne, off _ _ ne, fun e => off b a (Ne.symm ne) (e.trans (laws.exchange a b))⟩

theorem three_witnesses (laws : Laws g) (moves : Moves g) :
    Distinct g.seed (other g) (together g) := separate laws moves

theorem reflection_fixes_third (laws : Laws g) :
    g.image (together g) = together g := by
  unfold together other
  rw [laws.respect,laws.reflect,laws.exchange]

/-- The closure calculation uses the five laws only on the displayed terms. -/
theorem closed_triple (laws : Laws g) :
    Closed g (fun x => x = g.seed ∨ x = other g ∨ x = together g) := by
  have aa := laws.alike g.seed
  have bb := laws.alike (other g)
  have cc := laws.alike (together g)
  have ab : g.share g.seed (other g) = together g := rfl
  have ac : g.share g.seed (together g) = other g := laws.recover _ _
  have bc : g.share (other g) (together g) = g.seed := by
    unfold together
    rw [laws.exchange g.seed, laws.recover]
  have ba := (laws.exchange (other g) g.seed).trans ab
  have ca := (laws.exchange (together g) g.seed).trans ac
  have cb := (laws.exchange (together g) (other g)).trans bc
  refine ⟨Or.inl rfl,?_,?_⟩
  · rintro x (rfl|rfl|rfl)
    · exact Or.inr (Or.inl rfl)
    · exact Or.inl (laws.reflect g.seed)
    · exact Or.inr (Or.inr (reflection_fixes_third laws))
  · rintro x y (rfl|rfl|rfl) (rfl|rfl|rfl) <;> simp only [aa,bb,cc,ab,ba,ac,ca,bc,cb] <;> simp

theorem normal_forms (laws : Laws g) (x : X) :
    Expressible g x ↔ x = g.seed ∨ x = other g ∨ x = together g := by
  refine ⟨term_least g (closed_triple laws) x, ?_⟩
  rintro (rfl|rfl|rfl)
  · exact ⟨.point,rfl⟩
  · exact ⟨.reflect .point,rfl⟩
  · exact ⟨.pair .point (.reflect .point),rfl⟩

theorem when_fixed (laws : Laws g) (no : ¬ Moves g) (x : X) :
    Expressible g x ↔ x = g.seed := by
  have h : other g = g.seed := (Classical.byContradiction no : g.seed = other g).symm
  have e : together g = g.seed := (congrArg (g.share g.seed) h).trans (laws.alike _)
  simp [normal_forms laws x,h,e]

/-- No bound on the ambient type. The smallest closed part has one or
three elements and a nontrivial reflection distinguishes the two cases. -/
theorem one_or_three (laws : Laws g) :
    ((∀ x, Expressible g x ↔ x = g.seed) ∧ ¬ Moves g) ∨
    (Distinct g.seed (other g) (together g) ∧
      ∀ x, Expressible g x ↔ x = g.seed ∨ x = other g ∨ x = together g) := by
  by_cases m : Moves g
  · exact Or.inr ⟨three_witnesses laws m,normal_forms laws⟩
  · exact Or.inl ⟨when_fixed laws m,m⟩

theorem three_of_generation (laws : Laws g) (m : Moves g) (generate : Generated g) :
    Three X :=
  ⟨_,_,_,three_witnesses laws m, fun x => (normal_forms laws x).mp (generate x)⟩

theorem canonical_derived (laws : Laws g) (m : Moves g) (generate : Generated g) :
    Third.Canonical g.seed (other g) :=
  ⟨together g,Third.fixed_of_covers (three_witnesses laws m)
    (fun x => (normal_forms laws x).mp (generate x))⟩

theorem unique_fixed (laws : Laws g) (m : Moves g) :
    ExactlyOne (fun x => Expressible g x ∧ g.image x = x) := by
  refine ⟨together g,⟨(normal_forms laws _).mpr (Or.inr (Or.inr rfl)),
    reflection_fixes_third laws⟩,?_⟩
  rintro x ⟨hx,fixed⟩
  rcases (normal_forms laws _).mp hx with rfl|rfl|e
  · exact False.elim (m fixed.symm)
  · exact False.elim (m ((laws.reflect g.seed).symm.trans fixed))
  · exact e

end Logos.Generation
