import Basis.UsageLedger
namespace Basis.UseTogether
open Anointed LastDay
open Appointment (Fact seven son out past peer)
set_option maxHeartbeats 10000000
set_option maxRecDepth 7400

abbrev recordW (v : Seven.World) : Appointment.File :=
  ⟨⟨⟨Supplement.everyone v,fun _ _ => False,fun _ => False⟩,fun _ => False⟩,fun _ => False⟩

abbrev ready (v : Seven.World) : File :=
  rewrite (recordW v) (fun _ => True) (eligible (Appointment.seat v)) True True True

theorem takesAll (b v) (d : Seven.link v .oath) (i) : asks b (ready v) i := by
  intro g
  cases i with
  | date k =>
    intro n
    rcases outDay k g with rfl|rfl|rfl
    · exact d
    · exact fun _ h => h.1
    · exact fun _ h => h.2
  | shared => exact allLabels (ready v) (fun _ => trivial) (fun _ h => h) _
  | _ => trivial

noncomputable section
open Classical
abbrev stable (d : Prop) := JointWitness.scenario (fun _ => d) d
abbrev seatAt := Appointment.seat (stable True)
abbrev standard := recordW (stable True)

theorem located : only seatAt son := by
  have e : JointWitness.winner (fun _ => True) True = son := if_pos (.inr trivial)
  exact e ▸ steady _ _ (JointWitness.cutoff (fun _ => True) True)

theorem elsewhere : ¬named (ready (stable False)) := by
  intro h
  have e : JointWitness.winner (fun _ => False) False = peer :=
    if_neg (by rw [JointWitness.today];simp)
  have g : son = JointWitness.winner (fun _ => False) False :=
    (steady _ _ (JointWitness.cutoff _ _)).2 _ h
  exact (by decide : son ≠ peer) (g.trans e)

variable (w : File)
abbrev swap : File := rewrite standard w.accepts
  (fun y => y = son ∧ named w) (w.grant (x w)) (w.spirit (x w)) (w.oil (x w))

def pull : Point (swap w) → Point w
  | .inl k => .inl k
  | .inr _ => .inr (x w)

theorem matchingTerm (q : qualified w) (b) (i) (m : scope (swap w) i) :
    scope w (pull w i) ∧ (label (swap w) i ↔ label w (pull w i)) ∧
    marks (swap w) b i = marks w b (pull w i) := by
  cases i with
  | inl => exact ⟨trivial,Iff.rfl,rfl⟩
  | inr y =>
    have t := located.2 _ m
    subst y
    refine ⟨q,⟨fun h => h.2,fun h => ⟨rfl,h⟩⟩,?_⟩
    funext s
    cases s with
    | throne =>
      apply propext
      exact ⟨fun h => ⟨h.1,q.1⟩,fun h => ⟨h.1,m.1⟩⟩
    | _ => rfl

theorem push (q : qualified w) (b) (c : carry w b) : carry (swap w) b := by
  intro i j x y p s
  obtain ⟨m,n,h⟩ := matchingTerm w q b _ x
  obtain ⟨d,e,g⟩ := matchingTerm w q b _ y
  rw [h,g] at s
  exact e.mpr (c _ _ m d (n.mp p) s)

theorem retained (q : qualified w) (b) (i) (h : check b w i) : asks b (swap w) i := by
  intro g
  cases i with
  | date k =>
    intro n
    rcases outDay k g with rfl|rfl|rfl
    · exact @decide_eq_true True (Classical.propDecidable True) trivial
    · exact fun y t => (show y = son from t.1).symm ▸ located.1.1
    · exact fun y t => (show y = son from t.1).symm ▸ located.1.2
  | shared => exact push w q _ h
  | _ => exact h

end
end Basis.UseTogether
