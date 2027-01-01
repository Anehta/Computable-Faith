import Canon.Staged

/-! Seven further checks of wording in five original projections.
All predicates below use the old vocabulary itself. No reinterpretation
of the original files. A tick is a finer relative order, not the day number. -/
namespace Canon.Detail
open Free (Data)
open Life (Account)
open Return (Complete)

inductive Key where
  | child | order | cross | burial | later | words | welcome
  deriving DecidableEq, Repr

def needed : List Key := [.child,.order,.cross,.burial,.later,.welcome]
def allKeys := Key.words :: needed

def test (a : Data) : Key → Prop
  | .child => a.conceived = a.delivered
  | .order => a.tick a.order < a.tick a.cross
  | .cross => a.tick a.cross < a.tick a.expiry
  | .burial => a.tick a.expiry < a.tick a.grave
  | .later => a.ascent < a.coming
  | .words => ∀ text, a.behind a.spirit text
  | .welcome => ∃ i, a.welcomed i

def stronger (a : Data) :=
  (a.conceived = a.delivered ∧ a.named a.delivered = some a.jesus) ∧
  (a.tick a.order < a.tick a.cross ∧ a.tick a.cross < a.tick a.expiry ∧
      a.tick a.expiry < a.tick a.grave) ∧
  a.ascent < a.coming ∧
  ∃ i, a.welcomed i ∧ ∀ t, a.beginning ≤ t → a.Future i t

theorem recover (a : Data) (old : a.Full) :
    stronger a ↔ ∀ k ∈ needed, test a k := by
  constructor
  · rintro ⟨⟨e,_⟩,⟨o,c,b⟩,l,i,g,_⟩ k hk
    cases k with
    | child => exact e
    | order => exact o
    | cross => exact c
    | burial => exact b
    | later => exact l
    | welcome => exact ⟨i,g⟩
    | words => contradiction
  · intro h
    have same : a.conceived = a.delivered := h .child (by decide)
    obtain ⟨i,g⟩ := h .welcome (by decide)
    refine ⟨⟨same,?_⟩,⟨h .order (by decide),h .cross (by decide),
      h .burial (by decide)⟩,h .later (by decide),i,g,(old .t31).2.1 i g⟩
    rw [← same,(old .t05).1]
    exact (old .t12).2.2.2.2

abbrev Pattern := Key → Bool
def Possible (p : Pattern) :=
  (p .order = true ∨ p .cross = true) ∧ (p .cross = true ∨ p .burial = true)

def Fits (a : Data) (p : Pattern) := ∀ k, test a k ↔ p k = true

theorem restrict {a : Data} {p : Pattern} (t : a.goal .t15) (z : Fits a p) :
    Possible p := by
  rw [Possible,← z,← z,← z]
  obtain ⟨u,v,_⟩ := t.2.2
  simp only [test]
  omega

inductive Moment where
  | order | cross | expiry | grave
  deriving DecidableEq

inductive Passage where
  | first | middle | last
  deriving DecidableEq

def tick (p : Pattern) : Moment → Nat
  | .order => 1
  | .cross => if p .order then 2 else 1
  | .expiry => if p .cross then 3 else 2
  | .grave => if p .burial then 4 else 3

def change (a : Data) (p : Pattern) : Data :=
  { a with
    Child := Bool
    mother := fun _ => a.mary
    named := fun x => if x then some a.word else none
    source := fun _ => a.spirit
    beforeUnion := fun _ => True
    virgin := fun w _ => w = a.mary
    conceived := true
    delivered := p .child
    Ref := Moment
    who := fun _ => some a.word
    tick := tick p
    order := .order
    cross := .cross
    expiry := .expiry
    grave := .grave
    pilate := (· = .order)
    crucified := (· = .cross)
    deadAt := (· = .expiry)
    buried := (· = .grave)
    forSins := (· = .expiry)
    ascent := 5
    coming := if p .later then 6 else 5
    ascends := fun q t => q = a.jesus ∧ t = 5
    seat := fun q t => q = a.jesus ∧ t = 5
    appears := fun q t => q = a.jesus ∧ t = (if p .later then 6 else 5)
    throne := fun _ => some a.jesus
    Text := Passage
    firstWord := .first
    lastWord := .last
    speaks := fun q _ => q = a.prophet
    behind := fun q t => q = a.spirit ∧ (t ≠ .middle ∨ p .words = true)
    beginning := 7
    welcomed := fun _ => p .welcome = true
    alive := fun _ t => 7 ≤ t
    home := fun _ t => 7 ≤ t
    tears := fun _ t => t < 7
    perishes := fun _ t => t < 7 }

theorem fitsChange (a : Data) (p : Pattern) (h : Possible p) : Fits (change a p) p := by
  intro k
  cases k with
  | child => exact eq_comm
  | order =>
    change 1 < (if p .order then 2 else 1) ↔ _
    cases p .order <;> decide
  | cross =>
    change (if p .order then 2 else 1) < (if p .cross then 3 else 2) ↔ _
    simp only [Possible] at h
    split <;> split <;> simp_all
  | burial =>
    change (if p .cross then 3 else 2) < (if p .burial then 4 else 3) ↔ _
    simp only [Possible] at h
    split <;> split <;> simp_all
  | later =>
    change 5 < (if p .later then 6 else 5) ↔ _
    cases p .later <;> decide
  | words => exact ⟨fun f => ((f .middle).2).resolve_left (fun bad => bad rfl),
      fun y _ => ⟨rfl,Or.inr y⟩⟩
  | welcome => exact ⟨fun x => x.elim fun _ y => y,fun y => ⟨a.first,y⟩⟩

def modify (m : Account) (p : Pattern) : Account := ⟨change m.a p,m.readers,m.bound⟩

theorem fifteen (a : Data) (p : Pattern) (h : a.goal .t15) :
    (change a p).goal .t15 := by
  have story : (change a p).Story a.word :=
    ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩,rfl,rfl⟩
  refine ⟨story,⟨_,story,?_⟩,?_,?_,?_,h.2.2.2.2.2⟩
  · intro q s
    exact (Option.some.inj s.1.2).symm
  · change 1 < if p .cross then 3 else 2
    split <;> decide
  · change (if p .order then 2 else 1) < (if p .burial then 4 else 3)
    split <;> split <;> decide
  · change 1 < if p .burial then 4 else 3
    split <;> decide

theorem holds (m : Account) (p : Pattern) (h : Complete m) : Complete (modify m p) := by
  intro k
  cases k with
  | creation w => have u := h (.creation w);cases w <;> exact u
  | life l => have u := h (.life l);cases l <;> exact u
  | start => exact h .start
  | link => exact h .link
  | item t =>
    have u := h (.item t)
    cases t <;> try exact u
    case t12 => exact ⟨rfl,rfl,trivial,rfl,rfl⟩
    case t15 => exact fifteen _ _ u
    case t16 =>
      obtain ⟨_,rfl,_,_,_,_,heals,other⟩ := u
      exact ⟨m.a.word,rfl,rfl,rfl,rfl,rfl,heals,other⟩
    case t19 => exact ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,rfl,rfl,rfl⟩
    case t21 => exact fun _ _ => rfl
    case t26 => exact ⟨rfl,u.2.1,⟨rfl,Or.inl (by decide : Passage.first ≠ .middle)⟩,
      rfl,Or.inl (by decide : Passage.last ≠ .middle)⟩
    case t31 =>
      refine ⟨?_,fun _ _ _ lt => ⟨lt,lt,Nat.not_lt.mpr lt,Nat.not_lt.mpr lt⟩,m.a.first,
        fun _ lt => lt⟩
      change (if p .later then 6 else 5) ≤ 7
      split <;> decide

end Canon.Detail
