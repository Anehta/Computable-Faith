import Canon.Catalogue

/-! A semantic independence check. Fix facts, text answers, judgments,
roles, reports, dominion and all titles of lordship. Then the extension of
"Christ" may be chosen *arbitrarily* when four explicit links are omitted.
This is a pair of mathematical witnesses, not a historical claim. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

def andrew : Crown.Key := .witness (.reading .reliable)
def sign : Crown.Key := .witness (.sign .promise)
def Trust (r : Pack) :=
  andrew ∈ r.1 ∨ sign ∈ r.1 ∨ SelfReport.Key.correct ∈ r.2.1 ∨ Key.anointed ∈ r.2.2

def vary (m : Account) (who : m.a.P → Prop) : Notes m :=
  {OneStory.affirm m True with christ := who, david := fun _ => True}

def Fixed (m : Account) := m.a.word = m.a.jesus ∧ (∀ p, m.a.lord p) ∧
  (∃ i, liveOrDead m i) ∧ ∀ p i, m.a.judges p i ↔ p = m.a.jesus

variable {m : Account}

theorem witnesses (fixed : Fixed m) (who : m.a.P → Prop) (k : Crown.Key) :
    Crown.law (OneStory.read (vary m who)) k ↔
      (k = andrew ∨ k = sign → who m.a.jesus) := by
  constructor
  · rintro h (rfl|rfl)
    · exact h _ rfl
    · obtain ⟨p,a,e⟩ := h
      have g : p = m.a.jesus := e
      exact g ▸ (show who p from a)
  intro z
  cases k with
  | reading => exact fun _ _ => trivial
  | valid => exact fun _ _ => fixed.2.1 _
  | witness k =>
    cases k with
    | reading i =>
      cases i with
      | first => exact fixed.1
      | one => exact fun _ _ h g => h.trans g.symm
      | reliable =>
        intro p eq
        have e : p = m.a.jesus := eq
        exact e.symm ▸ z (Or.inl rfl)
      | _ => rfl
    | sign t =>
      cases t with
      | report => rfl
      | accurate | criterion => exact fun _ => id
      | sole => exact fun _ _ h g => h.trans g.symm
      | promise => exact ⟨_,z (Or.inr rfl),rfl⟩

theorem speech (fixed : Fixed m) (who : m.a.P → Prop) (k : SelfReport.Key) :
    SelfReport.law (SelfReport.truth (vary m who)) published k ↔
      (k = .correct → who m.a.jesus) := by
  constructor
  · rintro h rfl
    exact h .christ trivial
  intro h
  cases k with
  | first | second => trivial
  | transmitted | sincere => exact fun _ x => x
  | correct =>
    intro t _
    cases t with
    | christ => exact h rfl
    | lord => exact fixed.2.1 _

theorem commission (fixed : Fixed m) (who : m.a.P → Prop) (s : m.a.I → Prop)
    (k : Key) (sub : k ∈ Court.further) :
    Court.claim (Court.read (vary m who) (universal m) (universal m) s) m.a.first k ↔
      (k = .anointed → who m.a.jesus) := by
  obtain ⟨i,p⟩ := fixed.2.2.1
  have iff := fixed.2.2.2
  constructor
  · rintro h rfl
    obtain ⟨q,u,j⟩ := h
    exact ((iff q i).mp (j i p)) ▸ (show who q from u)
  intro g
  cases k with
  | called | included => contradiction
  | anointed => exact ⟨_,g rfl,fun j _ => (iff _ j).mpr rfl⟩
  | sole => exact fun x y a b => ((iff x i).mp (a i p)).trans ((iff y i).mp (b i p)).symm
  | purpose => exact fun _ _ _ _ => trivial
  | realized => exact fun _ _ _ => trivial
  | title => exact fun _ _ _ => fixed.2.1 _

theorem toggle (fixed : Fixed m) (who : m.a.P → Prop) (b : Policy) (r : Pack)
    (s : m.a.I → Prop) (ok : legal r) :
    Bundle b r m (vary m who) published (universal m) (universal m) s ↔
      (Trust r → who m.a.jesus) := by
  constructor
  · rintro h (a|x|z|u)
    · exact (witnesses fixed who _).mp (h.1 _ a) (Or.inl rfl)
    · exact (witnesses fixed who _).mp (h.1 _ x) (Or.inr rfl)
    · exact (speech fixed who _).mp (h.2.1 _ z) rfl
    · exact (commission fixed who _ _ (ok u)).mp (h.2.2.1 _ u) rfl
  intro h
  refine ⟨?_,?_,?_,wideRules _ _⟩
  · intro k mem
    apply (witnesses fixed who k).mpr
    rintro (rfl|rfl)
    · exact h (Or.inl mem)
    · exact h (Or.inr (Or.inl mem))
  · intro k mem
    apply (speech fixed who k).mpr
    rintro rfl
    exact h (Or.inr (Or.inr (Or.inl mem)))
  · intro k mem
    apply (commission fixed who _ _ (ok mem)).mpr
    rintro rfl
    exact h (Or.inr (Or.inr (Or.inr mem)))

theorem fixedCase (m : Account) (all : Return.Complete m) : Fixed (clear m True) := by
  obtain ⟨i,_,_,dead,_⟩ := (all (.item .t20)).2
  exact ⟨(all (.item .t05)).1.symm,fun _ => trivial,⟨i,Or.inr dead⟩,fun _ _ => Iff.rfl⟩

theorem freeIdentity (w : Answers) (ok : Canon.Profiles.Fill w) (y : Dual.Row)
    (p : Detail.Pattern) (can : Detail.Possible p) :
    ∃ m v, AcceptsBoth Menu.candidates y m v ∧ Named w v ∧
      Return.Complete m ∧ Detail.Fits m.a p ∧ Fixed m ∧
      ∀ (who : m.a.P → Prop) b r (s : m.a.I → Prop), legal r →
        (Bundle b r m (vary m who) published (universal m) (universal m) s ↔
          (Trust r → who m.a.jesus)) := by
  obtain ⟨u,h,g⟩ := (Detail.exactJoint p w ok y).mpr can
  obtain ⟨all,v,pair,n,_⟩ := h
  have yes : Return.Complete (clear u True) := fun k => keep _ (all k)
  refine ⟨clear u True,v,⟨fun k _ => yes k,pair.2⟩,n,yes,?_,fixedCase _ all,
    fun who b r s => toggle (fixedCase _ all) who b r s⟩
  intro k
  have eq := g k
  cases k <;> exact eq

theorem unavoidable (p : Plan) (ok : covers p) : Trust p.r := by
  apply Classical.byContradiction
  intro no
  let m := clear Menu.origin True
  let who : m.a.P → Prop := fun _ => False
  have ready := (toggle (fixedCase _ Menu.all_ok) who p.mode p.r (fun _ => False) ok.1).mpr
    (fun h => (no h).elim)
  exact (ok.2 m (fun k _ => keep k (Menu.all_ok k)) _ _ _ _ _ ready).2.1.1

theorem sharedOnly :
    ∃ m, Return.Complete m ∧ Fixed m ∧ ∃ z : Right m, Same m z ∧ ¬ Personal m z := by
  let m := clear Menu.origin True
  have f := fixedCase _ Menu.all_ok
  obtain ⟨i,h⟩ := f.2.2.1
  exact ⟨m,fun k => keep k (Menu.all_ok k),f,fun _ _ => False,fun _ _ _ _ _ => id,fun g => g i h⟩

theorem noReverse :
    ∃ m, Return.Complete m ∧ Fixed m ∧ ∃ z : Right m, Personal m z ∧ ¬ Same m z := by
  let m := clear Menu.origin True
  have f := fixedCase _ Menu.all_ok
  have all : Return.Complete m := fun k => keep k (Menu.all_ok k)
  have tr := all (.item .t08)
  obtain ⟨i,h⟩ := f.2.2.1
  exact ⟨m,all,f,fun p _ => p = m.a.jesus,fun _ _ => rfl,fun g =>
    tr.1.1 (g m.a.jesus m.a.father (tr.2.2.1 _) i h rfl)⟩

end Canon.Sovereignty
