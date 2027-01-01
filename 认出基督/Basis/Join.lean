import Basis.Reasons
import Basis.Reactions
import Canon.AllClauses

/-! This imports the literal 31 goals and the previous title and authority
relations. The role comparison takes place in a separately supplied domain.
No a priori restriction of all possible historical people to the persons
of the trinitarian model is made. -/
namespace Basis.Join
open Canon.Sovereignty (desired)
open Warrant (Dossier Axis)

structure Inquiry where
  v : Setting
  d : Dossier
  person : v.a.P → d.X
  right : v.a.P → v.a.I → Prop
  assent : v.a.I → Prop

variable (w : Inquiry)

/-- All unused story fields are inert. In particular no assertion of a
title by a speaker, no sign and no believer's response is required. -/
abbrev account : Canon.Life.Account where
  a := w.v.a
  readers := ⟨fun _ => False,fun _ => False,fun _ => False⟩
  bound _ := False

abbrev notes : Canon.OneStory.Notes (account w) where
  Saying := Unit
  a := ()
  b := ()
  about _ _ := False
  found := w.v.a.father
  brought := w.v.a.father
  calls _ := False
  christ p := w.d.title (w.person p)
  reports _ := False
  abides _ := False
  gives _ := False
  david _ := False

abbrev old_case : Canon.Sovereignty.Scene where
  m := account w
  d := notes w
  log := ⟨fun _ => False,fun _ => False,fun _ => False⟩
  aim _ _ := False
  authority := w.right
  reply := w.assent

/-- These are new assumptions. The first is an identification of referents.
The second gives jurisdiction to the enthroned judge over those he judges.
An assent relation is never inferred. -/
def align := w.person w.v.a.jesus = w.d.candidate
def reign := ∀ p i, w.v.a.throne w.v.a.coming = some p →
  w.v.a.judges p i → w.right p i

def result := desired (old_case w)
def recognized := (notes w).christ w.v.a.jesus

theorem authority (h : Ready w.v) (r : reign w) : ∀ i, w.right w.v.a.jesus i := by
  have full := from_principles _ h
  exact fun i => r _ _ (full .t21 _ (h .arrive)) ((full .t20).1 i)

theorem title_lord (h : Ready w.v) : w.v.a.lord w.v.a.jesus :=
  h .lordName _ ((from_principles _ h .t25).2.1.1)

theorem complete (h : Ready w.v) (r : reign w) (a : align w) (id : w.d.title w.d.candidate) :
    result w :=
  ⟨from_principles _ h,⟨Eq.mpr (congrArg w.d.title a) id,title_lord _ h⟩,
    fun i _ => authority w h r i⟩

theorem by_text (h : Ready w.v) (r : reign w) (a : align w) (d : Warrant.used w.d) :
    result w :=
  complete w h r a (Warrant.recognize d)

/-- Alternative route. Use two of the old propositions as *evidence*.
Royal and judicial alignments are not definitional identifications. -/
def royal := ∀ p, w.v.a.throne w.v.a.ascent = some p → w.d.actual (w.person p) .crown
def empowered := w.d.actual w.d.candidate .spirit
def judge := ∀ p, (∀ i, w.v.a.judges p i) → w.d.actual (w.person p) .court

theorem verified_profile (h : Ready w.v) (a : align w)
    (rk : royal w) (sp : empowered w) (j : judge w) :
    ∀ i, w.d.actual w.d.candidate i := by
  have all := from_principles w.v h
  intro i
  cases i with
  | crown => exact (show _ = _ from a) ▸ rk _ (all .t19).2.2.1
  | spirit => exact sp
  | court => exact (show _ = _ from a) ▸ j _ (all .t20).1

theorem by_office (h : Ready w.v) (r : reign w) (a : align w)
    (rk : royal w) (sp : empowered w) (j : judge w)
    (past : Warrant.charter w.d) (name : Warrant.claim w.d .transfer) : result w := by
  have profile := verified_profile w h a rk sp j
  have supports := Warrant.template (f := w.d.actual) past profile
  exact complete w h r a ((Warrant.minimal_policy _ _ _).mpr supports _ name)

theorem price_check (h : Ready w.v) (r : reign w) (a : align w) :
    result w ↔ w.d.title w.d.candidate :=
  ⟨fun t => Eq.mp (congrArg w.d.title a) t.2.1.1,complete w h r a⟩

theorem may_answer (r : result w) (s : w.v.a.I → Prop) :
    result {w with assent := s} ∧ ∀ i, (old_case {w with assent := s}).reply i ↔ s i :=
  ⟨r,fun _ => Iff.rfl⟩

theorem old_H3_follows (g : result w) :
    Canon.Sovereignty.read (old_case w) (.duty .anointed) :=
  ⟨_,g.2.1.1,fun i _ => (g.1 .t20).1 i⟩

theorem from_A0 (v : Canon.Existence.Frame Inquiry) (e : Canon.Existence.A0 v)
    (s : ∀ a, Ready (v.describe a).v)
    (r : ∀ a, reign (v.describe a)) (link : ∀ a, align (v.describe a))
    (d : ∀ a, Warrant.used (v.describe a).d) :
    Canon.Existence.actual result v :=
  ⟨e,by_text _ (s e) (r e) (link e) (d e)⟩

theorem book_counts :
    1 + keys.length + Warrant.all.length + 2 = 135 ∧
    1 + keys.length + 4 + 1 + 3 + 2 = 129 := by
  rw [counted,Warrant.list_exact.2.1]
  decide

end Basis.Join
