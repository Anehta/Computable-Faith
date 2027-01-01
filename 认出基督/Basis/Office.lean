import Basis.Cost
import Basis.Release

/-!
The old question is preserved *literally*. Two experiments differ in how
its free predicate is interpreted. In one, Christ means the actual holder
of the anointed royal office of Ps 2 in this reading. In the other, its
meaning remains open. All unused dossier fields are set to False.
-/
namespace Basis.Office
open Reading Commission Variant

structure Paper where
  v : Setting
  f : File
  a : Archive f
  identify : v.a.P → f.reading.X
  authority : v.a.P → v.a.I → Prop
  answer : v.a.I → Prop

variable (p : Paper)

abbrev journal (tag : p.f.reading.X → Prop) : Warrant.Dossier where
  W := Unit
  X := p.f.reading.X
  exemplar := ()
  prior _ _ := False
  styled _ := False
  candidate := p.f.reading.jesus
  subject _ := p.f.reading.jesus
  written _ _ := False
  actual _ _ := False
  title := tag

abbrev inquiry (tag : p.f.reading.X → Prop) : Join.Inquiry where
  v := p.v
  d := journal p tag
  person := p.identify
  right := p.authority
  assent := p.answer

abbrev holder := p.a.holdsOffice p.f.poem.opposed
abbrev question := inquiry p (holder p)
def done := Canon.Sovereignty.desired (Join.old_case (question p))

def common := Ready p.v ∧ Join.align (question p) ∧ Join.reign (question p)
def terms (r : Route) (s : List Link) (t : List Commission.Test) :=
    holds p.f s ∧ accepts (useOf p.f r) p.a t

theorem identity (h : common p) : done p ↔ Commission.royal p.f p.a :=
  Join.price_check _ h.1 h.2.2 h.2.1

theorem receive (h : common p) (r : Route) (ok : terms p r (needs r) entries) :
    done p := by
  have enough := (Commission.exact r (needs r) entries).mpr ⟨fun _ h => h,fun _ h => h⟩
  exact (identity p h).mpr (enough _ _ ok.1 ok.2)

theorem another_meaning (h : common p) (ok : done p) :
    ∀ tag, title_rule p.f p.a tag → Join.result (inquiry p tag) := by
  intro tag meaning
  exact Join.complete _ h.1 h.2.2 h.2.1 (meaning _ ((identity p h).mp ok))

theorem free (h : common p) (y : Prop) :
    ∃ tag, (Join.result (inquiry p tag) ↔ y) :=
  ⟨fun _ => y,Join.price_check _ h.1 h.2.2 h.2.1⟩

theorem from_A0 (w : Canon.Existence.Frame Paper) (e : Canon.Existence.A0 w)
    (r : Route) (old : ∀ a, common (w.describe a))
    (ok : ∀ a, terms (w.describe a) r (needs r) entries) :
    Canon.Existence.actual done w :=
  ⟨e,receive _ (old e) r (ok e)⟩

theorem bill :
    1 + keys.length + 2 + left.length + entries.length = 131 ∧
    1 + keys.length + 2 + right.length + entries.length = 132 := by
  rw [counted]
  decide

/-- Witnesses for all partial selections. The 31 answers, two judges,
unaccepted confessions, reference map and jurisdiction stay fixed. -/
abbrev specimen (r : Route) (s : List Link) (t : List Commission.Test) : Paper where
  v := model bright True
  f := adverse s
  a := record (useOf (adverse s) r) t
  identify x := decide (x = J)
  authority x _ := x = J
  answer _ := False

theorem background (r : Route) (s : List Link) (t : List Commission.Test) :
    common (specimen r s t) :=
  ⟨Basis.Test.witness True,rfl,Join.right True⟩

theorem evidence (r : Route) (s : List Link) (t : List Commission.Test) :
    terms (specimen r s t) r s t :=
  ⟨permitted s,permitted_record _ _ (by cases r <;> simp [useOf,adverse])⟩

theorem payment (r : Route) (s : List Link) (t : List Commission.Test) :
    (∀ w, common w → terms w r s t → done w) ↔ needs r ⊆ s ∧ entries ⊆ t := by
  constructor
  · intro h
    have a := background r s t
    have b := (identity _ a).mp (h _ a (evidence r s t))
    obtain ⟨play,cost⟩ := record_price (useOf (adverse s) r) t b
    exact ⟨(fit_exact s r).mp play,cost⟩
  · rintro c w h ⟨u,v⟩
    exact (identity _ h).mpr ((Commission.exact r s t).mpr c _ _ u v)

theorem able (r : Route) :
    done (specimen r (needs r) entries) :=
  receive _ (background _ _ _) r (evidence _ _ _)

theorem avoiding_earlier_tests (r : Route) :
    ∃ w, common w ∧ terms w r (needs r) entries ∧ done w ∧
      ¬Canon.Sovereignty.read (Join.old_case (question w)) (.duty .sole) ∧
      ¬Warrant.claim (question w).d .caption ∧
      ¬(Join.old_case (question w)).reply w.v.a.first :=
  ⟨_,background r (needs r) entries,evidence r _ _,able r,Join.no_sole True,id,id⟩

end Basis.Office
