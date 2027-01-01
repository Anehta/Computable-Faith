import Basis.ReplyWorlds

/-! Same people and same named conclusion as before. A single joint
model. The shepherds, well and court are NOT assumed independent.
Only the two dialogues share the three general speech tests here. -/
namespace Basis.Replies
open Bethlehem.Prescribe (holds build basic matchesAll agree merge)
open Samples (Status onPage spoke passes)
set_option maxHeartbeats 8500000
set_option maxRecDepth 7500

structure Inquiry where
  a : Bethlehem.Archive
  d : Dialogue (Appointment.world a.h).b.X

abbrev Input := Sum Bethlehem.Test Step
abbrev Pattern := Input → Prop
abbrev left (p : Pattern) := fun k => p (.inl k)
abbrev right (p : Pattern) := fun k => p (.inr k)
abbrev full (w : Inquiry) := (Bethlehem.civil w.a).a.Full
abbrev named (w : Inquiry) := Bethlehem.named w.a
abbrev x (w : Inquiry) := Bethlehem.x w.a
abbrev look (w : Inquiry) := test (x w) (named w) w.d
abbrev reported (w : Inquiry) := narrative (x w) w.d
abbrev said (w : Inquiry) := historical (x w) w.d

def observe (w : Inquiry) : Input → Prop
  | .inl i => Bethlehem.marked w.a i
  | .inr i => look w i

def direct (p : Pattern) := ∀ k, left p k
def sufficient (p : Pattern) := direct p ∨ passes (right p)

theorem fromText (p : Status) (v) : (∀ j ∈ reading v, p j) ↔ onPage p v := by
  simp [reading,writing,Samples.onPage,Samples.said,Samples.loc,and_assoc]
theorem fromSpeech (p : Status) (v) : (∀ j ∈ history v, p j) ↔ spoke p v := by
  rw [history,List.forall_mem_append,fromText]
  simp [later,Samples.spoke,Samples.loc]
theorem fromSpeaker (p : Status) (v) :
    (∀ j ∈ route v, p j) ↔ spoke p v ∧ p .honest ∧ p .discerning := by
  rw [route,List.forall_mem_append,fromSpeech]
  simp
theorem either (p : Status) : passes p ↔ ∃ v, ∀ k ∈ route v, p k := by
  simp only [fromSpeaker]
  exact ⟨fun ⟨⟨v,a⟩,b⟩ => ⟨v,a,b⟩,fun ⟨v,a,b⟩ => ⟨⟨v,a⟩,b⟩⟩

theorem positive (w) : sufficient (observe w) → named w := by
  rintro (h|h)
  · exact Bethlehem.namedHere _ (fun k _ => h k)
  obtain ⟨v,a⟩ := (either _).mp h
  exact result (x w) (named w) w.d v a

noncomputable section
open Classical
def construct (p : Pattern) (q : Prop) : Inquiry :=
  ⟨build (basic (left p)) q,Samples.scene (right p)⟩

theorem same (p q) (h : sufficient p → q) :
    full (construct p q) ∧ observe (construct p q) = p ∧ (named (construct p q) ↔ q) := by
  obtain ⟨_,f,e,r⟩ := matchesAll (basic (left p)) q
    (fun t => h (.inl ((agree _).mp t)))
  have d := Samples.allSteps (right p) _ (fun t => e.mpr (h (.inr t)))
  refine ⟨f,?_,e⟩
  funext i
  cases i with
  | inl j => exact congrFun (merge _ _ r) j
  | inr j => exact congrFun d j

theorem exact (p : Pattern) (q : Prop) :
    (∃ w, full w ∧ observe w = p ∧ (named w ↔ q)) ↔ (sufficient p → q) := by
  constructor
  · rintro ⟨w,_,rfl,e⟩ a; exact e.mp (positive w a)
  exact fun h => ⟨_,same p q h⟩

theorem fixed (p : Pattern) (h : ¬sufficient p) :
    ∃ w z : Inquiry, w.a.h.body = z.a.h.body ∧ HEq w.a.r z.a.r ∧ HEq w.d z.d ∧
    full w ∧ full z ∧ observe w = p ∧ observe z = p ∧ named w ∧ ¬named z := by
  obtain ⟨a,b,c⟩ := same p True (fun _ => trivial)
  obtain ⟨d,e,f⟩ := same p False h
  exact ⟨construct p True,construct p False,rfl,HEq.rfl,HEq.rfl,a,d,b,e,c.mpr trivial,f.mp⟩

theorem policy (use : Pattern → Prop) :
    ((∀ w, full w → use (observe w) → named w) ↔ ∀ p, use p → sufficient p) ∧
    ((∀ w, full w → use (observe w) → ¬named w) ↔ ∀ p, ¬use p) := by
  constructor
  · constructor
    · intro s p t
      obtain ⟨w,f,a,e⟩ := (exact p (sufficient p)).mpr id
      exact e.mp (s w f (a.symm ▸ t))
    exact fun h w _ a => positive w (h _ a)
  constructor
  · intro s p t
    obtain ⟨w,f,a,e⟩ := (exact p True).mpr (fun _ => trivial)
    exact s w f (a.symm ▸ t) (e.mpr trivial)
  exact fun h w _ a => (h _ a).elim

theorem noAlias (group : Input → Prop) (n : ∃ i, group i) :
    ¬∀ w, full w → (∀ k, ¬group k → observe w k) → (named w ↔ ∀ k, group k → observe w k) := by
  obtain ⟨j,m⟩ := n
  obtain ⟨w,f,e,g⟩ := (exact (fun i => i ≠ j) True).mpr (fun _ => trivial)
  intro a
  have y := (a w f (fun k h => (congrFun e k).symm ▸ (show k ≠ j from fun eq => h (eq ▸ m)))).mp (g.mpr trivial) j m
  exact (Eq.mp (congrFun e j) y) rfl

theorem allAtOnce : ∃ w, full w ∧ (∀ k, observe w k) ∧ named w ∧ ¬Bethlehem.sole w.a := by
  obtain ⟨f,e,m⟩ := same (fun _ => True) True (fun _ => trivial)
  refine ⟨_,f,fun k => Eq.mpr (congrFun e k) trivial,m.mpr trivial,?_⟩
  intro u
  have ne : Appointment.son ≠ Appointment.past := by decide
  exact ne (((u Appointment.past).mp (.inr trivial)).symm)

end
end Basis.Replies
