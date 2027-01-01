import Logos.Finite

/-!
Finite schedules with strict and weak precedence, including equality as
two weak arrows. Existence is characterized by the absence of any return
path from the end of a strict arrow to its start. Assign each event the
number of distinct events which can reach it, including itself.
-/
namespace Logos.Chronology
open Finite

universe u
variable {X : Type u}

structure Order (X : Type u) where
  strict : X → X → Prop
  weak : X → X → Prop

variable (c : Order X)
def step (i j : X) := c.strict i j ∨ c.weak i j
def Schedule (t : X → Nat) :=
  (∀ i j, c.strict i j → t i < t j) ∧ ∀ i j, c.weak i j → t i ≤ t j

def NoLoop := ∀ i j, c.strict i j → ¬ Walk (step c) j i

theorem obstruction {t : X → Nat} (ok : Schedule c t) : NoLoop c := by
  intro i j early path
  have le : t j ≤ t i := Walk.transport (P := fun z => t j ≤ t z) path (Nat.le_refl _)
    (fun a b h edge => Nat.le_trans h (edge.elim (fun e => Nat.le_of_lt (ok.1 a b e)) (ok.2 a b)))
  exact Nat.not_lt_of_le le (ok.1 _ _ early)

noncomputable def seen (y x : X) : Nat := by
  classical
  exact if Walk (step c) x y then 1 else 0

noncomputable def rank (r : Roster X) (y : X) := total r.nodes (seen c y)

theorem included {i j : X} (path : Walk (step c) i j) (x : X) :
    seen c i x ≤ seen c j x := by
  by_cases p : Walk (step c) x i
  · simp [seen,p, Walk.chain p path]
  · simp [seen,p]

theorem increasing (r : Roster X) (good : NoLoop c) : Schedule c (rank c r) := by
  constructor
  · intro i j early
    have path : Walk (step c) i j := .step .stay (Or.inl early)
    apply total_strict (fun x _ => included c path x) (r.complete j)
    simp [seen,good i j early,Walk.stay]
  · intro i j weak
    exact total_mono r.nodes (fun x _ => included c (.step .stay (Or.inr weak)) x)

theorem exact (r : Roster X) : (∃ t, Schedule c t) ↔ NoLoop c :=
  ⟨fun ⟨_,h⟩ => obstruction c h, fun h => ⟨_,increasing c r h⟩⟩

/-- An infinite regress has no finite directed cycle. It can still have
no schedule in natural numbers. -/
def regress : Order Nat := ⟨fun i j => i > j, fun _ _ => False⟩

theorem finiteness_matters : NoLoop regress ∧ ¬ ∃ t, Schedule regress t := by
  constructor
  · intro i j edge path
    have le := Walk.transport (P := fun z => z ≤ j) path (Nat.le_refl _)
      (fun a b h e => Nat.le_trans (e.elim (fun k => Nat.le_of_lt k) False.elim) h)
    exact Nat.not_lt_of_le le edge
  · rintro ⟨t,h,_⟩
    have all (k : Nat) : t k + k ≤ t 0 := by
      induction k with
      | zero => simp
      | succ k ih => have lt := h (k+1) k (Nat.lt_succ_self k); omega
    have := all (t 0 + 1)
    omega

end Logos.Chronology
