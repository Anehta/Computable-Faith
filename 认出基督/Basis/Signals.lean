import Basis.EraseName
import Basis.ReplyTexts

/-!
Separating situations, encoding a topic and actually using the
available signal are three distinct demands. Beliefs need not be
closed under consequence or complete. The main equivalence quantifies
over all possible speakers and uses no title or proper name.
-/
namespace Basis.Sight
open Logos
set_option maxHeartbeats 2800000
set_option maxRecDepth 6500

abbrev Book (X : Type) := (X → Prop) → Prop
variable {X W Y : Type}

def same (code : X → W) (p : X → Prop) :=
  ∀ x y, code x = code y → (p x ↔ p y)
def paired (b : Book X) := ∀ p q, b p → b q → ∃ x, p x ∧ q x
def reads (b : Book X) (signal : X → Y) (x : X) :=
  b (fun y => signal y = signal x)
def safeAt (f : X → Y) (p : X → Prop) (x : X) :=
  ∀ b : Book X, paired b → reads b f x → b p → p x
def safe (f : X → Y) (p : X → Prop) := ∀ x, safeAt f p x
def atPoint (x : X) : Book X := fun p => p x

theorem agrees (x : X) : paired (atPoint x) := fun _ _ h g => ⟨x,h,g⟩

theorem exactlyAt (f : X → Y) (p : X → Prop) (x : X) :
    safeAt f p x ↔ ∀ y, f y = f x → p y → p x := by
  constructor
  · exact fun a y e t => a (atPoint y) (agrees y) e t
  intro h b a r q
  obtain ⟨y,d,e⟩ := a _ _ r q
  exact h y d e

theorem test (f : X → Y) (p : X → Prop) : safe f p ↔ same f p := by
  constructor
  · intro s x y d
    exact ⟨(exactlyAt f p y).mp (s y) x d,(exactlyAt f p x).mp (s x) y d.symm⟩
  exact fun s x => (exactlyAt f p x).mpr fun y e => (s y x e).mp

theorem possible (f : X → Y) (p : X → Prop) :
    safe f p ↔ Information.Factors f p := by
  rw [test,Information.identifiable_iff f p False]
  exact ⟨fun h x y e => propext (h x y e),fun h x y e => Iff.of_eq (h x y e)⟩

theorem flip (f : X → Y) (p : X → Prop) :
    same f (fun y => ¬p y) ↔ same f p := by
  constructor
  · intro h x y e
    exact ⟨fun a => Classical.byContradiction fun b => (h x y e).mpr b a,
      fun a => Classical.byContradiction fun b => (h x y e).mp b a⟩
  exact fun h x y e => not_congr (h x y e)

def separates (f : W → Y) := ∀ u : W → Prop, Information.Factors f u

theorem separatesExactly (f : W → Y) :
    separates f ↔ ∀ a b, f a = f b → a = b := by
  constructor
  · intro h a b e
    exact (Iff.of_eq (Information.constant_on_fibers (h (fun z => a = z)) e)).mp rfl
  intro g p
  apply (Information.identifiable_iff f p False).mpr
  exact fun x y e => congrArg p (g _ _ e)

theorem price (c : X → W) (f : W → Y) (p : X → Prop) (h : separates f) :
    safe (f ∘ c) p ↔ same c p := by
  rw [test]
  exact ⟨fun a x y e => a x y (congrArg f e),
    fun a x y e => a x y ((separatesExactly _).mp h _ _ e)⟩

theorem allQuestions (f : X → Y) : (∀ p, safe f p) ↔ separates f :=
  ⟨fun h p => (possible _ _).mp (h p),fun h p => (possible _ _).mpr (h p)⟩

theorem exactReading (f : W → Y) (x : W) (h : separates f) (b : Book W)
    (a : paired b) (r : reads b f x) : ∀ p, b p → p x :=
  fun p => (allQuestions _).mpr h p x b a r

theorem lost (f : W → Y) (x : W) :
    ∃ p : Bool × W → Prop, ∃ s, ∃ b : Book (Bool × W),
      paired b ∧ reads b (f ∘ Prod.snd) s ∧ b p ∧ ¬p s ∧ ¬same Prod.snd p := by
  refine ⟨fun t => t.1 = true,(false,x),atPoint (true,x),agrees _,rfl,rfl,
    fun h => Bool.noConfusion h,?_⟩
  exact fun h => Bool.noConfusion ((h (true,x) (false,x) rfl).mp rfl)

end Basis.Sight
