import Basis.LateCheck
namespace Basis.LateCheck
open Canon.Free Previous Logos
open UseTogether (full)
set_option maxHeartbeats 12900000
set_option maxRecDepth 8500

open Variant
open JointWitness (base)

def spanKeys := [Key.installation,Key.succession,Key.jurisdiction]
def short := spanKeys ++ [.report,.permanent]
def long := spanKeys ++ [.afterThird]
def early (k : Key) := if k = .afterThird then 3 else 6
def skip (k : Key) := if k = .afterThird then 4 else if k = .installation then 6 else
  if k = .jurisdiction then 0 else 7

def lives (k : Key) (t : Nat) := 1 ≤ t ∧ t ≠ 3 ∧ t ≠ 4 ∧
  (k ≠ .report ∨ t ≠ 6) ∧ ((k ≠ .permanent ∧ k ≠ .report) ∨ t ≠ 7)

abbrev hole (k : Key) : Setting := {base with a := {base.a with
  ascent := early k
  ascends := fun p _ => p = J
  seat := fun p _ => p = J
  throne := fun t => if (t : Nat) = skip k then none else some J
  livesAs := fun p n t => n = true ∨ (p = J ∧ lives k t)
  judges := fun p _ => p = J ∧ k ≠ .jurisdiction }}

theorem last (k) : ends (hole k) :=
  ⟨skip k+1,fun _ h => if_neg (Nat.ne_of_gt h)⟩

theorem lost (k) (e : k ∈ short ∨ k ∈ long) : ¬fragment (hole k) := by
  intro f
  by_cases c : k = .jurisdiction
  · exact ((f .t20 (by decide)).1 i0).2 c
  have eq : early k ≤ skip k := by
    simp only [short,long,spanKeys,List.mem_append,List.mem_cons,List.not_mem_nil,or_false] at e
    rcases e with ((rfl|rfl|rfl)|rfl|rfl)|((rfl|rfl|rfl)|rfl) <;> first | contradiction | decide
  have d : (none : Option Position) = some J :=
    (if_pos (Eq.refl (skip k))).symm.trans (f .t21 (by decide) _ eq)
  contradiction

theorem install (k) (n : Key.installation ≠ k) : DirectText.check (hole k) .installation := by
  intro _
  change (if early k = skip k then none else some J) = some J
  apply if_neg
  by_cases a : k = .afterThird
  · subst k; decide
  by_cases b : k = .jurisdiction <;> simp [early,skip,a,b,Ne.symm n]

theorem succession (k) (n : Key.succession ≠ k) (e : k ∈ short ∨ k ∈ long) :
    DirectText.check (hole k) .succession := by
  intro p t g a l
  change early k ≤ t at g
  change (if t = skip k then none else some J) = some p at a
  split at a
  · contradiction
  change (if t+1 = skip k then none else some J) = some p
  rw [if_neg]
  · exact a
  rcases l with z|⟨_,b⟩
  · contradiction
  unfold lives at b
  simp only [short,long,spanKeys,List.mem_append,List.mem_cons,List.not_mem_nil,or_false] at e
  rcases e with ((rfl|rfl|rfl)|rfl|rfl)|((rfl|rfl|rfl)|rfl) <;>
    first | contradiction | (simp [early,skip] at g b ⊢ <;> omega)

theorem report (k) (n : Key.report ≠ k) (m : k ∈ short) : DirectText.check (hole k) .report := by
  intro _
  refine .inr ⟨rfl,?_⟩
  change lives k (early k)
  have u : k ≠ .afterThird := by rintro rfl; exact absurd m (by decide)
  simp [early,lives,Ne.symm n,u]

theorem beyond (k) (n : Key.permanent ≠ k) (m : k ∈ short) :
    DirectText.check (hole k) .permanent := by
  intro t a h
  have u : k ≠ .afterThird := by rintro rfl; exact absurd m (by decide)
  change early k ≤ t at a
  simp [early,u] at a
  refine .inr ⟨rfl,?_⟩
  rcases h with z|⟨_,b⟩
  · contradiction
  unfold lives at b ⊢
  by_cases e : k = .report <;> simp [e,Ne.symm n] at b ⊢ <;> omega

theorem after (k) (m : k ∈ long) : Role.check (hole k) .permanent := by
  have d : k ≠ .report := by rintro rfl; exact absurd m (by decide)
  have z : k ≠ .permanent := by rintro rfl; exact absurd m (by decide)
  intro t h l
  rcases l with u|⟨_,b⟩
  · contradiction
  change 3 < t at h
  exact .inr ⟨rfl,by simp [lives,d,z] at b ⊢; omega⟩

end Basis.LateCheck
