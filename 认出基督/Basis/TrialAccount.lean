import Basis.TrialChoice

namespace Basis.Court
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 8600

open Appointment (son)
open Classical
noncomputable section

def faith (w : Inquiry) := w.d.convinced .messiah
def evidence (w : Inquiry) (r : Seal.Written) :=
  ∀ i ∈ history .court, r i → look w i
def account (z : Stakes) (w : Inquiry) (y : Response) :=
  fits z y (said w .court) (faith w) (named w)
def background (w : Inquiry) :=
  Independence.history w ∧ ¬look w .honest ∧ ¬look w .discerning ∧
    ¬observe w (.inl .event) ∧ ¬observe w (.inl .knowledge)

variable (r : Seal.Written) (b q : Prop)
abbrev initial := Seal.inquiry .court r (fun _ => False) q
abbrev staged : Inquiry :=
  ⟨(initial r q).a,{(initial r q).d with convinced := fun k =>
      match k with
      | .messiah => b
      | t => (initial r q).d.convinced t }⟩

theorem support : evidence (staged r b q) r := by
  intro i m u
  have e : look (initial r q) i := by
    rw [initial,Seal.transfer]; exact ⟨m,u⟩
  cases i with
  | atPlace v t => cases t <;> exact e
  | uptake => exact e
  | _ => exact absurd m (by decide)

theorem exceptions : background (staged r b q) := by
  have a := Seal.fixed .court r (fun _ => False) q
  refine ⟨a.1,?_,?_,a.2.2.2⟩
  · intro h
    have e := h none trivial rfl .witness trivial
    exact (by decide : Step.honest ∉ history .court) e.1
  intro h
  exact h .rival (fun p => (by decide : Step.discerning ∉ history .court) p.1) rfl

theorem matching :
    (said (staged r b q) .court ↔ Seal.heard .court r) ∧
    (faith (staged r b q) ↔ b) ∧ (named (staged r b q) ↔ q) :=
  ⟨Seal.spoken .court r,Iff.rfl,⟨And.right,fun a => ⟨rfl,a⟩⟩⟩

variable (z : Stakes)
def possible :=
  ∃ w y, background w ∧ evidence w r ∧ account z w y ∧
    (faith w ↔ b) ∧ (named w ↔ q)

theorem exact : possible r b q z ↔
    (Seal.heard .court r → permits z b q) := by
  constructor
  · rintro ⟨w,y,_,o,a,f,g⟩ h
    have t : said w .court := speech _ _ _ _ (fun i m => o i m (h i m))
    have d := upper _ _ _ _ _ a t
    unfold permits at d
    rwa [f,g] at d
  intro t
  obtain ⟨s,f,g⟩ := matching r b q
  have d : said (staged r b q) .court →
      permits z (faith (staged r b q)) (named (staged r b q)) := by
    rw [s,f,g]; exact t
  obtain ⟨y,p⟩ := lower _ _ _ _ d
  exact ⟨_,y,exceptions r b q,support r b q,p,f,g⟩

end
end Basis.Court
