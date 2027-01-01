import Basis.BoardDates
namespace Basis.SixCases
open Anointed LastDay
open Appointment (Fact seven son past out)
set_option maxHeartbeats 8200000
set_option maxRecDepth 5000
noncomputable section
open Classical

abbrev rival (i : Fact) : Inquiry := ⟨UseTogether.secondName i,True,True⟩
theorem beside (i) (h : i = Fact.king ∨ i = Fact.later) :
    given (rival i) ∧ ¬unique (rival i) ∧
    ∀ j, j ≠ Input.date i → observe (rival i) j := by
  obtain ⟨a,c⟩ := UseTogether.alternative false i h
  refine ⟨⟨rfl,fun _ _ e => Option.some.inj e⟩,a,?_⟩
  intro j n
  cases j with
  | date k =>
    by_cases d : k ∈ seven
    · exact (sameDate _ _ _ _ _ _ false _ d).mpr
        ((sameDate _ _ _ _ _ _ false _ d).mp (keepDate (fun _ => True) k))
    intro r
    have t := (List.mem_append.mp r).resolve_left d
    apply c (.date k) (by intro m;cases m;exact n rfl) _ r
    simp only [List.mem_cons,List.not_mem_nil,or_false] at t
    rcases t with rfl|rfl <;> decide
  | law k =>
    exact atTop (rival i) trivial trivial trivial trivial trivial
      (fun y q _ _ => .inl (UseTogether.located.2 y q)) k
  | _ => trivial

theorem exactTotal (xs) : Canon.Enough observe unique xs ↔ total ⊆ xs := by
  constructor
  · intro h
    apply List.append_subset.mpr
    refine ⟨(exactPath xs).mp (fun w g => (h w g _).mpr rfl),?_⟩
    have a (i) (p : i = Fact.king ∨ i = Fact.later) : Input.date i ∈ xs := by
      apply Classical.byContradiction
      intro n
      obtain ⟨_,g,t⟩ := beside i p
      exact g (h _ (fun _ m => t _ (by rintro rfl; exact n m)))
    intro i m
    simp only [more,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl
    · exact a _ (.inl rfl)
    · exact a _ (.inr rfl)
  · exact fun d w h => full w (fun _ m => h _ (d m))

open Canon.Existence
theorem a0 :
    Canon.Enough (law observe) (actual title) (includeA0 path) ∧
    (includeA0 path).length = 14 ∧
    ∀ xs, Canon.Enough (law observe) (actual title) xs → 14 ≤ xs.length :=
  Canon.Existence.minimum enough
    (fun xs h => (Canon.compare count.2.1 ((exactPath xs).mp h)).1)

theorem a0Unique :
    Canon.Enough (law observe) (actual unique) (includeA0 total) ∧
    (includeA0 total).length = 16 ∧
    ∀ xs, Canon.Enough (law observe) (actual unique) xs → 16 ≤ xs.length :=
  Canon.Existence.minimum full
    (fun xs h => (Canon.compare count.2.2.2 ((exactTotal xs).mp h)).1)

/-- Neither statement below is an observation supplied to the proof. -/
def priorChecks (w : Inquiry) :=
  question w .first ∧ question w .aided ∧ question w .chair ∧ question w .both

def two (a m : Prop) : Answer
  | .finalOnly => a
  | .finalBoth => m
  | _ => True

theorem fourWorlds (a m : Prop) :
    let w := model (two a m)
    priorChecks w ∧ (UseTogether.reg w.file).a.Full ∧ dossier w ∧ restricted w ∧
    (title w ↔ m) ∧ (w.hypothetical ↔ a) ∧
    principle (question w) .throne ∧
    (principle (question w) .spirit ↔ (a → m)) ∧
    (principle (question w) .final ↔ (a ∧ m)) := by
  let v := two a m
  refine ⟨⟨trivial,trivial,trivial,trivial⟩,(knownFacts v).2.1,(ordinary v).1,
    (ordinary v).2,name v,Iff.rfl,?_⟩
  change principle (question (model v)) .throne ∧
    (principle (question (model v)) .spirit ↔ (a → m)) ∧
    (principle (question (model v)) .final ↔ (a ∧ m))
  rw [all]
  refine ⟨?_,⟨fun g => g .s2 rfl,?_⟩,⟨fun h => ⟨h .f0 rfl trivial,h .f1 rfl trivial⟩,?_⟩⟩
  · intro i h;cases i <;> first | contradiction | exact fun _ => trivial
  · intro g i h;cases i <;> first | contradiction | exact fun _ => trivial | exact g
  · rintro ⟨p,q⟩ i h;cases i <;> first | contradiction | exact fun _ => p | exact fun _ => q

end
end Basis.SixCases
