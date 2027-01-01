import Canon.Examples
import Canon.Minimum

/-! Complete consequence procedure for arbitrary subsets of the 31 goals.
The closure itself is realized by a single old-style interpretation. -/
namespace Canon
open Logos Articles Creed

abbrev Sheet := Topic → Prop

def consequence (p : Sheet) : Sheet
  | .t03 => p .t03
  | .t07 => p .t07
  | .t17 => p .t17
  | .t18 => p .t18 ∨ p .t17
  | .t20 => p .t20 ∨ p .t21
  | .t21 => p .t21
  | .t22 => p .t22
  | .t23 => p .t23 ∨ p .t18 ∨ p .t17
  | .t25 => p .t25
  | _ => True

def baseRow (p : Sheet) : Row
  | .know => p .t03
  | .offer => True
  | .image => p .t07
  | .rest => p .t17 ∨ ¬ p .t18
  | .live => p .t18 ∨ p .t17
  | .reign => p .t21
  | .spiritTitle => p .t22
  | .otherTitle => True
  | .sonHonor => p .t25
  | .spiritHonor => True
  | .judgment => p .t20 ∨ p .t21
  | .renewal => p .t23 ∨ p .t18 ∨ p .t17

variable (p : Sheet)

theorem admissible : Legal (baseRow p) := by
  refine ⟨?_,Or.inr,Or.inr⟩
  by_cases h : p .t18
  · exact Or.inr (Or.inl h)
  · exact Or.inl (Or.inr h)

theorem onTime :
    ((p .t17 ∨ ¬ p .t18) ∧ (p .t18 ∨ p .t17)) ↔ p .t17 := by
  constructor
  · rintro ⟨h,k⟩
    exact h.elim id fun no => k.resolve_left no
  · exact fun yes => ⟨Or.inl yes,Or.inr yes⟩

theorem computes (t : Topic) :
    output (baseRow p) t ↔ consequence p t := by
  cases t <;> first | exact Iff.rfl | exact onTime p | exact ⟨And.left,fun a => ⟨a,trivial⟩⟩

theorem realize_min (O C : Prop) :
    ∃ m, Holds m = consequence p ∧ (m.q.Observed ↔ O) ∧ (m.q.Credible ↔ C) := by
  obtain ⟨m,e,obs⟩ := Examples.reports _ (admissible p) O C
  refine ⟨m,?_,obs⟩
  funext t
  apply propext
  rw [readout,e,computes]

def Accept (m : Interpretation) := ∀ t, p t → Holds m t

def Entails (t : Topic) := ∀ m, Accept p m → Holds m t

theorem include_goals (t : Topic) (h : p t) : consequence p t := by
  cases t <;> first | exact True.intro | exact h | exact Or.inl h

theorem sound (m : Interpretation) (h : Accept p m) (t : Topic) :
    consequence p t → Holds m t := by
  cases t with
  | t18 => exact fun x => x.elim (h _) (fun a => rule17 m (h _ a))
  | t23 =>
    exact fun x => x.elim (h _) fun y =>
      rule18 m (y.elim (h _) fun a => rule17 m (h _ a))
  | t20 => exact fun x => x.elim (h _) fun a => court_of_reign m (h _ a)
  | _ => first | exact h _ | exact fun _ => (readout _ _).mpr trivial

theorem jointly_realizable (O C : Prop) :
    ∃ m, Accept p m ∧ Holds m = consequence p ∧
      (m.q.Observed ↔ O) ∧ (m.q.Credible ↔ C) := by
  obtain ⟨m,eq,reports⟩ := realize_min p O C
  refine ⟨m,?_,eq,reports⟩
  intro t yes
  rw [eq]
  exact include_goals p t yes

theorem complete (t : Topic) : Entails p t ↔ consequence p t := by
  refine ⟨fun forces => ?_,fun h m ok => sound p m ok t h⟩
  obtain ⟨m,yes,e,_⟩ := jointly_realizable p True True
  rw [← e]
  exact forces _ yes

theorem fixed_point :
    (∃ m, Holds m = p) ↔ consequence p = p := by
  constructor
  · rintro ⟨m,rfl⟩
    exact funext fun t => propext ⟨sound _ m (fun _ => id) t,include_goals _ t⟩
  · intro h
    obtain ⟨m,e,_⟩ := realize_min p True True
    exact ⟨m,e.trans h⟩

theorem stable : consequence (consequence p) = consequence p := by
  obtain ⟨m,e,_⟩ := realize_min p True True
  exact (fixed_point _).mp ⟨m,e⟩

theorem not_identified :
    ∃ m, Accept p m ∧ m.q.Observed ∧ ¬ m.q.Credible ∧ ¬ Requirements.Identified m := by
  obtain ⟨m,h,_,ok,no⟩ := jointly_realizable p True False
  have obs := ok.mpr trivial
  exact ⟨m,h,obs,no.mp,fun c => no.mp ((Requirements.credible_iff _ obs).mpr c)⟩

def given : List Topic := [.t01,.t02,.t04,.t05,.t06,.t08,.t09,.t10,.t11,.t12,.t13,.t14,.t15,.t16,.t19,.t24,.t26,.t27,.t28,.t29,.t30,.t31]
def seed : List Topic := [.t03,.t07,.t17,.t21,.t22,.t25]

theorem built (t : Topic) : Entails (fun _ => False) t ↔ t ∈ given := by
  rw [complete]
  cases t <;> unfold consequence <;> decide

theorem six (xs : List Topic) :
    Enough Holds All xs ↔ seed ⊆ xs := by
  constructor
  · intro all t ht
    have forced : consequence (fun j => j ∈ xs) t :=
      (complete _ _).mp fun m h => all m h t
    cases t <;> first | exact forced | exact False.elim ((by decide : ¬ _ ∈ seed) ht)
  · intro sub m ok t
    exact sound (fun j => j ∈ seed) m (fun a ha => ok a (sub ha)) t
      (by cases t <;> unfold consequence <;> decide)

theorem unique_minimum :
    Enough Holds All seed ∧ seed.length = 6 ∧
    ∀ xs, Enough Holds All xs → 6 ≤ xs.length ∧ (xs.length = 6 → xs.Perm seed) := by
  refine ⟨(six _).mpr (fun _ h => h),rfl,fun xs h => ?_⟩
  obtain ⟨le,eq⟩ := Canon.compare (by decide : seed.Nodup) ((six _).mp h)
  exact ⟨le,fun e => eq (Nat.le_of_eq e)⟩

end Canon
