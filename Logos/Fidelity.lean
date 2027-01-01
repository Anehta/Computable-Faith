import Logos.Veil
import Logos.Discipleship

/-!
The plan before identity disclosure and the decision after disclosure
use the same budget. The only optimization after disclosure is how much I
keep. A public commitment Protect is a separate, explicit constraint.
The exact cost includes neither trust, affection nor unlimited sacrifice.
-/
namespace Logos.Fidelity
open Finite Flow Prudence Perspectives

variable {I : Type} {r : Roster I} {x p : I → Nat} {i : I} {keep : I → Prop}

/-- The holder may waive his or her own claim. The optimized plan will
still fund it, since it cannot cost more than the original allocation. -/
def Admissible (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) (x : I → Nat) :=
  total r.nodes x = total r.nodes p ∧ ∀ j, j ≠ i → keep j → p j ≤ x j

def Best (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) (x : I → Nat) :=
  Admissible r p i keep x ∧ ∀ y, Admissible r p i keep y → y i ≤ x i

theorem honors (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) :
    Admissible r p i keep p := ⟨rfl,fun _ _ _ => Nat.le_refl _⟩

open scoped Classical

noncomputable def minimumDue (p : I → Nat) (i : I) (keep : I → Prop) (j : I) : Nat :=
  if j ≠ i ∧ keep j then p j else 0

noncomputable def rest (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) :=
  total r.nodes p - total r.nodes (minimumDue p i keep)

noncomputable def policy (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) (j : I) :=
  minimumDue p i keep j + hit i j * rest r p i keep

theorem own (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) :
    policy r p i keep i = rest r p i keep := by simp [policy,minimumDue,hit]

theorem others (r : Roster I) (p : I → Nat) (keep : I → Prop) {j : I} (ne : j ≠ i) :
    policy r p i keep j = if keep j then p j else 0 := by
  simp [policy,minimumDue,hit,ne,ne.symm]

theorem fits (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) :
    Admissible r p i keep (policy r p i keep) := by
  constructor
  · have bound : total r.nodes (minimumDue p i keep) ≤ total r.nodes p := by
      apply total_mono
      intro j _
      unfold minimumDue; split <;> omega
    unfold policy rest
    rw [total_add,total_mul,unique_hit (r.complete i) r.distinct,Nat.one_mul]
    omega
  · intro j ne paid
    rw [others _ _ _ ne,if_pos paid]; exact Nat.le_refl _

theorem bounded (a : Admissible r p i keep x) (j : I) (ne : j ≠ i) :
    policy r p i keep j ≤ x j := by
  rw [others _ _ _ ne]
  split
  · exact a.2 j ne (by assumption)
  · exact Nat.zero_le _

theorem maximizes (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) :
    Best r p i keep (policy r p i keep) := by
  refine ⟨fits r p i keep,?_⟩
  intro y hy
  apply Nat.le_of_not_gt
  intro gt
  have each : ∀ j ∈ r.nodes, policy r p i keep j ≤ y j := by
    intro j _
    by_cases e : j = i
    · subst j; exact Nat.le_of_lt gt
    · exact bounded hy j e
  have less := total_strict each (r.complete i) gt
  rw [(fits r p i keep).1,hy.1] at less
  exact Nat.lt_irrefl _ less

theorem unique {y : I → Nat} (h : Best r p i keep y) : y = policy r p i keep := by
  have each : ∀ j ∈ r.nodes, policy r p i keep j ≤ y j := by
    intro j _
    by_cases e : j = i
    · subst j; exact h.2 _ (fits r p i keep)
    · exact bounded h.1 j e
  funext j
  apply Nat.le_antisymm _ (each j (r.complete j))
  apply Nat.le_of_not_gt
  intro lt
  have less := total_strict each (r.complete j) lt
  rw [h.1.1,(fits r p i keep).1] at less
  exact Nat.lt_irrefl _ less

theorem optimum (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) :
    ExactlyOne (Best r p i keep) := ⟨_,maximizes r p i keep,fun _ => unique⟩

/-- The personal material cost, compared with keeping everything, is the
sum of the protected claims of others. -/
theorem cost (h : Best r p i keep x) :
    x i + total r.nodes (minimumDue p i keep) = total r.nodes p := by
  have b := (fits r p i keep).1
  unfold policy at b
  rw [total_add,total_mul,unique_hit (r.complete i) r.distinct,Nat.one_mul] at b
  rw [unique h,own,Nat.add_comm,b]

/-- The entire surplus relative to the initial plan comes from unprotected
other people. No equal-weights or anonymity requirement is imposed. -/
theorem surplus (h : Best r p i keep x) :
    x i = p i + total r.nodes (minimumDue p i (fun j => ¬ keep j)) := by
  have line : ∀ j ∈ r.nodes, p j =
      hit i j * p i + (minimumDue p i keep j + minimumDue p i (fun z => ¬ keep z) j) := by
    intro j _
    by_cases e : i = j
    · subst j; simp [hit,minimumDue]
    · by_cases k : keep j <;> simp [hit,minimumDue,e,Ne.symm e,k]
  have eq := total_congr _ line
  rw [total_add,total_add,total_mul,unique_hit (r.complete i) r.distinct,Nat.one_mul] at eq
  have := cost h
  omega

theorem stands_iff (h : Best r p i keep x) :
    x = p ↔ ∀ j, j ≠ i → 0 < p j → keep j := by
  constructor
  · intro eq j ne pos
    apply Classical.byContradiction
    intro unpaid
    have loss := others r p keep ne
    rw [← unique h,eq,if_neg unpaid] at loss
    omega
  · intro all
    funext j
    by_cases e : j = i
    · subst j
      have zero : minimumDue p i (fun z => ¬ keep z) = fun _ => 0 := by
        funext z
        unfold minimumDue
        split
        · rename_i bad
          exact Nat.eq_zero_of_not_pos fun a => bad.2 (all _ bad.1 a)
        · rfl
      rw [surplus h,zero,total_const,Nat.mul_zero,Nat.add_zero]
    · rw [unique h,others _ _ _ e]
      split
      · rfl
      · rename_i no; exact (Nat.eq_zero_of_not_pos fun a => no (all _ e a)).symm

open Discipleship Veil

theorem best_original (r : Roster I) (p : I → Nat) (i : I) (keep : I → Prop) :
    Best r p i keep p ↔ ∀ j, j ≠ i → 0 < p j → keep j := by
  constructor
  · intro h; exact (stands_iff h).mp rfl
  · intro holds
    have h := maximizes r p i keep
    have e := (stands_iff h).mpr holds
    rw [e] at h
    exact h

def protects (start : Prop) (step : I → I → Prop) (i : I) :=
  Required (Start start i) step

/-- This use of "Required" as a protected entitlement is a modelling step.
It is stronger than approving a general injunction to love one another. -/
def Durable {S : Type} (r : Roster I) (info : S → I → Nat)
    (b : Nat) (start : Prop) (step : I → I → Prop) (p : I → Nat) :=
  Stands r info b p ∧ ∀ i, Best r p i (protects start step i) p

theorem survival {S : Type} {info : S → I → Nat} {start : Prop}
    {step : I → I → Prop} {d : Nat} {a z : I}
    (seen : Covered info) (positive : 0 < d) (two : a ≠ z) :
    Durable r info (r.nodes.length * d) start step p ↔
    Uninformative info ∧ (∀ i, p i = d) ∧ start ∧ (∀ i j, Walk step i j) := by
  unfold Durable
  rw [signal seen positive]
  constructor
  · rintro ⟨⟨sym,e⟩,after⟩
    have reach (i j) (ne : j ≠ i) : start ∧ Walk step i j :=
      (from_one start step i j).mp ((best_original _ _ _ _).mp (after i) j ne
        (by rw [e];exact positive))
    refine ⟨sym,e,(reach a z two.symm).1,?_⟩
    intro i j
    by_cases same : j = i
    · subst j; exact .stay
    · exact (reach i j same).2
  · rintro ⟨sym,e,g,steps⟩
    refine ⟨⟨sym,e⟩,?_⟩
    intro i
    exact (best_original _ _ _ _).mpr fun j _ _ =>
      (from_one start step i j).mpr ⟨g,steps i j⟩

theorem durable_iff {S : Type} {info : S → I → Nat} {start : Prop}
    {step : I → I → Prop} {d : Nat} {a z : I}
    (r : Roster I) (seen : Covered info) (positive : 0 < d) (two : a ≠ z) :
    (∃ p, Durable r info (r.nodes.length * d) start step p) ↔
    Uninformative info ∧ start ∧ ∀ i j, Walk step i j := by
  constructor
  · rintro ⟨p,h⟩
    obtain ⟨u,_,s,w⟩ := (survival seen positive two).mp h
    exact ⟨u,s,w⟩
  · rintro ⟨u,s,w⟩
    exact ⟨fun _ => d,(survival seen positive two).mpr ⟨u,fun _ => rfl,s,w⟩⟩

/-- Coupling the numerical model to the command and to movement of
perspective. Balance is an assumption only of this last equivalence. -/
theorem in_context {S : Type} {info : S → I → Nat} {d k : Nat} {a z : I}
    [DecidableEq I] {w : Matrix I} {v : Logic.Meaning} {s : Joint.Switches}
    (ok : Joint.Compatible s v) (acc : Received v) (seen : Covered info)
    (positive : 0 < d) (two : a ≠ z) (row : Row r w k)
    (bal : Balanced r w k) (pos : 0 < k) :
    (∃ q, Durable r info (r.nodes.length * d) (Acknowledged v) (fun i j => 0 < w i j) q) ↔
    Uninformative info ∧ Equivalence.Equilibrates r w k := by
  rw [durable_iff r seen positive two,Equivalence.exact_conditions row pos,
    and_iff_right (recognized s v ok acc),and_iff_right bal]
  rfl

end Logos.Fidelity
