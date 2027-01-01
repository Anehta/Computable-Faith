import Logos.Subject

/-!
There are two quite different ways to take "equal under identification".
Subject.single_identification is pointwise. Here, after identifying names,
a whole event must keep the SUM assigned to all of its preimages.

With just names and a point, natural finite additive mass is concentrated at
the point. We only use surjections. No empty type, limit, or implicit
finiteness assumption on the population is needed.
-/
namespace Logos.Merging

def Onto {X Y : Type} (f : X → Y) := ∀ y, ∃ x, f x = y

structure Budget where
  amount : Nat
  pay : {X : Type} → X → (X → Prop) → Nat
  full : ∀ {X : Type} (x : X), pay x (fun _ => True) = amount
  add : ∀ {X : Type} (x : X) (a b : X → Prop), (∀ i, a i → b i → False) →
    pay x (fun i => a i ∨ b i) = pay x a + pay x b
  merge : ∀ {X Y : Type} (f : X → Y), Onto f → ∀ x s,
    pay x (fun i => s (f i)) = pay (f x) s

variable (m : Budget) {X : Type}

theorem same (x : X) {a b : X → Prop} (e : ∀ i, a i ↔ b i) :
    m.pay x a = m.pay x b :=
  congrArg (m.pay x) (funext (fun i => propext (e i)))

theorem zero (x : X) : m.pay x (fun _ => False) = 0 := by
  have k := m.add x (fun _ => False) (fun _ => False) (fun _ h => h.elim)
  simp only [or_self] at k
  omega

def outside := m.pay false (fun b => b = true)

theorem common_value (x : X) (a : X → Prop) (no : ¬ a x) (some : ∃ y, a y) :
    m.pay x a = outside m := by
  classical
  let f := fun y => decide (a y)
  have off : f x = false := decide_eq_false no
  have onto : Onto f := by
    intro b
    cases b
    · exact ⟨x,off⟩
    · obtain ⟨y,yes⟩ := some
      exact ⟨y,decide_eq_true yes⟩
  have step := m.merge f onto x (fun b => b = true)
  rw [off] at step
  exact (same m x (a := a) (b := fun i => f i = true) (fun i => by simp [f])).trans step

/-- The observer is none and the two others are some false and some true.
Collapsing to two names preserves the amount assigned to each nonempty
event excluding the observer. Additivity then kills that amount. -/
theorem duplication : outside m = 0 := by
  let a := fun i : Option Bool => i = some false
  let b := fun i : Option Bool => i = some true
  have u := m.add none a b (by rintro _ rfl t; cases t)
  rw [common_value m none a (by decide) ⟨some false,rfl⟩,
      common_value m none b (by decide) ⟨some true,rfl⟩,
      common_value m none (fun i => a i ∨ b i) (by decide) ⟨some true,Or.inr rfl⟩] at u
  omega

theorem others_receive_zero (x : X) (a : X → Prop) (no : ¬ a x) :
    m.pay x a = 0 := by
  by_cases ok : ∃ y, a y
  · exact (common_value m x a no ok).trans (duplication m)
  · exact (same m x (b := fun _ => False)
      (fun i => ⟨fun e => ok ⟨i,e⟩,False.elim⟩)).trans (zero m x)

theorem all_retained (x : X) (a : X → Prop) (yes : a x) :
    m.pay x a = m.amount := by
  have e := m.add x a (fun i => ¬ a i) (fun _ t n => n t)
  rw [others_receive_zero m x (fun i => ¬ a i) (fun bad => bad yes), Nat.add_zero] at e
  exact e.symm.trans ((same m x (b := fun _ => True)
    (fun _ => ⟨fun _ => trivial,fun _ => Classical.em _⟩)).trans (m.full x))

theorem classification (x : X) (a : X → Prop) [Decidable (a x)] :
    m.pay x a = if a x then m.amount else 0 := by
  split
  · exact all_retained m x a ‹_›
  · exact others_receive_zero m x a ‹_›

theorem not_equal (pos : 0 < m.amount) {x y : X} (diff : x ≠ y) :
    m.pay x (fun i => i = x) ≠ m.pay x (fun i => i = y) := by
  rw [all_retained m x (fun i => i = x) rfl,others_receive_zero m x (fun i => i = y) diff]
  exact Nat.ne_of_gt pos

noncomputable def self (n : Nat) : Budget := by
  classical
  exact {
    amount := n
    pay := fun x s => if s x then n else 0
    full := fun _ => if_pos trivial
    add := by
      intro X x a b h
      by_cases yes : a x
      · simp [yes, show ¬ b x from h x yes]
      · simp [yes]
    merge := fun _ _ _ _ => rfl }

theorem witness (n : Nat) : (self n).amount = n := rfl

end Logos.Merging
