import Std

/-!
The world is a type. It may be empty unless a non-emptiness witness is supplied.
All self-maps are mathematical operations. No assumption says that the real
world implements any of them. Composition is read right to left.
-/
namespace Eidos

universe u v

def One {X : Sort u} (P : X → Prop) :=
  ∃ x, P x ∧ ∀ y, P y → y = x

def Inj {X : Sort u} {Y : Sort v} (f : X → Y) :=
  ∀ ⦃x y⦄, f x = f y → x = y

def Onto {X : Sort u} {Y : Sort v} (f : X → Y) :=
  ∀ y, ∃ x, f x = y

structure Iso (X : Type u) (Y : Type v) where
  go : X → Y
  back : Y → X
  left : ∀ x, back (go x) = x
  right : ∀ y, go (back y) = y

namespace Iso

variable {X : Type u} {Y : Type v}

theorem injective (e : Iso X Y) : Inj e.go := by
  intro x y h
  exact (e.left x).symm.trans ((congrArg _ h).trans (e.left y))

theorem onto (e : Iso X Y) : Onto e.go := fun y => ⟨_, e.right y⟩

def rev (e : Iso X Y) : Iso Y X := ⟨e.back,e.go,e.right,e.left⟩

theorem same (e d : Iso X Y) (eq : ∀ x, e.go x = d.go x) : e = d := by
  have f := funext eq
  have g : e.back = d.back := by
    funext y
    apply e.injective
    exact (e.right y).trans (by rw [f, d.right])
  cases e
  cases d
  congr

end Iso

namespace Change
variable {X : Type u}
abbrev Endo (X : Type u) := X → X
def reset (x : X) : Endo X := fun _ => x
def Erases (c : Endo X) := ∀ f : Endo X, c ∘ f = c
def Central (z : Endo X) := ∀ f : Endo X, z ∘ f = f ∘ z
def UnitLaw (z : Endo X) := ∀ f : Endo X, z ∘ f = f ∧ f ∘ z = f
def Ideal (S : Endo X → Prop) :=
  (∃ f, S f) ∧ ∀ f, S f → ∀ g : Endo X, S (g ∘ f) ∧ S (f ∘ g)

theorem identity_only : One (UnitLaw (X := X)) := by
  refine ⟨id, fun _ => ⟨rfl,rfl⟩, fun z h => ?_⟩
  exact (h id).1

theorem center (z : Endo X) : Central z ↔ z = id := by
  constructor
  · intro h
    funext x
    exact congrFun (h (reset x)) x
  · rintro rfl _
    rfl

theorem erases (x : X) : Erases (reset x) := fun _ => rfl

theorem represented (x : X) (c : Endo X) (h : Erases c) : c = reset (c x) :=
  (h (reset x)).symm

theorem reset_inj : Inj (reset (X := X)) := fun ⦃x _⦄ h => congrFun h x

theorem points (ne : Nonempty X) (c : Endo X) : Erases c ↔ One (fun x => c = reset x) := by
  obtain ⟨x⟩ := ne
  constructor
  · intro h
    exact ⟨c x,represented x c h,fun _ eq => reset_inj (eq.symm.trans (represented x c h))⟩
  · rintro ⟨y,rfl,_⟩
    exact erases y

theorem composition (f : Endo X) (x : X) : f ∘ reset x = reset (f x) := rfl

theorem determined {f g : Endo X} :
    f = g ↔ ∀ c, Erases c → f ∘ c = g ∘ c := by
  constructor
  · rintro rfl _ _
    rfl
  · intro h
    funext x
    exact congrFun (h (reset x) (erases _)) x

theorem closed (ne : Nonempty X) : Ideal (Erases (X := X)) := by
  obtain ⟨x⟩ := ne
  refine ⟨⟨_,erases x⟩,fun f h g => ?_⟩
  rw [represented x f h]
  exact ⟨erases (g (f x)),erases (f x)⟩

theorem least {S : Endo X → Prop} (i : Ideal S) :
    ∀ c, Erases c → S c := by
  obtain ⟨f,hf⟩ := i.1
  intro c hc
  have h := (i.2 _ hf c).1
  rwa [hc f] at h

theorem exceptional : Erases (id : Endo Empty) ∧ ¬ ∃ x : Empty, id = reset x := by
  refine ⟨?_,?_⟩
  · intro f; funext x; cases x
  · rintro ⟨x,_⟩; cases x

theorem collision : (∃ i : Iso (Endo Empty) (Endo Unit),
    ∀ f g, i.go (f ∘ g) = i.go f ∘ i.go g) ∧ ¬ Nonempty (Iso Empty Unit) := by
  constructor
  · let e : Iso (Endo Empty) (Endo Unit) :=
      ⟨fun _ => id,fun _ => id,fun _ => (by funext x; cases x),
       fun _ => (by funext x; exact Subsingleton.elim _ _)⟩
    exact ⟨e,fun _ _ => rfl⟩
  · rintro ⟨i⟩; exact nomatch i.back ()

end Change
end Eidos
