import Logos.Perspectives

/-!
A quantified reconstruction inspired by the "who ought / who can" question
in Anselm, Cur Deus Homo II.6. The variables are finite demands, not a claim
that guilt is money or that God must adopt this theory of reconciliation.
-/
namespace Logos.Mediator
open Finite

variable {P : Type}

structure Theory (P : Type) where
  human : P → Prop
  divine : P → Prop
  authorized : P → Nat → Prop
  able : P → Nat → Prop
  representative : ∀ p n, authorized p n → human p
  limited : ∀ p, ¬ divine p → ∃ bound, ∀ n, able p n → n ≤ bound

variable (t : Theory P)

def Repairs (p : P) (n : Nat) := t.authorized p n ∧ t.able p n
def Universal (p : P) := ∀ n, Repairs t p n

/-- No finite list of exclusively nondivine agents can cover all demands,
even if the representative is allowed to vary with the demand. -/
theorem finite_limit (xs : List P) (none : ∀ p ∈ xs, ¬ t.divine p) :
    ∃ n, ∀ p ∈ xs, ¬ Repairs t p n := by
  have bounded : ∀ ys : List P, (∀ p ∈ ys, ¬ t.divine p) →
      ∃ B, ∀ p ∈ ys, ∀ n, t.able p n → n ≤ B := by
    intro ys
    induction ys with
    | nil => exact fun _ => ⟨0, by simp⟩
    | cons y ys ih =>
      intro h
      obtain ⟨b, hb⟩ := t.limited y (h y (by simp))
      obtain ⟨c, hc⟩ := ih (fun p hp => h p (by simp [hp]))
      refine ⟨b+c, fun p hp n hn => ?_⟩
      rcases List.mem_cons.mp hp with e|e
      · subst p; have := hb n hn; omega
      · have := hc p e n hn; omega
  obtain ⟨B, h⟩ := bounded xs none
  refine ⟨B+1, fun p hp cover => ?_⟩
  have := h p hp (B+1) cover.2
  omega

theorem two_requirements {p : P} (covers : Universal t p) :
    t.human p ∧ t.divine p := by
  refine ⟨t.representative p 0 (covers 0).1, Classical.byContradiction ?_⟩
  intro no
  obtain ⟨B,h⟩ := t.limited p no
  have := h (B+1) (covers (B+1)).2
  omega

/-- Finite pool + downward closed competence converts ∀n ∃p into ∃p ∀n.
The argument uses no human/divine labels. -/
theorem one_for_all (r : Roster P)
    (monotone : ∀ p m n, m ≤ n → Repairs t p n → Repairs t p m)
    (covered : ∀ n, ∃ p, Repairs t p n) :
    ∃ p, Universal t p := by
  apply Classical.byContradiction
  intro deny
  have failure : ∀ p, ∃ n, ¬ Repairs t p n := by
    intro p
    apply Classical.byContradiction
    intro none
    exact deny ⟨p, fun n => Classical.byContradiction (fun no => none ⟨n,no⟩)⟩
  obtain ⟨N, obstruction⟩ := Dynamics.uniform_bound r (fun p n => ¬ Repairs t p n)
    failure (fun p m n le h pass => h (monotone p m n le pass))
  obtain ⟨p,hp⟩ := covered N
  exact obstruction p hp

theorem both_natures_required (r : Roster P)
    (monotone : ∀ p m n, m ≤ n → Repairs t p n → Repairs t p m)
    (covered : ∀ n, ∃ p, Repairs t p n) :
    ∃ p, t.human p ∧ t.divine p ∧ Universal t p := by
  obtain ⟨p,h⟩ := one_for_all t r monotone covered
  have pair := two_requirements t h
  exact ⟨p,pair.1,pair.2,h⟩

/-- Individual labels come from the witness tradition. The unlabelled
capacity argument has no proper name in its conclusion. -/
theorem identify (r : Roster P) (jesus : P)
    (monotone : ∀ p m n, m ≤ n → Repairs t p n → Repairs t p m)
    (covered : ∀ n, ∃ p, Repairs t p n)
    (only : ∀ p, t.human p → t.divine p → p = jesus) :
    Universal t jesus ∧ ExactlyOne (Universal t) := by
  obtain ⟨p,human,divine,u⟩ := both_natures_required t r monotone covered
  have e := only p human divine
  subst p
  refine ⟨u,jesus,u,fun q hq => ?_⟩
  have b := two_requirements t hq
  exact only q b.1 b.2

def endless : Theory Nat where
  human _ := True
  divine _ := False
  authorized _ _ := True
  able p n := n ≤ p
  representative := fun _ _ _ => True.intro
  limited := fun p _ => ⟨p,fun _ h => h⟩

theorem infinite_pool_counterexample :
    (∀ p m n, m ≤ n → Repairs endless p n → Repairs endless p m) ∧
    (∀ n, ∃ p, Repairs endless p n) ∧ ¬ (∃ p, Universal endless p) := by
  refine ⟨fun _ _ _ h k => ⟨True.intro, Nat.le_trans h k.2⟩,
    fun n => ⟨n,True.intro,Nat.le_refl _⟩, ?_⟩
  rintro ⟨p,h⟩
  exact (two_requirements endless h).2

def divided : Theory Bool where
  human _ := True
  divine _ := True
  authorized p n := p = decide (n = 0)
  able _ _ := True
  representative := fun _ _ _ => True.intro
  limited := fun _ h => False.elim (h True.intro)

theorem no_monotonicity :
    (∀ n, ∃ p, Repairs divided p n) ∧ ¬ (∃ p, Universal divided p) := by
  refine ⟨fun n => ⟨decide (n = 0),rfl,True.intro⟩, ?_⟩
  rintro ⟨p,h⟩
  have a : p = true := (h 0).1
  have b : p = false := (h 1).1
  exact Bool.noConfusion (a.symm.trans b)

end Logos.Mediator
