import Canon.Closure

/-! Counting whole topics and testing the cost of combining them.
Each of the ten indices below may fail while all other indices hold.
Such a test is a lower bound relative to these distinctions only. -/
namespace Canon
open Logos Creed

def checks : List Pin :=
  [.know,.offer,.image,.rest,.live,.reign,.spiritTitle,.otherTitle,.sonHonor,.spiritHonor]

theorem ten_iff (m : Interpretation) :
    All m ↔ ∀ i ∈ checks, value m i := by
  constructor
  · intro all i hi
    have s := (readout m .t03).mp (all _)
    have e := (event_exact m).mp (all _)
    have l := (readout m .t22).mp (all _)
    have w := (worship_exact m).mp (all _)
    cases i with
    | know => exact s.1
    | offer => exact s.2
    | image => exact all .t07
    | rest => exact e.1
    | live => exact e.2
    | reign => exact all .t21
    | spiritTitle => exact l.1
    | otherTitle => exact l.2
    | sonHonor => exact w.1
    | spiritHonor => exact w.2
    | _ => contradiction
  · intro ok
    apply (six seed).mpr (fun _ h => h) m
    intro t ht
    rw [readout]
    simp only [seed,List.mem_cons,List.not_mem_nil,or_false] at ht
    rcases ht with rfl|rfl|rfl|rfl|rfl|rfl
    · exact ⟨ok _ (by decide),ok _ (by decide)⟩
    · exact ok .image (by decide)
    · exact ⟨ok _ (by decide),ok _ (by decide)⟩
    · exact ok .reign (by decide)
    · exact ⟨ok _ (by decide),ok _ (by decide)⟩
    · exact ⟨ok _ (by decide),ok _ (by decide)⟩

def skip (a : Pin) : Row := fun b => b ≠ a

theorem skip_legal {i : Pin} (hi : i ∈ checks) : Legal (skip i) := by
  cases i <;> first | exact False.elim ((by decide : ¬ _ ∈ checks) hi) | unfold Legal skip; decide

theorem isolate (i : Pin) (hi : i ∈ checks) (O C : Prop) :
    ∃ m, (∀ j, value m j ↔ j ≠ i) ∧ ¬ All m ∧ (m.q.Observed ↔ O) ∧ (m.q.Credible ↔ C) := by
  obtain ⟨m,h,r⟩ := Examples.reports _ (skip_legal hi) O C
  refine ⟨m,fun j => by rw [h]; exact Iff.rfl,?_,r⟩
  intro full
  have := (ten_iff m).mp full i hi
  rw [h] at this
  exact this rfl

theorem ten (xs : List Pin) :
    Enough value All xs ↔ checks ⊆ xs := by
  apply forced_list _ _ _ (fun m => (ten_iff m).mpr)
  intro i hi
  obtain ⟨m,test,h,_⟩ := isolate i hi True True
  exact ⟨m,h,fun b ne => (test b).mpr ne⟩

theorem least_split :
    Enough value All checks ∧ checks.length = 10 ∧
    ∀ xs, Enough value All xs → 10 ≤ xs.length ∧ (xs.length = 10 → xs.Perm checks) := by
  refine ⟨(ten _).mpr (fun _ h => h),rfl,fun xs h => ?_⟩
  obtain ⟨le,eq⟩ := Canon.compare (by decide : checks.Nodup) ((ten _).mp h)
  exact ⟨le,fun e => eq (Nat.le_of_eq e)⟩

/-- The family can be replaced by any ten faulty models, one per index. -/
structure Panel where
  scene : Pin → Interpretation
  behavior : ∀ i ∈ checks, ∀ j, value (scene i) j ↔ j ≠ i

theorem panel_for (O C : Prop) :
    ∃ p : Panel, ∀ i ∈ checks, ((p.scene i).q.Observed ↔ O) ∧
      ((p.scene i).q.Credible ↔ C) := by
  have each (i) : ∃ m, i ∈ checks →
      (∀ j, value m j ↔ j ≠ i) ∧ (m.q.Observed ↔ O) ∧ (m.q.Credible ↔ C) := by
    by_cases hi : i ∈ checks
    · obtain ⟨m,h,_,r⟩ := isolate i hi O C
      exact ⟨m,fun _ => ⟨h,r⟩⟩
    · exact ⟨model 0 False False,fun h => False.elim (hi h)⟩
  let m i := Classical.choose (each i)
  have e i := Classical.choose_spec (each i)
  exact ⟨⟨m,fun i hi => (e i hi).1⟩,fun i hi => (e i hi).2⟩

namespace Panel
open scoped Classical
variable (p : Panel)

theorem fails {i : Pin} (hi : i ∈ checks) : ¬ All (p.scene i) := by
  intro h
  exact (p.behavior i hi i).mp ((ten_iff _).mp h i hi) rfl

variable {A : Type} (rule : Interpretation → A → Prop)

noncomputable def excludes (a : A) :=
  checks.filter fun i => decide (¬ rule (p.scene i) a)

noncomputable def charged (xs : List A) := xs.flatMap (p.excludes rule)

theorem lower (xs : List A) (s : Enough rule All xs) :
    checks ⊆ p.charged rule xs := by
  intro i hi
  apply Classical.byContradiction
  intro no
  apply p.fails hi
  apply s
  intro a ha
  apply Classical.byContradiction
  intro reject
  exact no (List.mem_flatMap.mpr
    ⟨a,ha,List.mem_filter.mpr ⟨hi,decide_eq_true reject⟩⟩)

theorem expense (xs : List A) (s : Enough rule All xs) :
    10 ≤ (p.charged rule xs).length :=
  (Canon.compare (by decide : checks.Nodup) (p.lower rule xs s)).1

theorem bounded (xs : List A) (s : Enough rule All xs) {k : Nat}
    (cap : ∀ a ∈ xs, (p.excludes rule a).length ≤ k) :
    10 ≤ xs.length * k := by
  apply Nat.le_trans (p.expense rule xs s)
  clear s
  induction xs with
  | nil => simp [charged]
  | cons a xs ih =>
    unfold charged
    rw [List.flatMap_cons,List.length_append,List.length_cons,Nat.succ_mul]
    have small := cap a (List.mem_cons_self _ _)
    have tail := ih (fun b hb => cap b (List.mem_cons_of_mem _ hb))
    unfold charged at tail
    omega

theorem disguise (ok : Interpretation → Prop) (s : ∀ m, ok m → All m) :
    p.excludes (fun m (_ : Unit) => ok m) () = checks := by
  apply List.filter_eq_self.mpr
  intro i hi
  exact decide_eq_true fun h => p.fails hi (s _ h)

end Panel
end Canon
