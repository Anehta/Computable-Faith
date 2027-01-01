import Basis.ReplyLimits
import Basis.Freedom
import Basis.Together101

/-!
All 22 old answers can be given independently of the 31 checks on the
three reports, even while paying all 17 extra conditions, and without
merging two persons. The name is the same individual in both registers.
-/
namespace Basis.Replies
open Canon.Free Variant
set_option maxHeartbeats 11500000
set_option maxRecDepth 8800
noncomputable section
open Classical

abbrev reg (w : Inquiry) := Bethlehem.civil w.a
def unmixed (w : Inquiry) := ∀ i j, (Appointment.world w.a.h).b.person i =
    (Appointment.world w.a.h).b.person j → i = j

abbrev background (s : Setting) : Seven.World where
  b := {
    v := s
    R := Bool
    m := fun _ => true
    X := Option s.a.P
    person := some
    candidate := some s.a.jesus
    other := fun _ _ => none
    authority := fun _ _ => False
    reply := fun _ => False }
  david := false
  song := false

abbrev choose (b : Bits) (p : Pattern) (q : Prop) : Inquiry :=
  ⟨⟨⟨(UseTogether.recordW (background (Freedom.stage b))).hearing.body,
    (construct p q).a.h.christ⟩,(construct p q).a.r⟩,(construct p q).d⟩

theorem extras (b) : DirectText.accept (Freedom.stage b) DirectText.extras := by
  have f (k) (m : k ∈ DirectText.omitKeys) : CloseRead.check (Freedom.stage b) k := by
    apply Freedom.ready
    rw [CloseRead.items]
    simp only [DirectText.omitKeys,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl <;> decide
  intro k t
  exact DirectText.narrower _ f _ (Freedom.ready _ _ (DirectText.overlap k t).1)

theorem mix (b p q) (h : sufficient p → q) :
    unmixed (choose b p q) ∧ DirectText.accept (reg (choose b p q)) DirectText.extras ∧
    (∀ k ∈ old, (reg (choose b p q)).a.goal k ↔ b k = true) ∧
    observe (choose b p q) = p ∧ (named (choose b p q) ↔ q) :=
  ⟨fun _ _ e => Option.some.inj e,extras b,Freedom.values b,(same p q h).2⟩

theorem independent (answers : Item → Prop) (p : Pattern) (q : Prop) :
    (∃ w, unmixed w ∧ DirectText.accept (reg w) DirectText.extras ∧
      (∀ k ∈ old, (reg w).a.goal k ↔ answers k) ∧ observe w = p ∧ (named w ↔ q)) ↔
    (sufficient p → q) := by
  constructor
  · rintro ⟨w,_,_,_,rfl,e⟩ g; exact e.mp (positive w g)
  intro t
  obtain ⟨m,a,v,e⟩ := mix (fun k => decide (answers k)) p q t
  exact ⟨_,m,a,fun k h => (v k h).trans (iff_of_eq decide_eq_true_eq),e⟩

abbrev model (s : Setting) : Inquiry :=
  ⟨⟨⟨(UseTogether.recordW (background s)).hearing.body,
    fun _ => True⟩,Bethlehem.ideal (some s.a.jesus) (fun _ => True)⟩,
    { vocabulary := fun _ _ => True
      meaning := fun _ _ => .messiah
      responds := id
      affirms := fun _ => True
      speaker := fun _ => some s.a.jesus
      ascribes := fun _ _ => True
      occurs := fun _ => True
      actor := fun _ => some s.a.jesus
      declares := fun _ _ => True
      convinced := fun _ => True
      fact := fun _ => True }⟩

theorem attach (s) : reg (model s) = s ∧ unmixed (model s) ∧
    (∀ i, observe (model s) i) ∧ named (model s) ∧ ¬Bethlehem.sole (model s).a := by
  refine ⟨rfl,fun _ _ e => Option.some.inj e,?_,trivial,?_⟩
  · rintro (k|k)
    · exact Bethlehem.idealAt _ _ trivial k
    cases k with
    | atPlace v i => cases i <;> first | rfl | exact trivial | exact fun _ _ => trivial
    | uptake => exact fun _ _ _ _ => trivial
    | honest => exact fun _ _ _ _ _ => trivial
    | discerning => intro a _; cases a <;> exact trivial
  intro z
  exact Option.noConfusion ((z none).mp trivial)

theorem freedom (s) : (∃ w, unmixed w ∧ reg w = s ∧ (∀ i, observe w i) ∧ named w) ∧
    (∃ w, unmixed w ∧ reg w = s ∧ ¬named w) := by
  obtain ⟨e,u,f,t,_⟩ := attach s
  refine ⟨⟨_,u,e,f,t⟩,?_⟩
  let alt : Inquiry :=
    ⟨⟨⟨(model s).a.h.body,fun _ => False⟩,(model s).a.r⟩,(model s).d⟩
  exact ⟨alt,u,rfl,fun h => h⟩
end
end Basis.Replies
