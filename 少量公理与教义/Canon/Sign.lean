import Canon.Reference

/-! An alternative to taking Andrew's recognition as truthful. Keep
the reported sign, its occurrence, the rule and the exclusive role
separate. The link between the role and Messiah is *not* treated as an
uncontroversial quotation. -/
namespace Canon.Sign
open Reference (Record Key)

structure Scene where
  m : Record
  reports : m.Person → Prop
  abides : m.Person → Prop
  gives : m.Person → Prop

inductive Test where
  | report | accurate | criterion | sole | promise
  deriving Repr, DecidableEq

inductive Choice where
  | reading (k : Key)
  | sign (t : Test)
  deriving Repr, DecidableEq

def law (v : Scene) : Choice → Prop
  | .reading k => Reference.law v.m k
  | .sign .report => v.reports v.m.jesus
  | .sign .accurate => ∀ p, v.reports p → v.abides p
  | .sign .criterion => ∀ p, v.abides p → v.gives p
  | .sign .sole => ∀ p q, v.gives p → v.gives q → p = q
  | .sign .promise => ∃ p, v.m.messiah p ∧ v.gives p

def names := Reference.four.map Choice.reading
def andrew : List Choice := [.reading .title,.reading .introduce,.reading .encounter,.reading .reliable]
def john : List Choice :=
  [.sign .report,.sign .accurate,.sign .criterion,.sign .sole,.sign .promise]
def list := names ++ andrew ++ john
def christ (v : Scene) := v.m.messiah v.m.jesus
def word (v : Scene) := v.m.messiah v.m.word

theorem inventory : list.Nodup ∧ list.length = 13 ∧ ∀ i, i ∈ list := by
  refine ⟨by decide,rfl,?_⟩
  intro i
  cases i with
  | reading k => cases k <;> decide
  | sign t => cases t <;> decide

theorem fromAndrew : Enough law christ andrew := by
  intro v a
  exact a (.reading .reliable) (by decide) _
    (Reference.calls v.m (a (.reading .title) (by decide)) (a (.reading .introduce) (by decide))
      (a (.reading .encounter) (by decide)))

theorem baptizes (v : Scene) (r : law v (.sign .report)) (h : law v (.sign .accurate))
    (g : law v (.sign .criterion)) : v.gives v.m.jesus := g _ (h _ r)

theorem exactPrice (v : Scene) (yes : v.gives v.m.jesus) (one : law v (.sign .sole)) :
    law v (.sign .promise) ↔ christ v := by
  constructor
  · rintro ⟨p,h,g⟩
    exact Eq.mp (congrArg v.m.messiah (one p _ g yes)) h
  · exact fun h => ⟨_,h,yes⟩

theorem fromJohn : Enough law christ john := by
  intro v a
  have yes := baptizes v (a _ (by decide)) (a _ (by decide)) (a _ (by decide))
  exact (exactPrice v yes (a _ (by decide))).mp (a _ (by decide))

def call (k : Key) (p : Bool) :=
  k ≠ .title ∧ p = decide (k = .introduce ∨ k = .encounter)
def sign (s : Test) (p : Bool) := p = false ∧ s ≠ .report
def happened (s : Test) (p : Bool) := sign s p ∧ s ≠ .accurate
def role (s : Test) (p : Bool) :=
  (p = true ∧ s ≠ .promise) ∨ (p = false ∧ (s = .sole ∨ s = .promise))

def failure (k : Key) (s : Test) : Scene where
  m := { Reference.loss k with word := false, messiah := (· = true), callsMessiah := call k }
  reports := sign s
  abides := happened s
  gives := role s

theorem broken (k : Key) (s : Test) (mk : Choice.reading k ∈ andrew)
    (c : Choice) (a : c ≠ .reading k) (b : c ≠ .sign s) : law (failure k s) c := by
  cases c with
  | reading i =>
    have out : i ≠ k := fun h => a (congrArg _ h)
    cases i with
    | first =>
      have no : k ∉ Reference.four := by cases k <;> first | contradiction | decide
      exact Or.inl ⟨rfl,(decide_eq_false no).symm,Ne.symm out⟩
    | reliable =>
      intro p v
      rcases v with ⟨ne,e⟩
      cases k <;> first | contradiction | exact e
    | _ => exact Reference.except k _ out
  | sign t =>
    have out : t ≠ s := fun h => b (congrArg _ h)
    cases t with
    | report => exact ⟨rfl,Ne.symm out⟩
    | accurate => exact fun _ h => ⟨h,Ne.symm out⟩
    | criterion =>
      rintro p ⟨⟨e,r⟩,h⟩
      exact Or.inr ⟨e,by cases s <;> first | contradiction | decide⟩
    | sole =>
      intro p q
      change Bool at p q
      change role s p → role s q → p = q
      cases s <;> cases p <;> cases q <;> simp [role] at out ⊢
    | promise => exact ⟨true,rfl,Or.inl ⟨rfl,Ne.symm out⟩⟩

theorem neither (k : Key) (s : Test) :
    ¬ christ (failure k s) ∧ ¬ word (failure k s) :=
  ⟨Bool.false_ne_true,Bool.false_ne_true⟩

/-- Even accepting all nine role and confession claims, breaking one of
the four references can still separate the Word from the title. -/
def missed (k : Key) : Scene :=
  ⟨{ Reference.loss k with messiah := (· = false) },(· = false),(· = false),(· = false)⟩

theorem almost (k : Key) (mk : k ∈ Reference.four) :
    ¬ word (missed k) ∧ ∀ i, i ≠ .reading k → law (missed k) i := by
  refine ⟨Reference.mistaken k mk,?_⟩
  intro i ne
  cases i with
  | reading i =>
    cases i with
    | reliable =>
      intro p h
      cases k <;> first | contradiction | exact h.2
    | _ => exact Reference.except k _ (fun h => ne (congrArg _ h))
  | sign t =>
    cases t with
    | report => rfl
    | accurate => exact fun _ h => h
    | criterion => exact fun _ h => h
    | sole => exact fun _ _ h g => h.trans g.symm
    | promise => exact ⟨false,rfl,rfl⟩

theorem routes (xs : List Choice) :
    Enough law christ xs ↔ andrew ⊆ xs ∨ john ⊆ xs := by
  constructor
  · intro ok
    apply Classical.byContradiction
    intro n
    have missedA : ∃ k, Choice.reading k ∈ andrew ∧ Choice.reading k ∉ xs := by
      apply Classical.byContradiction
      intro h
      apply n;left
      intro i m
      cases i with
      | sign => contradiction
      | reading i => exact Classical.byContradiction fun bad => h ⟨i,m,bad⟩
    have missedB : ∃ s, Choice.sign s ∉ xs := by
      apply Classical.byContradiction
      intro h
      apply n;right
      intro i m
      cases i with
      | reading => contradiction
      | sign i => exact Classical.byContradiction fun bad => h ⟨i,bad⟩
    obtain ⟨k,m,a⟩ := missedA
    obtain ⟨s,b⟩ := missedB
    exact (neither k s).1 (ok _ fun i hi =>
      broken k s m i (fun e => a (e ▸ hi)) (fun e => b (e ▸ hi)))
  · intro paths v a
    exact paths.elim (fun p => fromAndrew v fun _ m => a _ (p m))
      (fun p => fromJohn v fun _ m => a _ (p m))

theorem allNames (xs : List Choice) :
    Enough law word xs ↔ names ⊆ xs ∧ (andrew ⊆ xs ∨ john ⊆ xs) := by
  constructor
  · intro ok
    have inc : names ⊆ xs := by
      intro i m
      obtain ⟨k,mk,rfl⟩ := List.mem_map.mp m
      exact Classical.byContradiction fun outside => (almost k mk).1
        (ok _ fun j h => (almost k mk).2 j fun e => outside (e ▸ h))
    refine ⟨inc,(routes xs).mp ?_⟩
    intro v a
    have e : v.m.word = v.m.jesus := Reference.identified v.m
      (fun _ h => a _ (inc (List.mem_map_of_mem _ h)))
    exact Eq.mp (congrArg v.m.messiah e) (ok v a)
  · rintro ⟨inc,way⟩ v a
    have e : v.m.word = v.m.jesus := Reference.identified v.m
      (fun _ h => a _ (inc (List.mem_map_of_mem _ h)))
    exact Eq.mpr (congrArg v.m.messiah e) ((routes xs).mpr way v a)

end Canon.Sign
