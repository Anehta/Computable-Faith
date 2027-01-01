import Logos.Combinations
import Logos.Survey

/-!
Projection onto the old propositional vocabulary. The link to a rising
after death is real, but having 31 true projections by itself does not
equate the other 806 slots with similarly named terms in the typed model.
We compute the exact image, rather than assuming that such extra semantic
links already hold. The extending models are logical examples only.
-/
namespace Logos.Extension
open Logic Joint Articles Adaptation Support Requirements Creed Survey

variable {v : Meaning}

set_option maxRecDepth 8192
set_option maxHeartbeats 2500000

def Bench (v : Meaning) := Accepts Repair.test allLaws v
def Main (v : Meaning) := Accepts Repair.main allLaws v

theorem reduces (ok : Main v) : Bench v ∧ Risen v := by
  refine ⟨fun p mem live => ok p mem (fun e => live (List.mem_append_left _ e)),?_⟩
  exact four_routes ((Contexts.main_iff _).mp ok) (Or.inl rfl)

noncomputable def supply (yes : Risen v) : Room (sampleWith v) where
  i := false
  j := true
  pair := Bool.false_ne_true
  w := false
  z := true
  distinguish := Bool.false_ne_true
  x := (1 : Nat)
  y := (2 : Nat)
  first := by change (1 : Nat) ≠ 0; decide
  second := by change (2 : Nat) ≠ 0; decide
  differ := by change (1 : Nat) ≠ 2; decide
  date := 5
  late := by change 4 ≤ 5; decide
  ongoing t h := Or.inr ⟨rfl,by omega,Or.inr ⟨by omega,yes⟩⟩

noncomputable def expand (yes : Risen v) := attach (supply yes) true true true true true

theorem base (ok : Bench v) (yes : Risen v) :
    Premises (expand yes) := by
  let r := supply yes
  have observed : (sampleWith v).Observed := by
    refine ⟨ok,?_⟩
    change Witness.Fits Witness.distinct (Risen v)
    rw [propext (iff_true_intro yes)]
    exact Witness.distinct_case.1.1
  have rest : AtRest (dayBook (sampleWith v)) := by
    change ¬ (Model.Nature.humanity = Model.Nature.deity ∨
      (Communion.Profile.begotten = Communion.Profile.begotten ∧
      1 ≤ 3 ∧ (3 < 2 ∨ (4 ≤ 3 ∧ Risen v))))
    simp
  have visit : ByVisit (dayBook (sampleWith v)) := by
    intro event
    exact ⟨4,by change 2 < 4; decide,Nat.le_refl _,Or.inr ⟨rfl,by decide,Or.inr ⟨Nat.le_refl _,event⟩⟩⟩
  exact ⟨(ability r _ _).mpr rfl,(image r _ _).mpr rfl,observed,believeSample.2,
    rest,visit,(throne r _).mpr rfl,Or.inl rfl,
    ⟨fun _ => True,fun _ => propext (iff_true_intro (Or.inl rfl)).symm⟩,
    (honour _ _).mpr rfl⟩

theorem lifted (ok : Main v) :
    ∃ m, m.q.v = v ∧ Target m ∧ Conforms m := by
  have e := reduces ok
  have p := base e.1 e.2
  exact ⟨expand e.2,rfl,sufficient _ (checked _ p),p,ok,together _ p⟩

/-- The exact restriction imposed on the 597-premise trial. -/
theorem projection (v : Meaning) :
    (∃ m, m.q.v = v ∧ Target m) ↔ Bench v ∧ Risen v := by
  constructor
  · rintro ⟨m,rfl,h⟩
    exact ⟨h.1.1,(h.2.2 .t17).1⟩
  · rintro ⟨ok,r⟩
    exact ⟨expand r,rfl,sufficient _ (checked _ (base ok r))⟩

/-- This is conservativity over the 599-premise base for EVERY predicate
of the old valuation, not only the 265 listed judgments. -/
theorem conservative (p : Meaning → Prop) :
    (∀ m, Target m → Conforms m → p m.q.v) ↔ (∀ v, Main v → p v) := by
  constructor
  · intro h v ok
    obtain ⟨m,rfl,yes,full⟩ := lifted ok
    exact h m yes full
  · intro h m _ full
    exact h _ full.2.1

theorem answer_space (w : Answers) :
    (∃ m, Target m ∧ Conforms m ∧ Named w m.q.v) ↔ Constraints enabled w := by
  constructor
  · rintro ⟨m,_,full,named⟩
    exact (all_265 enabled w).mp ⟨_,(Contexts.main_iff _).mp full.2.1,named⟩
  · intro ok
    obtain ⟨v,accepted,named⟩ := (all_265 enabled w).mpr ok
    obtain ⟨m,rfl,yes,full⟩ := lifted ((Contexts.main_iff _).mpr accepted)
    exact ⟨m,yes,full,named⟩

/-- Even without the two suspended clauses, the target fixes the four
linked answers. That does not say it recovers every suspended clause. -/
theorem trial_answers (w : Answers) :
    (∃ m, Target m ∧ Named w m.q.v) ↔ Constraints enabled w := by
  constructor
  · rintro ⟨m,h,nm⟩
    have yes : Risen m.q.v := (h.2.2 .t17).1
    have event : Risen m.q.v ↔ w "R09" := nm Directory.entries[96] (List.getElem_mem _)
    obtain ⟨fixed,neg,_,tail⟩ := Survey.necessary ((Contexts.test_iff _).mp h.1.1) nm
    exact ⟨fixed,neg,fun _ => event.mp yes,tail⟩
  · intro ok
    obtain ⟨m,h,_,nm⟩ := (answer_space w).mpr ok
    exact ⟨m,h,nm⟩

end Logos.Extension
