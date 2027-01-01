import Basis.Assurance
import Basis.Price113

/-! Rejoin the literal fourth-volume target without fixing its open
title to "eventual tenure". A reader may check one meaning or ask for
every compatible meaning. The last test for unique permanent tenure is
a further belief about a register, not built into the admissible vocabulary. -/
namespace Basis.Meeting
open Pair Words Criteria Narrative

structure Union where
  v : Setting
  record : Assurance.Inquiry
  cast : v.a.P → record.X
  right : v.a.P → v.a.I → Prop
  respond : v.a.I → Prop

variable (u : Union)

abbrev dossier (w : Sense) : Warrant.Dossier where
  W := Unit
  X := u.record.X
  exemplar := ()
  prior _ _ := False
  styled _ := False
  subject _ := u.record.person
  candidate := u.record.person
  actual _ _ := False
  written _ _ := False
  title x := w (u.record.trueOf x)

abbrev ask (w : Sense) : Join.Inquiry :=
  ⟨u.v,dossier u w,u.cast,u.right,u.respond⟩

def same := u.cast u.v.a.jesus = u.record.person
def right := ∀ p i, u.v.a.throne u.v.a.coming = some p →
  u.v.a.judges p i → u.right p i
def result := ∀ w, reading w → Join.result (ask u w)

theorem criterion (h : Plain.assumeAll u.v) (r : right u) (id : same u) :
    result u ↔ Assurance.applies u.record := by
  have full := Plain.ready u.v h
  have lord := h .lordName (by decide) _ (full .t25).2.1.1
  have auth : ∀ i, u.right u.v.a.jesus i := fun i =>
    r _ i (full .t21 _ (h .arrive (by decide))) ((full .t20).1 i)
  have e : u.cast u.v.a.jesus = u.record.person := id
  constructor
  · intro ok w okW
    have named : w (u.record.trueOf (u.cast u.v.a.jesus)) := (ok w okW).2.1.1
    rwa [e] at named
  · intro ok w okW
    refine ⟨full,⟨?_,lord⟩,fun i _ => auth i⟩
    change w (u.record.trueOf (u.cast u.v.a.jesus))
    rw [e]
    exact ok w okW

theorem complete (h : Plain.assumeAll u.v) (r : right u) (id : same u)
    (a : aligned u.record.text) (c : Assurance.credit u.record Assurance.keys) :
    result u := (criterion u h r id).mpr ((Assurance.faith _ a).mpr c)

open Canon.Existence

theorem actual_reading (f : Frame Union) (e : A0 f)
    (h : ∀ z, Plain.assumeAll (f.describe z).v) (r : ∀ z, right (f.describe z))
    (id : ∀ z, same (f.describe z)) (a : ∀ z, aligned (f.describe z).record.text)
    (c : ∀ z, Assurance.credit (f.describe z).record Assurance.keys) :
    actual result f := ⟨e,complete _ (h e) (r e) (id e) (a e) (c e)⟩

abbrev trial (s : List Mark) : Union where
  v := Variant.good
  record := Assurance.vary s
  cast _ := ()
  right _ _ := True
  respond _ := False

theorem joint_price (s : List Mark) :
    (∀ u, Plain.assumeAll u.v → right u → same u → attributed u.record.text →
      Assurance.credit u.record s → result u) ↔ Assurance.keys ⊆ s := by
  constructor
  · intro ok
    have a := Assurance.table s
    have b : right (trial s) := fun _ _ _ _ => trivial
    have g := ok (trial s) Plain.witness b rfl a.1 a.2.1
    exact a.2.2.mp ((criterion _ Plain.witness b rfl).mp g)
  · exact fun inc u h r i t c =>
      complete u h r i ((assignment _).mp t) (fun k m => c k (inc m))

/-- Convergence with the separate royal reading. This is the explicit
extra payment for uniqueness. No lexical positive is needed to fix the
register and no position in the register is needed to learn a reading. -/
def bearsBoth (w : Sense) (office : Nat → Option u.record.X) (x : u.record.X) :=
  w (u.record.trueOf x) ∧ Warrant.tenure office x

theorem only_one (ok : Assurance.applies u.record)
    (office : Nat → Option u.record.X) (a : Warrant.tenure office u.record.person)
    (w : Sense) (v : reading w) :
    bearsBoth u w office u.record.person ∧
    ∀ x, bearsBoth u w office x → x = u.record.person :=
  ⟨⟨ok w v,a⟩,fun _ h => Warrant.eventually_one h.2 a⟩

theorem converge (q : Thrones.Study)
    (links : Thrones.allows q.m Thrones.edges)
    (time : Duration.assent (Thrones.date q) Duration.list)
    (origin : q.X → u.record.X) (id : origin q.x = u.record.person)
    (ok : Assurance.applies u.record) (w : Sense) (v : reading w) :
    let f := fun t => (q.roll (q.m .anointed) t).map origin
    bearsBoth u w f u.record.person ∧ ∀ x, bearsBoth u w f x → x = u.record.person := by
  apply only_one u ok _ _ w v
  obtain ⟨n,h⟩ := (Thrones.finish q ⟨links,time⟩).1
  exact ⟨n,fun t ht => by simp [h t ht,id]⟩

end Basis.Meeting
