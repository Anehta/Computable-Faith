import Basis.Support

/-!
Could a condition merely be another spelling of the intended answer?
For every assignment to the eleven conditions the answer can still be
true. On every incomplete assignment it can *also* be false. Even with
the other ten held true, no single condition is logically equivalent
to the answer. This is stronger than testing selected implications.
-/
namespace Basis.Support
open Thrones Duration
noncomputable section
open Classical
variable (s : Input → Prop)

abbrev second : Study := { study s with
  roll := fun r t => if 7 ≤ t then some Variations.x else (study s).roll r t }

theorem wins : answer (second s) := by
  unfold answer
  rw [Chain.unique]
  exact ⟨7,fun _ l => if_pos l⟩

theorem before (t : Nat) (h : t < 7) :
    (date (second s)).seat t = (Variations.caseOf (flags s)).seat t := by
  simp [date,second,study,Nat.not_le_of_lt h]

theorem beyond (t : Nat) (h : 7 ≤ t) :
    (date (second s)).seat t = some Variations.x := if_pos h

theorem test_keep : ask (date (second s)) .keep ↔ s (.date .keep) := by
  constructor
  · intro k
    apply Classical.byContradiction
    intro no
    have early : (date (second s)).seat 0 = some Variations.z := by
      rw [before _ _ (by decide)]
      simp [Variations.caseOf,Variations.chair,flags,no]
    have next := k _ _ early (.inl ⟨rfl,rfl⟩)
    rw [before _ _ (by decide)] at next
    simp [Variations.caseOf,Variations.chair] at next
  · intro ok p t prior live
    by_cases le : 7 ≤ t
    · rw [beyond _ _ le] at prior
      rw [beyond _ _ (Nat.le.step le)]
      exact prior
    have lt := Nat.lt_of_not_le le
    rw [before _ _ lt] at prior
    by_cases tail : t+1 < 7
    · rw [before _ _ tail]
      exact (Variations.keep (flags s)).mpr ok _ _ prior live
    have endOf : t = 6 := by omega
    subst t
    rw [beyond _ _ (by decide)]
    simp [Variations.caseOf,Variations.chair] at prior
    exact congrArg some prior.2

theorem dual (k : Input) : atIssue (second s) k ↔ s k := by
  cases k with
  | role i => exact edge s i
  | date i =>
    change ask (date (second s)) i ↔ _
    cases i with
    | keep => exact test_keep s
    | install =>
      have eq : ask (date (second s)) .install ↔
          ask (Variations.caseOf (flags s)) .install := by
        unfold ask
        change (∀ p, _ → (date (second s)).seat 3 = some p) ↔ _
        rw [before _ _ (by decide)]
      exact eq.trans (Variations.install (flags s))
    | up => exact Variations.ascends (flags s)
    | later => exact Variations.later (flags s)
    | living => exact Variations.living (flags s)
    | undying => exact Variations.undying (flags s)
    | honor => exact Variations.honor (flags s)

theorem free_answer (missing : ¬∀ i, s i) (a : Prop) :
    ∃ w, (∀ i, atIssue w i ↔ s i) ∧ (answer w ↔ a) := by
  by_cases ok : a
  · exact ⟨_,dual s,fun _ => ok,fun _ => wins s⟩
  · exact ⟨_,pattern s,fun w => (missing ((response _).mp w)).elim,fun w => (ok w).elim⟩

theorem nonequivalence (k : Input) :
    ∃ q, (∀ i, i ≠ k → atIssue q i) ∧ answer q ∧ ¬atIssue q k :=
  ⟨second (· ≠ k),fun i m => (dual _ i).mpr m,wins _,fun h => (dual _ _).mp h rfl⟩

theorem exact_cost (g : Input → Prop) :
    (∀ w, (∀ i, atIssue w i ↔ g i) → answer w) ↔ ∀ i, g i :=
  ⟨fun h => (response _).mp (h _ (pattern _)),fun yes _ h =>
    valid _ (fun i => (h i).mpr (yes i))⟩

end
end Basis.Support
