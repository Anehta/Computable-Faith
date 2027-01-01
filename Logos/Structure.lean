import Std

/-!
Universally quantified, descriptive statements only. Relations are explicit
to keep the direction of each comparison visible. No utility or norm is used.
-/
namespace Logos

universe u v w

def ExactlyOne {X : Type u} (P : X → Prop) : Prop :=
  ∃ x, P x ∧ ∀ y, P y → y = x

inductive Walk {X : Type u} (r : X → X → Prop) (x : X) : X → Prop where
  | stay : Walk r x x
  | step {y z} : Walk r x y → r y z → Walk r x z

namespace Walk
variable {X : Type u} {r : X → X → Prop} {x y z : X}

theorem chain (p : Walk r x y) (q : Walk r y z) : Walk r x z := by
  induction q with
  | stay => exact p
  | step _ h ih => exact .step ih h

theorem transport {P : X → Prop} (p : Walk r x y) (hx : P x)
    (go : ∀ i j, P i → r i j → P j) : P y := by
  induction p with
  | stay => exact hx
  | step _ h ih => exact go _ _ ih h

theorem strictly_fewer_futures (p : Walk r x y) (q : ¬ Walk r y x) :
    (∀ t, Walk r y t → Walk r x t) ∧ (∃ t, Walk r x t ∧ ¬ Walk r y t) :=
  ⟨fun _ h => chain p h, x, .stay, q⟩

theorem indistinguishable_futures :
    (∀ t, Walk r x t ↔ Walk r y t) ↔ Walk r x y ∧ Walk r y x := by
  constructor
  · intro h
    exact ⟨(h y).mpr .stay, (h x).mp .stay⟩
  · rintro ⟨p, q⟩ t
    exact ⟨chain q, chain p⟩

end Walk

namespace Capacity

variable {X : Type u} {A : Type v} {B : Type w}

def Feasible (options goal : X → Prop) := ∃ x, options x ∧ goal x

theorem all_goals (s t : X → Prop) :
    (∀ g, Feasible s g → Feasible t g) ↔ (∀ x, s x → t x) := by
  constructor
  · intro h x hx
    obtain ⟨y, hy, rfl⟩ := h (fun z => z = x) ⟨x, hx, rfl⟩
    exact hy
  · rintro h _ ⟨x, hx, gx⟩
    exact ⟨x, h x hx, gx⟩

def CanForce (game : A → B → X) (goal : X → Prop) :=
  ∃ a, ∀ b, goal (game a b)

/-- Guarantee inclusion is equivalent to refining each entire outcome set.
No probability, utility or ranking of the targets occurs here. -/
theorem all_strategic_goals {A' B' : Type} (f : A → B → X) (g : A' → B' → X) :
    (∀ t, CanForce f t → CanForce g t) ↔
    ∀ a, ∃ a', ∀ b', ∃ b, f a b = g a' b' := by
  constructor
  · intro h a
    exact h (fun x => ∃ b, f a b = x) ⟨a, fun b => ⟨b, rfl⟩⟩
  · rintro h _ ⟨a, ha⟩
    obtain ⟨c, hc⟩ := h a
    refine ⟨c, fun d => ?_⟩
    obtain ⟨b, hb⟩ := hc d
    rw [← hb]
    exact ha b

def Influence (f : Bool → Bool → Bool) : Prop :=
  ∃ a b b', f a b ≠ f a b'

def light (a b : Bool) := Bool.xor a b

theorem participation_vs_guarantee :
    Influence light ∧ ¬ Influence (fun a _ => a) ∧
    (∀ t, CanForce light t → CanForce (fun a (_ : Bool) => a) t) ∧
    (∃ t, CanForce (fun a (_ : Bool) => a) t ∧ ¬ CanForce light t) := by
  refine ⟨⟨false, false, true, by decide⟩, ?_, ?_, (fun x => x = true), ?_, ?_⟩
  · rintro ⟨_, _, _, h⟩
    exact h rfl
  · rintro _ ⟨a, ha⟩
    exact ⟨light a false, fun _ => ha false⟩
  · exact ⟨true, fun _ => rfl⟩
  · rintro ⟨a, ha⟩
    cases a with
    | false => exact Bool.noConfusion (ha false)
    | true => exact Bool.noConfusion (ha true)

end Capacity

namespace Information

variable {X : Type u} {Y : Type v} {Z : Type w}

def Factors (observe : X → Y) (target : X → Z) : Prop :=
  ∃ readout : Y → Z, ∀ x, readout (observe x) = target x

theorem constant_on_fibers {f : X → Y} {g : X → Z} (h : Factors f g)
    {x y : X} (e : f x = f y) : g x = g y := by
  obtain ⟨k, hk⟩ := h
  rw [← hk x, ← hk y, e]

/-- A default value handles observations that never occur. -/
theorem identifiable_iff (f : X → Y) (g : X → Z) (fallback : Z) :
    Factors f g ↔ (∀ x y, f x = f y → g x = g y) := by
  constructor
  · intro h x y
    exact constant_on_fibers h
  · intro h
    classical
    let k : Y → Z := fun y => if e : ∃ x, f x = y then g (Classical.choose e) else fallback
    refine ⟨k, fun x => ?_⟩
    have ex : ∃ z, f z = f x := ⟨x, rfl⟩
    simp only [k, dif_pos ex]
    exact h _ x (Classical.choose_spec ex)

theorem postprocess {f : X → Y} {g : X → Z} (h : Factors f g)
    (decision : Z → Bool) : Factors f (fun x => decision (g x)) := by
  obtain ⟨k, hk⟩ := h
  exact ⟨fun y => decision (k y), fun x => congrArg decision (hk x)⟩

/-- A disagreement between two completions is enough, even if the common
background theory contains an arbitrary amount of mathematics. -/
theorem independent_extension {M : Type u} {D : Type v} (law : M → Prop) (m : M)
    (ok : law m) (d : D) :
    (∃ p : D → Prop, law m ∧ p d) ∧ (∃ p : D → Prop, law m ∧ ¬ p d) :=
  ⟨⟨fun _ => True, ok, True.intro⟩, ⟨fun _ => False, ok, fun h => h⟩⟩

theorem no_decision_from_same_observation {f : X → Y} {g : X → Z} {x y : X}
    (same : f x = f y) (diff : g x ≠ g y) : ¬ Factors f g :=
  fun h => diff (constant_on_fibers h same)

end Information
end Logos
