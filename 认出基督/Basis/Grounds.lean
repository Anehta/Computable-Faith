import Basis.Unsaid
import Basis.Assurance
import Basis.LabelAudit

/-!
A separate positive reading: a licensed list states sufficient grounds;
any further facts may be true of the person without cancelling that
witness. This semantic commitment is substantial. It is not obtained by
reading an incomplete report as a complete description of the world.
-/
namespace Basis.Grounds
open Pair Criteria Grouping Narrative
set_option maxHeartbeats 6000000

def qualifies (w : Words.Sense) (actual : Profile Mark) := ∃ x, w x ∧ below x actual
def must (actual : Profile Mark) := ∀ w, allowed w → qualifies w actual

theorem minimum : Blocks.between scheme psalms qumran concord := by
  intro g
  cases g with
  | succession =>
    left
    intro k e
    cases k <;> first | contradiction | unfold concord psalms; decide
  | _ =>
    right
    intro k e
    cases k <;> first | contradiction | unfold concord qumran; decide

theorem need (w : Words.Sense) (ok : allowed w) : w concord :=
  ok.2 _ _ _ (ok.1.1 Citations.spelled.1) (ok.1.2 Citations.spelled.2) minimum

theorem strongest : allowed (below concord) := by
  refine ⟨⟨fun _ i m => (data i).mpr m false,fun _ i m => (data i).mpr m true⟩,?_⟩
  intro p q x a b h i m
  exact Blocks.agrees _ _ _ _ h (a i m) (b i m)

theorem exact (x) : must x ↔ below concord x := by
  constructor
  · intro ok
    obtain ⟨p,a,b⟩ := ok _ strongest
    exact fun i m => b i (a i m)
  · exact fun h w ok => ⟨concord,need w ok,h⟩

theorem positive (d : Assurance.Inquiry) (h : aligned d.text) :
    must (d.trueOf d.person) ↔ Assurance.credit d Assurance.keys := by
  rw [exact,← Assurance.interpretation,Assurance.faith d h]

theorem strict :
    must later ∧ ∃ x, below later x ∧ must x ∧
      ¬(∀ w, allowed w → w x) := by
  have old : below concord later := fun i h => (boundary _ _).mp trial i ((data _).mpr h)
  let x : Profile Mark := fun i => later i ∨ i = .divide
  refine ⟨(exact _).mpr old,x,fun _ m => .inl m,(exact _).mpr
    (fun i h => .inl (old i h)),?_⟩
  intro u
  have g := u _ (show allowed (Blocks.between scheme psalms qumran) from
    ⟨⟨fun _ => (Blocks.ends _ _ _).1,fun _ => (Blocks.ends _ _ _).2⟩,Blocks.hull _ _ _⟩)
  rcases g .deeds with p|q
  · have e : x .gather := (p .gather rfl).mpr (by unfold psalms; decide)
    exact e.elim (by unfold later; decide) (by decide)
  · have e : qumran .divide := (q .divide rfl).mp (.inr rfl)
    exact (by unfold qumran; decide : ¬qumran .divide) e

/-- If minimality is ignored, reading the very same observation as
ANY supporting grounds makes the earlier one-way issue reappear. -/
theorem forward (w : Words.Sense) (x y) (f : below x y) :
    qualifies w x → qualifies w y := by
  rintro ⟨q,s,h⟩
  exact ⟨q,s,fun i m => f i (h i m)⟩

theorem can_recur (w : Words.Sense) (u : Blocks.closed scheme w)
    (q : qualifies w qumran) :
    qualifies w psalms ↔ qualifies w later := by
  refine ⟨?_,forward _ _ _ Words.subset⟩
  rintro ⟨p,a,h⟩
  obtain ⟨b,e,m⟩ := q
  let x : Profile Mark := fun i => if scheme i = .deeds then b i else p i
  have mix : Blocks.between scheme p b x := by
    intro g
    by_cases z : g = .deeds
    · exact .inr (fun i y => by simp [x,y,z])
    · exact .inl (fun i y => by simp [x,y,z])
  refine ⟨x,u _ _ _ a e mix,?_⟩
  intro i t
  by_cases z : scheme i = .deeds
  · have f := m i (by simpa [x,z] using t)
    cases i <;> first | contradiction | revert f; unfold qumran later; decide
  · have f := h i (by simpa [x,z] using t)
    cases i <;> first | exact (z rfl).elim | revert f; unfold psalms later; decide

/-- The last bridge to a free title is still audited. -/
theorem actual_charge {X : Type} (trueOf : X → Profile Mark) (p : X)
    (j : must (trueOf p)) (only : ∀ y, must (trueOf y) → y = p) (m : X → Prop) :
    (∀ y, must (trueOf y) → m y) ↔ m p :=
  LabelAudit.bridge (f := fun y => must (trueOf y)) ⟨j,only⟩ m

end Basis.Grounds
