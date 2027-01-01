import Logos.Origin

/-!
A constant-domain, world-indexed test of a simplified ontological argument.
The local upward-closure rule is extensional at each world. See Benzmüller,
A Simplified Variant of Gödel's Ontological Argument, section 2. We also
classify all admissible positive families, including non-singleton cores.
-/
namespace Logos.Modal

universe u v
variable {X : Type u} {W : Type v}

abbrev Positives (X : Type u) := (X → Prop) → Prop
def Perfect (p : Positives X) (x : X) := ∀ P, p P → P x

structure Package (p : Positives X) : Prop where
  proper : ¬ p (fun _ => False)
  upward : ∀ {P Q : X → Prop}, p P → (∀ x, P x → Q x) → p Q
  jointly : p (Perfect p)

def Principal (s : X → Prop) : Positives X := fun P => ∀ x, s x → P x

variable {p : Positives X}

theorem realized (h : Package p) {P : X → Prop} (pos : p P) : ∃ x, P x := by
  apply Classical.byContradiction
  intro absent
  exact h.proper (h.upward pos (fun x px => absent ⟨x, px⟩))

theorem local_existence (h : Package p) : ∃ x, Perfect p x := realized h h.jointly

theorem representation (h : Package p) (P : X → Prop) :
    p P ↔ Principal (Perfect p) P :=
  ⟨fun hp _ hx => hx P hp, fun hp => h.upward h.jointly hp⟩

theorem principal_core (s : X → Prop) (x : X) :
    Perfect (Principal s) x ↔ s x :=
  ⟨fun h => h s (fun _ hx => hx), fun hx _ hp => hp x hx⟩

theorem principal_package {s : X → Prop} (nonempty : ∃ x, s x) :
    Package (Principal s) := by
  obtain ⟨x, hx⟩ := nonempty
  refine ⟨fun h => h x hx, ?_, ?_⟩
  · intro P Q hp impl y hy
    exact impl y (hp y hy)
  · intro y hy
    exact (principal_core s y).mpr hy

theorem exact_strength (p : Positives X) :
    Package p ↔ ∃ s : X → Prop, (∃ x, s x) ∧ p = Principal s := by
  constructor
  · intro h
    exact ⟨Perfect p, local_existence h, funext (fun P => propext (representation h P))⟩
  · rintro ⟨s, hs, rfl⟩
    exact principal_package hs

/-- Without joint positivity even the two-element domain can defeat existence. -/
def realizedOnly : Positives Bool := fun P => ∃ x, P x

theorem no_joint_witness :
    (¬ realizedOnly (fun _ => False)) ∧
    (∀ P Q : Bool → Prop, realizedOnly P → (∀ x, P x → Q x) → realizedOnly Q) ∧
    ¬ (∃ x, Perfect realizedOnly x) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨_, h⟩; exact h
  · rintro P Q ⟨x,h⟩ k
    exact ⟨x,k x h⟩
  · rintro ⟨x,h⟩
    have bad : x = !x := h (fun b => b = !x) ⟨!x, rfl⟩
    cases x <;> contradiction

theorem multiple_perfect :
    ∃ p : Positives Bool, Package p ∧ Perfect p false ∧ Perfect p true :=
  ⟨Principal (fun _ => True), principal_package ⟨true, True.intro⟩,
    (principal_core _ _).mpr True.intro, (principal_core _ _).mpr True.intro⟩

/-- This additional dichotomy is substantive. It can distinguish individuals
by arbitrary predicates and hence forces uniqueness. -/
theorem unique_if_decided (h : Package p)
    (decideAll : ∀ P, p P ∨ p (fun x => ¬ P x)) : ExactlyOne (Perfect p) := by
  obtain ⟨a, ha⟩ := local_existence h
  refine ⟨a, ha, fun b hb => ?_⟩
  rcases decideAll (fun z => z = a) with e | e
  · exact hb _ e
  · exact False.elim (ha _ e rfl)

def Box (R : W → W → Prop) (φ : W → Prop) (w : W) :=
  ∀ v, R w v → φ v

def Diamond (R : W → W → Prop) (φ : W → Prop) (w : W) :=
  ∃ v, R w v ∧ φ v

theorem necessary_existence (R : W → W → Prop) (P : W → Positives X)
    (laws : ∀ v, Package (P v)) (w : W) :
    Box R (fun v => ∃ x, Perfect (P v) x) w :=
  fun v _ => local_existence (laws v)

def every : Bool → Bool → Prop := fun _ _ => True
def variableCore (w : Bool) := Principal (fun x : Bool => x = w)

theorem no_modal_collapse :
    (∀ w, Package (variableCore w)) ∧
    Box every (fun v => ∃ x, Perfect (variableCore v) x) false ∧
    (∃ φ, φ false ∧ ¬ Box every φ false) ∧
    ¬ (∃ x, Box every (fun w => Perfect (variableCore w) x) false) := by
  have ok : ∀ w, Package (variableCore w) := fun w => principal_package ⟨w, rfl⟩
  refine ⟨ok, necessary_existence every _ ok false, ⟨(fun v => v = false), rfl, ?_⟩, ?_⟩
  · intro h
    exact Bool.noConfusion (h true True.intro)
  · rintro ⟨x, h⟩
    have e : x = false := (principal_core (fun z => z = false) x).mp (h false True.intro)
    have f : x = true := (principal_core (fun z => z = true) x).mp (h true True.intro)
    exact Bool.noConfusion (e.symm.trans f)

theorem rigid_if_preserved (R : W → W → Prop) (P : W → Positives X)
    (w : W) (law : Package (P w))
    (back : ∀ v, R w v → ∀ A, P v A → P w A) :
    ∃ x, Box R (fun v => Perfect (P v) x) w := by
  obtain ⟨a, h⟩ := local_existence law
  exact ⟨a, fun v edge A pa => h A (back v edge A pa)⟩

theorem empty_frame (φ : Unit → Prop) :
    Box (fun _ _ => False) φ () ∧ ¬ Diamond (fun _ _ => False) φ () :=
  ⟨fun _ f => False.elim f, fun ⟨_, f, _⟩ => f⟩

/-- The extra link needed to identify a perfect bearer with an order-theoretic
root is precisely positivity of every past cone, for this package. -/
theorem root_bridge (h : Package p) (o : Origin.Order X) :
    (∀ x, p (fun z => o.before z x)) ↔ ∀ z, Perfect p z → Origin.Root o z := by
  constructor
  · intro all z hz x
    exact hz _ (all x)
  · intro roots x
    exact (representation h _).mpr (fun z hz => roots z hz x)

theorem unique_source_if_linked (h : Package p) (o : Origin.Order X)
    (link : ∀ x, p (fun z => o.before z x)) :
    ExactlyOne (fun z => Perfect p z ∧ Origin.Root o z) := by
  obtain ⟨a, ha⟩ := local_existence h
  have root := (root_bridge h o).mp link a ha
  exact ⟨a, ⟨ha,root⟩, fun b hb => o.anti (hb.2 a) (root b)⟩

end Logos.Modal
