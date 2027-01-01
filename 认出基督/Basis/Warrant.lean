import Std

/-!
The first proof needs no book from the project. No projected case asserts
that the reported facts are true. X may include anyone, not just the three
persons of the creedal model. W indexes descriptions, not actual incumbents.

Crown means a Davidic commission over Israel. Spirit means empowerment,
court a mandate of judgment. No statement about completing the commission
or redistributing the land belongs to this choice of vocabulary.
-/
namespace Basis.Warrant

inductive Axis where
  | crown | spirit | court
  deriving DecidableEq, Repr, Inhabited

def axes : List Axis := [.crown,.spirit,.court]
abbrev Face := Axis → Prop

structure Dossier where
  W : Type
  X : Type
  exemplar : W
  prior : W → Face
  styled : W → Prop
  candidate : X
  subject : Axis → X
  written : X → Face
  actual : X → Face
  title : X → Prop

inductive Key where
  | prior (i : Axis)
  | caption
  | record (i : Axis)
  | same (i : Axis)
  | warrant (i : Axis)
  | transfer
  deriving DecidableEq, Repr, Inhabited

def fit (a b : Face) := ∀ i, a i ↔ b i

/-- The vocabulary is reusable, across any two indexed collections.
No witness for an actual bearer of the title is required. -/
def policy (d : Dossier) (f : d.X → Face) (tag : d.X → Prop) :=
  ∀ w x, d.styled w → fit (d.prior w) (f x) → tag x

def supports (d : Dossier) (f : d.X → Face) (x : d.X) :=
  ∃ w, d.styled w ∧ fit (d.prior w) (f x)

def claim (d : Dossier) : Key → Prop
  | .prior i => d.prior d.exemplar i
  | .caption => d.styled d.exemplar
  | .record i => d.written (d.subject i) i
  | .same i => d.subject i = d.candidate
  | .warrant i => d.written (d.subject i) i → d.actual (d.subject i) i
  | .transfer => policy d d.actual d.title

def all : List Key := [.prior .crown,.prior .spirit,.prior .court,.caption,
  .record .crown,.record .spirit,.record .court,.same .crown,.same .spirit,.same .court,
  .warrant .crown,.warrant .spirit,.warrant .court,.transfer]

def take (d : Dossier) (ks : List Key) := ∀ k ∈ ks, claim d k
def used (d : Dossier) := ∀ k, claim d k
def panel (d : Dossier) := ∀ i, claim d (.record i) ∧ claim d (.same i)
def charter (d : Dossier) := claim d .caption ∧ ∀ i, claim d (.prior i)
def credit (d : Dossier) := ∀ i, claim d (.warrant i)

theorem list_exact : all.Nodup ∧ all.length = 14 ∧ ∀ k, k ∈ all := by
  refine ⟨by decide,rfl,?_⟩
  intro k
  cases k with
  | prior a | record a | same a | warrant a => cases a <;> decide
  | _ => decide

variable {d : Dossier}

theorem fragments (h : used d) : panel d ∧ charter d ∧ credit d ∧ claim d .transfer :=
  ⟨fun _ => ⟨h _,h _⟩,⟨h _,fun _ => h _⟩,fun _ => h _,h _⟩

/-- The first layer has no title, title rule, calibration or truth warrant. -/
theorem on_paper (h : panel d) : ∀ i, d.written d.candidate i := by
  intro i
  have id : d.subject i = d.candidate := (h i).2
  exact id ▸ (show d.written (d.subject i) i from (h i).1)

theorem in_fact (h : panel d) (r : credit d) : ∀ i, d.actual d.candidate i := by
  intro i
  have id : d.subject i = d.candidate := (h i).2
  exact id ▸ (show d.actual (d.subject i) i from r i (h i).1)

theorem template (c : charter d) {f : d.X → Face} (h : ∀ i, f d.candidate i) :
    supports d f d.candidate :=
  ⟨d.exemplar,c.1,fun i => ⟨fun _ => h i,fun _ => c.2 i⟩⟩

theorem as_described (h : panel d) (c : charter d) :
    supports d d.written d.candidate :=
  template c (on_paper h)

theorem as_happened (h : panel d) (c : charter d) (r : credit d) :
    supports d d.actual d.candidate :=
  template c (in_fact h r)

theorem minimal_policy (d : Dossier) (f : d.X → Face) (x : d.X) :
    (∀ tag, policy d f tag → tag x) ↔ supports d f x := by
  constructor
  · intro necessary
    exact necessary (supports d f) (fun w _ old eq => ⟨w,old,eq⟩)
  · rintro ⟨w,label,same⟩ _ carry
    exact carry _ _ label same

theorem recognize (h : used d) : d.title d.candidate := by
  obtain ⟨p,c,t,rule⟩ := fragments h
  exact (minimal_policy d d.actual _).mpr (as_happened p c t) _ rule

theorem not_by_name (h : panel d) (c : charter d) (r : credit d) (x : d.X)
    (agree : fit (d.actual d.candidate) (d.actual x)) (u : claim d .transfer) : d.title x :=
  u d.exemplar x c.1 (fun i => ⟨fun _ => (agree i).mp (in_fact h r i),fun _ => c.2 i⟩)

/-- The *single*, after-the-fact implication is no discount. It is
not the general policy used in recognize. -/
theorem local_price (c : charter d) (h : panel d) (r : credit d) :
    (d.styled d.exemplar → fit (d.prior d.exemplar) (d.actual d.candidate) →
      d.title d.candidate) ↔ d.title d.candidate :=
  ⟨fun u => u c.1 (fun i => ⟨fun _ => in_fact h r i,fun _ => c.2 i⟩),fun v _ _ => v⟩

theorem singleton_price (c : charter d) (h : panel d) (r : credit d)
    (one : ∀ x : d.X, x = d.candidate) :
    claim d .transfer ↔ d.title d.candidate := by
  constructor
  · intro u
    exact (minimal_policy d d.actual _).mpr (as_happened h c r) _ u
  · exact fun yes _ x _ _ => (one x).symm ▸ yes

/-- Descriptions and their truth can be held fixed while any name assignment
is varied before the interpretive rule is adopted. -/
def change (d : Dossier) (s : d.X → Prop) : Dossier := {d with title := s}

theorem free_name (d : Dossier) (s : d.X → Prop) (k : Key) (ne : k ≠ .transfer) :
    claim (change d s) k ↔ claim d k := by
  cases k <;> first | exact Iff.rfl | contradiction

end Basis.Warrant
