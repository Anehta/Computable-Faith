import Eidos.Support

namespace Eidos.Scenes
open Bearer Support
universe u v
variable {X : Type u} {W : Type v} {V : W → X → Prop}

def Compatible (V : W → X → Prop) (p : X → Prop) :=
  ∀ x y, p x → Needs V x y → p y
def Built (V : W → X → Prop) (p : X → Prop) :=
  ∃ S : (W → Prop) → Prop, ∀ y, p y ↔ ∃ part, S part ∧ ∀ w, part w → V w y

theorem generated (p : X → Prop) : Compatible V p ↔ Built V p := by
  constructor
  · intro c
    refine ⟨fun part => ∃ x, p x ∧ Profile V x = part,fun y => ?_⟩
    constructor
    · exact fun hy => ⟨_,⟨y,hy,rfl⟩,fun _ h => h⟩
    · rintro ⟨_,⟨x,hx,rfl⟩,d⟩
      exact c x y hx d
  · rintro ⟨S,h⟩ x y a d
    obtain ⟨part,t,b⟩ := (h x).mp a
    exact (h y).mpr ⟨part,t,fun w i => d w (b w i)⟩

theorem robust (fill : Filled V) (x) :
    Always V x ↔ ∀ p, (∃ y, p y) → Compatible V p → p x := by
  constructor
  · rintro a p ⟨y,r⟩ c
    exact c y x r ((ground fill x).mpr a y)
  · intro h w
    exact h (V w) (fill w) (fun _ _ r d => d w r)

def stair (w x : Nat) := w ≤ x
theorem unbounded :
    Filled stair ∧ Shared stair ∧ (¬ ∃ x, Always stair x) ∧ Climb stair id := by
  refine ⟨fun w => ⟨w,Nat.le_refl _⟩,?_,?_,?_⟩
  · intro x y
    exact ⟨x+y,fun w a => by unfold stair at *; omega,fun w a => by unfold stair at *; omega⟩
  · rintro ⟨x,h⟩
    have a := h (x+1)
    unfold stair at a
    omega
  · intro n
    refine ⟨fun w h => Nat.le_trans h (Nat.le_succ _),fun r => ?_⟩
    have z := r (n+1) (Nat.le_refl _)
    simp [stair] at z
    omega

theorem separated : Filled (fun a b : Bool => a = b) ∧
    (¬ Shared (fun a b : Bool => a = b)) ∧
    (¬ ∃ f, Climb (fun a b : Bool => a = b) f) := by
  refine ⟨fun w => ⟨w,rfl⟩,?_,?_⟩
  · intro h
    obtain ⟨z,a,b⟩ := h false true
    exact Bool.false_ne_true ((a _ rfl).trans (b _ rfl).symm)
  · rintro ⟨f,h⟩
    have d := h 0
    have eq : f 0 = f 1 := d.1 _ rfl
    exact d.2 (fun _ a => a.trans eq.symm)

def copies (X : Type u) (w : Bool) (a : Option X) := a.isSome = true ∨ w = true

theorem common (e : Nonempty X) : Filled (copies X) ∧ Shared (copies X) ∧
    (¬ ∃ a, Climb (copies X) a) ∧ (¬ Always (copies X) none) := by
  obtain ⟨x⟩ := e
  have all (y) : Always (copies X) (some y) := fun _ => .inl rfl
  refine ⟨fun w => ⟨_,all x w⟩,fun a b => ⟨some x,fun _ _ => all x _,fun _ _ => all x _⟩,?_,?_⟩
  · rintro ⟨a,h⟩
    have each (n) : a n = none := by
      cases eq : a n with
      | none => rfl
      | some y =>
        have d := (h n).2
        rw [eq] at d
        exact False.elim (d (fun _ _ => all y _))
    have c := (h 0).2
    rw [each,each] at c
    exact c (fun _ t => t)
  · intro a
    have w := a false
    simp [copies] at w

theorem exact_copies (X : Type u) : Nonempty (Iso X (Core (copies X))) := by
  have a (x : X) : Always (copies X) (some x) := fun _ => .inl rfl
  let to := fun x : X => (⟨some x,a x⟩ : Core (copies X))
  have o : Onto to := by
    rintro ⟨x,h⟩
    cases x with
    | none =>
      have t := h false
      simp [copies] at t
    | some x => exact ⟨x,rfl⟩
  let back := fun y => Classical.choose (o y)
  have r (y) : to (back y) = y := Classical.choose_spec (o y)
  exact ⟨⟨to,back,fun x => Option.some.inj (congrArg Subtype.val (r (to x))),r⟩⟩

end Eidos.Scenes
