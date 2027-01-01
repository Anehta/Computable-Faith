import Basis.Portfolio

/-!
Ask which actual profiles *every* language respecting the two independent
examples and the single exchange must license. Allow silence in the
documents and extra facts in the world. Do not require that all real
features of an individual be present in any text.
-/
namespace Basis.Portfolio
open Pair Criteria
set_option maxHeartbeats 5300000

def good (w : Words.Sense) := w psalms ∧ w qumran ∧ accepts w
def sure (x) := ∀ w, good w → Grounds.qualifies w x

/-- This witness is an allowed interpretation on the whole domain.
It rejects any personal application lacking both possible certificates. -/
def demanding (u : Profile Mark) :=
  below concord u ∧ (u .spirit ∨ (u .dynasty ∧ u .staff))

theorem approved : good demanding := by
  refine ⟨⟨fun i m => (data i).mpr m false,.inl (by unfold psalms; decide)⟩,
    ⟨fun i m => (data i).mpr m true,.inr ⟨by unfold qumran; decide,by unfold qumran; decide⟩⟩,?_⟩
  intro x y a b
  exact ⟨fun i m => Blocks.agrees _ _ _ _ (group x y) (a.1 i m) (b.1 i m),b.2⟩

theorem monotone {u v} (k : demanding u) (h : below u v) : demanding v :=
  ⟨fun i x => h _ (k.1 i x),k.2.imp (h _) (fun x => ⟨h _ x.1,h _ x.2⟩)⟩

theorem two (x) : demanding x ↔ below later x ∨ below qumran x := by
  constructor
  · rintro ⟨b,o|⟨s,t⟩⟩
    · left
      intro i m
      by_cases g : concord i
      · exact b _ g
      have z : i = .spirit := by
        cases i <;> first | rfl | revert m g; unfold concord later; decide
      exact z.symm ▸ o
    · right
      intro i m
      by_cases g : concord i
      · exact b _ g
      have z : i = .dynasty ∨ i = .staff := by
        cases i <;> revert m g <;> unfold concord qumran <;> decide
      rcases z with rfl|rfl
      · exact s
      · exact t
  · rintro (l|q)
    · exact monotone (u := later)
        ⟨fun i m => (boundary _ _).mp trial i ((data _).mpr m),.inl (by unfold later; decide)⟩ l
    · exact monotone approved.2.1 q

theorem test (x) : sure x ↔ demanding x := by
  constructor
  · intro f
    obtain ⟨_,k,h⟩ := f _ approved
    exact monotone k h
  · intro d w g
    rcases (two _).mp d with u|u
    · exact ⟨later,(both w g.1 g.2.1 g.2.2).1,u⟩
    · exact ⟨qumran,g.2.1,u⟩

theorem contrast : Grounds.must concord ∧ ¬sure concord := by
  refine ⟨(Grounds.exact _).mpr (fun _ h => h),?_⟩
  intro s
  have n : ¬(concord .spirit ∨ (concord .dynasty ∧ concord .staff)) := by unfold concord; decide
  exact n ((test _).mp s).2

/-- An untested transfer of a label to people is equivalent to the
criterion below only if one seeks a guarantee across all such usages.
For one usage it might require fewer traits. -/
def always {X : Type} (x : X) (r : X → Profile Mark) :=
  ∀ (w : Words.Sense) (c : X → Prop), good w →
    (∀ y, Grounds.qualifies w (r y) → c y) → c x

theorem exact {X : Type} (x : X) (r) : always x r ↔ demanding (r x) :=
  ⟨fun g => (test _).mp (fun w a => g w (fun y => Grounds.qualifies w (r y)) a (fun _ t => t)),
   fun a w _ g f => f x ((test _).mpr a w g)⟩

end Basis.Portfolio
