import Logos.Structure

/-! Finite sums with natural weights. Dividing by a common denominator is
unnecessary, so every normalization check uses exact integer arithmetic. -/
namespace Logos.Finite

universe u
variable {X : Type u}

structure Roster (X : Type u) where
  nodes : List X
  complete : ∀ x, x ∈ nodes
  distinct : nodes.Nodup

def total (xs : List X) (f : X → Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: t => f x + total t f

theorem total_const (xs : List X) (k : Nat) : total xs (fun _ => k) = xs.length * k := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simpa only [total, ih, List.length_cons, Nat.succ_mul] using Nat.add_comm k (xs.length * k)

theorem total_congr (xs : List X) {f g : X → Nat} (h : ∀ x ∈ xs, f x = g x) :
    total xs f = total xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [total, total, h x (by simp), ih (fun i hi => h i (by simp [hi]))]

theorem total_add (xs : List X) (f g : X → Nat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [total, ih]; omega

theorem total_mul (xs : List X) (f : X → Nat) (k : Nat) :
    total xs (fun x => f x * k) = total xs f * k := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp only [total, ih, Nat.add_mul]

theorem mul_total (xs : List X) (k : Nat) (f : X → Nat) :
    total xs (fun x => k * f x) = k * total xs f := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp only [total, ih, Nat.mul_add]

theorem commute {Y : Type} (xs : List X) (ys : List Y) (f : X → Y → Nat) :
    total xs (fun x => total ys (f x)) = total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [total, total_const]
  | cons x xs ih => simp only [total, ih, total_add]

theorem total_mono (xs : List X) {f g : X → Nat}
    (h : ∀ x ∈ xs, f x ≤ g x) : total xs f ≤ total xs g := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    exact Nat.add_le_add (h x (by simp)) (ih fun i hi => h i (by simp [hi]))

theorem le_total {xs : List X} {x : X} (mem : x ∈ xs) (f : X → Nat) :
    f x ≤ total xs f := by
  induction xs with
  | nil => simp at mem
  | cons a xs ih =>
    rw [total]
    rcases List.mem_cons.mp mem with e | h
    · subst x; omega
    · have := ih h; omega

theorem total_strict {xs : List X} {f g : X → Nat}
    (le : ∀ x ∈ xs, f x ≤ g x) {x : X} (mem : x ∈ xs) (lt : f x < g x) :
    total xs f < total xs g := by
  induction xs with
  | nil => simp at mem
  | cons a xs ih =>
    have head := le a (by simp)
    have tail : ∀ i ∈ xs, f i ≤ g i := fun i hi => le i (by simp [hi])
    rw [total, total]
    rcases List.mem_cons.mp mem with e | h
    · subst x
      have := total_mono xs tail
      omega
    · have := ih tail h
      omega

theorem at_max (xs : List X) (start : X) (f : X → Nat) :
    ∃ p, f start ≤ f p ∧ ∀ x ∈ xs, f x ≤ f p := by
  induction xs with
  | nil => exact ⟨start, Nat.le_refl _, by simp⟩
  | cons a xs ih =>
    obtain ⟨p, h, top⟩ := ih
    by_cases e : f a ≤ f p
    · refine ⟨p, h, fun x hx => ?_⟩
      rcases List.mem_cons.mp hx with rfl | h'
      · exact e
      · exact top x h'
    · refine ⟨a, by omega, fun x hx => ?_⟩
      rcases List.mem_cons.mp hx with rfl | h'
      · exact Nat.le_refl _
      · have := top x h'; omega

theorem maximum (r : Roster X) (start : X) (f : X → Nat) :
    ∃ p, ∀ x, f x ≤ f p := by
  obtain ⟨p, _, top⟩ := at_max r.nodes start f
  exact ⟨p, fun x => top x (r.complete x)⟩

theorem minimum (r : Roster X) (start : X) (f : X → Nat) :
    ∃ p, ∀ x, f p ≤ f x := by
  obtain ⟨t, top⟩ := maximum r start f
  obtain ⟨p, hi⟩ := maximum r start (fun x => f t - f x)
  refine ⟨p, fun x => ?_⟩
  have := hi x
  have := top p
  have := top x
  omega

def pair : Roster Bool where
  nodes := [false, true]
  complete := by intro i; cases i <;> decide
  distinct := by decide

end Logos.Finite
