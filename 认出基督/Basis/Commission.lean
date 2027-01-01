import Basis.Paths

/-!
From an assigned part to an actual office. An instrument may be fictional,
incompetently issued, merely celebratory, mistranslated or misaddressed.
No holder, unique judge, existing Messiah or truth of a religious book
occurs as a premise. The meanings of valid, operative and represents are
not certified by quotation matches.
-/
namespace Basis.Commission
open Reading

structure Registry (R X : Type) where
  Instrument : Type
  proposed : Instrument
  occurred : Instrument → Prop
  entitled : Instrument → Prop
  operative : Instrument → Prop
  charge : Instrument → R
  addressee : Instrument → X
  holdsOffice : R → X → Prop

inductive Test where
  | occurrence | competence | appointment | content | person | force
  deriving DecidableEq, Repr

def entries : List Test := [.occurrence,.competence,.appointment,.content,.person,.force]

variable {R X : Type}

/-- An institutional rule. It applies to different people and offices.
It has no consequence about an individual's office if no grant is effective. -/
def institution (g : Registry R X) := ∀ i, g.occurred i → g.entitled i →
    g.operative i → g.holdsOffice (g.charge i) (g.addressee i)

def asked (u : Use R X) (g : Registry R X) : Test → Prop
  | .occurrence => g.occurred g.proposed
  | .competence => g.entitled g.proposed
  | .appointment => g.operative g.proposed
  | .content => u.part = some (g.charge g.proposed)
  | .person => u.person = g.addressee g.proposed
  | .force => institution g

def accepts (u : Use R X) (g : Registry R X) (xs : List Test) :=
  ∀ i ∈ xs, asked u g i

theorem inventory : entries.length = 6 ∧ entries.Nodup ∧ ∀ k, k ∈ entries := by
  refine ⟨rfl,by decide,?_⟩
  intro k
  cases k <;> decide

variable {u : Use R X} {g : Registry R X} {r : R} {p : X}

theorem warrant (link : plays u r p) (s : accepts u g entries) : g.holdsOffice r p := by
  have role : g.charge g.proposed = r :=
    Option.some.inj ((s .content (by decide)).symm.trans link.1)
  have whom : g.addressee g.proposed = p := (s .person (by decide)).symm.trans link.2
  have appointment := s .force (by decide) g.proposed (s .occurrence (by decide))
      (s .competence (by decide)) (s .appointment (by decide))
  rwa [role,whom] at appointment

/-- The target here specifies the office, not a free Christ predicate.
Deciding whether this captures one's full use of Christ is a separate step. -/
abbrev Archive (f : File) := Registry f.poem.R f.reading.X
def royal (f : File) (a : Archive f) :=
  a.holdsOffice f.poem.opposed f.reading.jesus

theorem via_acts (f : File) (a : Archive f) (h : holds f left)
    (s : accepts f.reading.acts a entries) : royal f a :=
  warrant (in_acts h).2.2 s

theorem via_hebrews (f : File) (a : Archive f) (h : holds f right)
    (s : accepts f.reading.heb a entries) : royal f a :=
  warrant (in_hebrews h).2.2 s

def title_rule (f : File) (a : Archive f) (c : f.reading.X → Prop) :=
  ∀ x, a.holdsOffice f.poem.opposed x → c x

theorem meaning (f : File) (a : Archive f) :
    (∀ c, title_rule f a c → c f.reading.jesus) ↔ royal f a :=
  ⟨fun h => h (a.holdsOffice f.poem.opposed) (fun _ => id),fun h _ k => k _ h⟩

theorem election_is_not_assent (f : File) (a : Archive f) (ok : royal f a)
    (answer : Prop) :
    ∃ reply : f.reading.X → Prop, royal f a ∧ (reply f.reading.jesus ↔ answer) :=
  ⟨fun _ => answer,ok,Iff.rfl⟩

end Basis.Commission
