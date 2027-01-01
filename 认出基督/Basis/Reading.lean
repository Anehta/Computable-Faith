import Basis.Letters

/-!
A reader being assigned the part of a king in a later use of a line
does not identify him with an earlier historical monarch. Role and
referent are different types. A citation can borrow words only, in
which case its address can be none.
-/
namespace Basis.Reading
open Letters

structure Poem where
  R : Type
  opposed : R
  installed : R
  addressed : R

structure Use (R X : Type) where
  part : Option R
  person : X

structure Application (R : Type) where
  X : Type
  jesus : X
  acts : Use R X
  heb : Use R X
  son : X

structure File where
  poem : Poem
  reading : Application poem.R

inductive Link where
  | king | decree | actsSource | actsPerson | hebSource | hebSon | sonName
  deriving Repr, DecidableEq

def connection (f : File) : Link → Prop
  | .king => f.poem.opposed = f.poem.installed
  | .decree => f.poem.installed = f.poem.addressed
  | .actsSource => f.reading.acts.part = some f.poem.addressed
  | .actsPerson => f.reading.acts.person = f.reading.jesus
  | .hebSource => f.reading.heb.part = some f.poem.addressed
  | .hebSon => f.reading.heb.person = f.reading.son
  | .sonName => f.reading.son = f.reading.jesus

/-- A later use assigns an addressed part to a person. No assumption
that all attributes of the original king transfer to that person. -/
def plays {R X} (u : Use R X) (r : R) (x : X) := u.part = some r ∧ u.person = x

def acts (f : File) :=
  priorWords = true ∧ actsWords = true ∧
  plays f.reading.acts f.poem.opposed f.reading.jesus
def hebrews (f : File) :=
  priorWords = true ∧ hebWords = true ∧
  plays f.reading.heb f.poem.opposed f.reading.jesus

def shared : List Link := [.king,.decree]
def left : List Link := shared ++ [.actsSource,.actsPerson]
def right : List Link := shared ++ [.hebSource,.hebSon,.sonName]
def all : List Link := left ++ [.hebSource,.hebSon,.sonName]
def holds (f : File) (xs : List Link) := ∀ i ∈ xs, connection f i

theorem number : left.length = 4 ∧ right.length = 5 ∧ all.length = 7 ∧
    all.Nodup ∧ ∀ i, i ∈ all := by
  refine ⟨rfl,rfl,rfl,by decide,?_⟩
  intro i
  cases i <;> decide

/-- No type of later people and no name occurs in this lemma. -/
theorem poem_only (s : Poem) (same : s.opposed = s.installed)
    (says : s.installed = s.addressed) :
    priorWords = true ∧ s.opposed = s.addressed :=
  ⟨earlier,same.trans says⟩

/-- No title predicate and no information about the earlier king
occurs in this lemma. -/
theorem acts_only {R : Type} (u : Application R) (r : R)
    (src : u.acts.part = some r) (receiver : u.acts.person = u.jesus) :
    actsWords = true ∧ plays u.acts r u.jesus :=
  ⟨laterActs,src,receiver⟩

theorem heb_only {R : Type} (u : Application R) (r : R)
    (src : u.heb.part = some r) (son : u.heb.person = u.son) (name : u.son = u.jesus) :
    hebWords = true ∧ plays u.heb r u.jesus :=
  ⟨laterHebrews,src,son.trans name⟩

theorem exchange {R X : Type} {x : X} {u : Use R X} {a b : R} (h : a = b)
    (l : plays u b x) : plays u a x := h.symm ▸ l

variable {f : File}

theorem in_acts (h : holds f left) : acts f := by
  obtain ⟨a,e⟩ := poem_only f.poem (h .king (by decide)) (h .decree (by decide))
  obtain ⟨b,u⟩ := acts_only f.reading f.poem.addressed
    (h .actsSource (by decide)) (h .actsPerson (by decide))
  exact ⟨a,b,exchange e u⟩

theorem in_hebrews (h : holds f right) : hebrews f := by
  obtain ⟨a,e⟩ := poem_only f.poem (h .king (by decide)) (h .decree (by decide))
  obtain ⟨b,u⟩ := heb_only f.reading f.poem.addressed (h .hebSource (by decide))
     (h .hebSon (by decide)) (h .sonName (by decide))
  exact ⟨a,b,exchange e u⟩

theorem both (h : holds f all) : acts f ∧ hebrews f :=
  ⟨in_acts (fun i _ => h i (number.2.2.2.2 i)),
   in_hebrews (fun i _ => h i (number.2.2.2.2 i))⟩

theorem same_attribution {r : File} (h : holds r all) (q : r.reading.X → Prop) :
    (acts r ∧ hebrews r) ∧ (q r.reading.jesus ↔ q r.reading.acts.person) := by
  have e : r.reading.acts.person = r.reading.jesus := h .actsPerson (by decide)
  exact ⟨both h,e ▸ Iff.rfl⟩

/-- Reverse the small chain to measure equivalence relative to fixed
context. A semantic equivalence with all the other links fixed is not
a historical argument that either source borrowed from the other. -/
theorem at_fixed_context (h : holds f [.king,.decree,.actsSource]) :
    acts f ↔ connection f .actsPerson := by
  constructor
  · exact fun a => a.2.2.2
  · intro a
    apply in_acts
    intro k m
    have flag : k ∈ [Link.king,.decree,.actsSource] ∨ k = .actsPerson := by
      cases k <;> simp_all [left,shared]
    exact flag.elim (h k) (fun eq => eq.symm ▸ a)

end Basis.Reading
