import Basis.SealAudit

namespace Basis.Seal
open Replies
open Bethlehem (Claim Kind Report X)
open Appointment (son past out)
open Bethlehem.Prescribe (next retained holds)
open Classical
noncomputable section
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

variable (w : Inquiry) (d : Frame (Jordan.C w)) (v : Venue)

/- A general policy and its single application are different. In a
sufficiently rich background the latter is equivalent to the answer.
We explicitly check both ends of the transfer. -/
def rest := ∀ a : Claim (Jordan.C w), a ≠ (.finalKing,x w) →
    a.1 ≠ .birth → ¬Bethlehem.actual w.a.h.christ w.a.r a → w.a.r.rejects a
def instanceOnly := ¬named w → w.a.r.rejects (.finalKing,x w)

theorem oneClaim (a : attestation w) (h : Bethlehem.sincere w.a.r) :
    instanceOnly w ↔ named w := by
  obtain ⟨i,p,q,e⟩ := a
  have k := h i p q
  rw [e] at k
  exact ⟨fun t => Classical.byContradiction (fun n => k (t n)),
    fun t n => (n t).elim⟩

theorem separate (a : attestation w) (h : Bethlehem.sincere w.a.r) :
    recognizes w.a.h.christ w.a.r ↔ named w ∧ rest w := by
  constructor
  · intro g
    exact ⟨sender w a h g,fun i _ => g i⟩
  rintro ⟨m,r⟩ i d n
  by_cases e : i = (.finalKing,x w)
  · subst i; exact (n m).elim
  exact r i e d n

theorem alias (a : attestation w) (h : Bethlehem.sincere w.a.r) (b : rest w) :
    test w d v .recognize ↔ named w :=
  (separate w a h).trans ⟨And.left,fun m => ⟨m,b⟩⟩

def elsewhere :=
  ∀ u p k, (role k,p) ≠ (Kind.finalKing,x w) → d.accredited p →
  inTime d u → d.answers u k → asserts w.d u p k → issued w.a.r (role k,p)

theorem office (a : d.accredited (x w)) (t : inTime d v) (u : d.answers v .messiah)
    (e : said w v) : carries d w.d w.a.r ↔ attestation w ∧ elsewhere w d := by
  constructor
  · intro h
    exact ⟨h v _ _ a t u e,fun z p k _ => h z p k⟩
  rintro ⟨m,f⟩ z p k l y j r
  by_cases n : (role k,p) = (Kind.finalKing,x w)
  · rw [n]; exact m
  exact f z p k n l y j r

theorem blind (m : Jordan.C w → Prop) (i : Step) (a : i ∈ history v) :
    look (Jordan.retitle w m) i ↔ look w i := by
  have n : i ≠ Step.discerning := by
    intro h
    exact (by cases v <;> decide : Step.discerning ∉ history v) (h ▸ a)
  cases i with
  | atPlace u t => cases t <;> exact Iff.rfl
  | discerning => exact (n rfl).elim
  | _ => exact Iff.rfl

/- Given 23 fixed tests, any sufficient rule insensitive to relabelling
fails on an actual pair of models. This also applies to an arbitrarily
large set of further numerical features of these records. -/
def unlabelled (P : Case → Prop) :=
  ∀ u f m, P ⟨Jordan.retitle u m,f⟩ ↔ P ⟨u,f⟩
def rest23 (c) := evidence v allR (minus .recognize) c

theorem obstruction (P : Case → Prop) (i : unlabelled P)
    (sat : ∃ c, rest23 v c ∧ P c) :
    ¬∀ c, rest23 v c → P c → holdsHere c := by
  rintro h
  obtain ⟨⟨u,f⟩,⟨o,b⟩,p⟩ := sat
  let m : Jordan.C u → Prop := fun _ => False
  exact h ⟨Jordan.retitle u m,f⟩
    ⟨fun k a t => (blind u v m k a).mpr (o k a t),
     fun k n => (change u f v m k n).mpr (b k n)⟩ ((i u f m).mpr p)

theorem erased (P : Case → Prop) (i : unlabelled P) (sat : ∃ c, rest23 v c ∧ P c) :
    ∃ c t, rest23 v c ∧ rest23 v t ∧ P c ∧ P t ∧ holdsHere c ∧ ¬holdsHere t := by
  obtain ⟨⟨u,f⟩,⟨o,b⟩,p⟩ := sat
  have q (a : Prop) : rest23 v ⟨Jordan.retitle u (fun _ => a),f⟩ ∧
      P ⟨Jordan.retitle u (fun _ => a),f⟩ :=
    ⟨⟨fun k d t => (blind u v _ k d).mpr (o k d t),
      fun k n => (change u f v _ k n).mpr (b k n)⟩,(i u f _).mpr p⟩
  exact ⟨_,_,(q True).1,(q False).1,(q True).2,(q False).2,trivial,id⟩

end
end Basis.Seal
