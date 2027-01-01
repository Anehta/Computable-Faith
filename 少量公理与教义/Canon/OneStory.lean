import Canon.Address

/-! One person type, one 'lord' predicate and the very same two persons
in the 31 projections and the new confession. No proof fields in Notes. -/
namespace Canon.OneStory
open Life (Account)
open Return (Complete)

structure Notes (m : Account) where
  Saying : Type
  a : Saying
  b : Saying
  about : Saying → m.a.P → Prop
  found : m.a.P
  brought : m.a.P
  calls : m.a.P → Prop
  christ : m.a.P → Prop
  reports : m.a.P → Prop
  abides : m.a.P → Prop
  gives : m.a.P → Prop
  david : m.a.P → Prop

def read {m : Account} (d : Notes m) : Crown.Story where
  v := ⟨⟨m.a.P,d.Saying,m.a.word,m.a.jesus,d.a,d.b,d.about,d.found,d.brought,
    d.calls,d.christ⟩,d.reports,d.abides,d.gives⟩
  david := d.david
  lord := m.a.lord

def Holds {m : Account} (d : Notes m) (ks : List Crown.Key) :=
  ∀ i ∈ ks, Crown.law (read d) i
def Recognize {m : Account} (d : Notes m) := d.christ m.a.jesus ∧ m.a.lord m.a.jesus

def affirm (m : Account) (p : Prop) : Notes m :=
  ⟨Unit,(),(),fun _ x => x = m.a.jesus,m.a.jesus,m.a.jesus,
    (· = m.a.jesus),(· = m.a.jesus),(· = m.a.jesus),(· = m.a.jesus),
    (· = m.a.jesus),fun x => p ∧ x = m.a.jesus⟩

theorem report {m : Account} (eq : m.a.word = m.a.jesus) (p : Prop) :
    ∀ c, Sign.law (read (affirm m p)).v c := by
  intro c
  cases c with
  | reading r =>
    cases r with
    | first => exact eq
    | one => exact fun _ _ h k => h.trans k.symm
    | reliable => exact fun _ h => h
    | _ => rfl
  | sign t =>
    cases t with
    | report => rfl
    | accurate => exact fun _ => id
    | criterion => exact fun _ => id
    | sole => exact fun _ _ h k => h.trans k.symm
    | promise => exact ⟨_,rfl,rfl⟩

theorem all {m : Account} (eq : m.a.word = m.a.jesus) (given : m.a.lord m.a.jesus)
    (ks : List Crown.Key) : Holds (affirm m True) ks := by
  intro i _
  cases i with
  | reading => exact fun _ t => ⟨trivial,t⟩
  | valid => exact fun _ h => Eq.mpr (congrArg m.a.lord h.2) given
  | witness c => exact report eq _ c

/-- A complete old account can still falsify either of the two extra
steps between messianic identification and lordship. -/
theorem titles (ks : List Crown.Key)
    (h : ∀ m, Complete m → ∀ d : Notes m, Holds d ks → Recognize d) :
    Crown.paired ⊆ ks := by
  obtain ⟨m,allM,no,_⟩ := Address.choices False False
  have same := (allM (.item .t05)).1.symm
  have wrong (p : Prop) (k : Holds (affirm m p) ks) :=
    no.mp (h m allM _ k).2
  have r : Crown.Key.reading ∈ ks := by
    apply Classical.byContradiction
    intro miss
    apply wrong False
    intro i hi
    cases i with
    | witness c => exact report same _ c
    | reading => contradiction
    | valid => exact fun _ b => b.1.elim
  have t : Crown.Key.valid ∈ ks := by
    apply Classical.byContradiction
    intro miss
    apply wrong True
    intro i hi
    cases i with
    | witness c => exact report same _ c
    | reading => exact fun _ b => ⟨trivial,b⟩
    | valid => contradiction
  simp [Crown.paired,List.cons_subset,r,t]

def image {X Y : Type} (f : X → Y) (P : X → Prop) (y : Y) := ∃ x, f x = y ∧ P x

def extend (m : Account) (v : Sign.Scene) (f : v.m.Person → m.a.P) : Notes m :=
  ⟨v.m.Saying,v.m.former15,v.m.former30,fun u => image f (v.m.about u),
    f v.m.found,f v.m.presented,image f v.m.callsMessiah,image f v.m.messiah,
    image f v.reports,image f v.abides,image f v.gives,fun _ => True⟩

theorem copy (m : Account) (v : Sign.Scene) (f : v.m.Person → m.a.P)
    (e : f v.m.word = m.a.word) (j : f v.m.jesus = m.a.jesus)
    (c : Sign.Choice) (h : Sign.law v c) :
    Sign.law (read (extend m v f)).v c := by
  cases c with
  | reading k =>
    cases k with
    | first => exact ⟨_,e,h⟩
    | second => exact ⟨_,j,h⟩
    | same => exact h
    | one =>
      rintro _ _ ⟨p,rfl,a⟩ ⟨q,rfl,b⟩
      exact congrArg f (h _ _ a b)
    | title => exact ⟨_,rfl,h⟩
    | introduce => exact congrArg f h
    | encounter => exact (congrArg f h).trans j
    | reliable =>
      rintro _ ⟨p,rfl,a⟩
      exact ⟨_,rfl,h p a⟩
  | sign t =>
    cases t with
    | report => exact ⟨_,j,h⟩
    | accurate =>
      rintro _ ⟨p,rfl,a⟩
      exact ⟨_,rfl,h p a⟩
    | criterion =>
      rintro _ ⟨p,rfl,a⟩
      exact ⟨_,rfl,h p a⟩
    | sole =>
      rintro _ _ ⟨p,rfl,a⟩ ⟨q,rfl,b⟩
      exact congrArg f (h _ _ a b)
    | promise =>
      obtain ⟨p,g,b⟩ := h
      exact ⟨f p,⟨p,rfl,g⟩,⟨p,rfl,b⟩⟩

theorem routes (ks : List Crown.Key) :
    (∀ m, Complete m → ∀ d : Notes m, Holds d ks → Recognize d) ↔
    Crown.six ⊆ ks ∨ Crown.seven ⊆ ks := by
  constructor
  · intro h
    have p := titles ks h
    have route : Enough Sign.law Sign.christ (Crown.text ks) := by
      intro v sat
      apply Classical.byContradiction
      intro no
      let m := Address.change Menu.origin True
      have ready : Complete m := Address.unchanged _ Menu.all_ok _
      have eq : m.a.jesus = m.a.word := (ready (.item .t05)).1
      have apart : m.a.father ≠ m.a.jesus := (ready (.item .t08)).1.1
      let f (i : v.m.Person) : m.a.P := by
        classical
        exact if v.m.messiah i then m.a.father else m.a.jesus
      have j : f v.m.jesus = m.a.jesus := by
        change ¬ v.m.messiah v.m.jesus at no
        simp [f,no]
      -- The older items supply identity. Make the two references agree.
      let y : Sign.Scene :=
        { v with m := {v.m with word := v.m.jesus,former15 := v.m.former30, about := fun _ q => q = v.m.jesus} }
      have body (c) (hc : c ∈ Crown.text ks) : Sign.law y c := by
        have orig := sat c hc
        cases c with
        | reading k =>
          cases k with
          | first | second | same => rfl
          | one => exact fun _ _ a b => a.trans b.symm
          | _ => exact orig
        | sign t => cases t <;> exact orig
      have accepted : Holds (extend m y f) ks := by
        intro i hi
        cases i with
        | reading => exact fun _ _ => trivial
        | valid => exact fun _ _ => Or.inr trivial
        | witness c => exact copy m y f (j.trans eq) j c (body c ((Crown.inText _ _).mpr hi))
      obtain ⟨q,get,yes⟩ := (h _ ready _ accepted).1
      exact apart ((show f q = m.a.father by simp [f,show v.m.messiah q from yes]).symm.trans get)
    apply (Crown.routes ks).mp
    intro s a
    have c := route s.v (fun i hi => a _ ((Crown.inText _ _).mp hi))
    exact ⟨c,a .valid (p (by decide)) _ (a .reading (p (by decide)) _ c)⟩
  · exact fun options _ _ d ok => (Crown.routes ks).mpr options (read d) ok

end Canon.OneStory
