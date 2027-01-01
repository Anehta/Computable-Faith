import Std

/-!
The starting vocabulary has no individual constant and no nonlogical
predicate. A carrier may be empty until we explicitly require Nonempty.
The distinction between a logical witness and a natural choice matters.
-/
namespace Arche

universe u v w

def Unique {X : Sort u} (p : X → Prop) :=
  ∃ x, p x ∧ ∀ y, p y → y = x

def Inj {X : Sort u} {Y : Sort v} (f : X → Y) :=
  ∀ ⦃x y⦄, f x = f y → x = y

def Onto {X : Sort u} {Y : Sort v} (f : X → Y) :=
  ∀ y, ∃ x, f x = y

def Bij {X : Sort u} {Y : Sort v} (f : X → Y) := Inj f ∧ Onto f

theorem Unique.eq {X : Sort u} {p : X → Prop} (one : Unique p) {x y : X}
    (hx : p x) (hy : p y) : x = y := by
  obtain ⟨_,_,h⟩ := one
  exact (h _ hx).trans (h _ hy).symm

namespace Bare

variable {X : Type u} {Y : Type v}

def IsThere (A : Type u) := ∃ x : A, x = x

theorem start : IsThere X ↔ Nonempty X := by
  constructor
  · rintro ⟨x,_⟩; exact ⟨x⟩
  · rintro ⟨x⟩; exact ⟨x,rfl⟩

theorem genuine_input : ¬ IsThere Empty := by rintro ⟨x,_⟩; cases x

def Fixed (p : X → Prop) := ∀ f : X → X, Bij f → ∀ x, p x ↔ p (f x)
def Same (p : X → Prop) := ∀ x y, p x ↔ p y

theorem exchange (x y : X) : ∃ f : X → X, Bij f ∧ f x = y := by
  classical
  let f : X → X := fun z => if z = x then y else if z = y then x else z
  have loop (z : X) : f (f z) = z := by
    by_cases a : z = x
    · subst z
      by_cases b : y = x
      · subst y; simp [f]
      · simp [f,b]
    by_cases b : z = y
    · subst z; simp [f,a]
    simp [f,a,b]
  exact ⟨f,⟨fun {_ _} e => (loop _).symm.trans ((congrArg f e).trans (loop _)),
    fun z => ⟨f z,loop z⟩⟩,by simp [f]⟩

theorem orbit (p : X → Prop) : Fixed p ↔ Same p := by
  constructor
  · intro inv x y
    obtain ⟨f,b,rfl⟩ := exchange x y
    exact inv f b x
  · exact fun same _ _ _ => same _ _

theorem no_distinction (p : X → Prop) (inv : Fixed p) :
    (∀ x, p x) ∨ (∀ x, ¬ p x) := by
  by_cases some : ∃ x, p x
  · obtain ⟨x,h⟩ := some
    exact Or.inl fun y => ((orbit p).mp inv x y).mp h
  · exact Or.inr fun x h => some ⟨x,h⟩

theorem price_of_naming (h : Nonempty X) :
    (∃ p : X → Prop, Fixed p ∧ Unique p) ↔ ∀ x y : X, x = y := by
  constructor
  · rintro ⟨p,inv,x,hx,uniq⟩ a b
    have all (y) := uniq y (((orbit p).mp inv x y).mp hx)
    exact (all a).trans (all b).symm
  · intro one
    obtain ⟨a⟩ := h
    exact ⟨fun _ => True,fun _ _ _ => Iff.rfl,a,trivial,fun y _ => one y a⟩

theorem no_natural_choice :
    ¬ ∃ pick : (A : Type) → Nonempty A → A,
      ∀ (A : Type) (p : Nonempty A) (f : A → A), Bij f → f (pick A p) = pick A p := by
  rintro ⟨pick,h⟩
  have flip : Bij Bool.not := by
    constructor
    · intro x y; cases x <;> cases y <;> decide
    · intro x; exact ⟨!x,by cases x <;> rfl⟩
  have impossible (b : Bool) : (!b) ≠ b := by cases b <;> decide
  exact impossible _ (h Bool ⟨false⟩ _ flip)

/-- Allow *any* class of backgrounds or logics. A faithful derivation cannot
distinguish two admissible extensions of the same background by a new fact. -/
theorem indistinguishable {Model : Type w} (reduct : Model → X)
    (assumptions : X → Prop) (target : Model → Prop) {a b : Model}
    (ok : assumptions (reduct a)) (same : reduct a = reduct b)
    (yes : target a) (no : ¬target b) :
    ¬ (∀ m, assumptions (reduct m) → target m) ∧
    ¬ (∀ m, assumptions (reduct m) → ¬target m) :=
  ⟨fun force => no (force b (same ▸ ok)), fun refute => refute a ok yes⟩

/-- A stronger mathematical calculus cannot repair a semantic counterexample
while remaining sound for the same models. No completeness assumption. -/
theorem any_sound_calculus {M : Type u} (allowed : M → Prop)
    (derives : (M → Prop) → Prop)
    (sound : ∀ p, derives p → ∀ m, allowed m → p m)
    (p : M → Prop) {a b : M} (ha : allowed a) (hb : allowed b)
    (yes : p a) (no : ¬p b) :
    ¬ derives p ∧ ¬ derives (fun m => ¬p m) :=
  ⟨fun proof => no (sound p proof b hb),fun proof => sound _ proof a ha yes⟩

end Bare
end Arche
