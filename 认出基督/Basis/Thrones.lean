import Basis.Duration

/-!
Read the following as office labels. None identifies an ancient king with a
later person. Ps 2:2,6 / Ps 110:2 / Ps 110:1 / the seat of the exaltation.
The second and last equations need especially strong interpretive defense.
Sharing the word Zion or the phrase right hand is not such an equation.
-/
namespace Basis.Thrones
open Chain

inductive Label where
  | anointed | zion | scepter | invited | exalted
  deriving DecidableEq, Repr

inductive Link where
  | king | office | speaker | seat
  deriving DecidableEq, Repr

def edges : List Link := [.king,.office,.speaker,.seat]

def read {R : Type} (m : Label → R) : Link → Prop
  | .king => m .anointed = m .zion
  | .office => m .zion = m .scepter
  | .speaker => m .scepter = m .invited
  | .seat => m .invited = m .exalted

def allows {R : Type} (m : Label → R) (s : List Link) := ∀ i ∈ s, read m i

theorem names {R : Type} (m : Label → R) (ok : allows m edges) :
    m .anointed = m .exalted :=
  Eq.trans (ok .king (by decide)) <|
    Eq.trans (ok .office (by decide)) <|
      Eq.trans (ok .speaker (by decide)) (ok .seat (by decide))

/-- A single roll, with arbitrary population. The seat in the calendar
is read at the exaltation label. Its connection to the other labels is
an explicit hypothesis, with no person in the hypothesis. -/
structure Study where
  R : Type
  m : Label → R
  X : Type
  x : X
  died : Nat
  raised : Nat
  ascends : X → Nat → Prop
  honored : X → Nat → Prop
  alive : X → Nat → Prop
  roll : R → Nat → Option X

variable (q : Study)

abbrev date : Duration.Case :=
  ⟨q.X,q.x,q.died,q.raised,q.ascends,q.honored,q.alive,q.roll (q.m .exalted)⟩

def answer := identified q.roll (q.m .anointed) q.x
def assumeBoth (s : List Link) (t : List Duration.Item) :=
  allows q.m s ∧ Duration.assent (date q) t

theorem finish (ok : assumeBoth q edges Duration.list) : answer q := by
  unfold answer
  rw [names _ ok.1, unique]
  exact Duration.inhabit (date q) ok.2

def cut (s : List Link) : Label → Bool
  | .anointed => true
  | .zion => decide (Link.king ∈ s)
  | .scepter => decide (Link.king ∈ s ∧ Link.office ∈ s)
  | .invited => decide (Link.king ∈ s ∧ Link.office ∈ s ∧ Link.speaker ∈ s)
  | .exalted => decide (edges ⊆ s)

theorem allowed (s : List Link) : allows (cut s) s := by
  intro k h
  cases k <;> simp [read,cut,edges,List.cons_subset,h]

theorem cost (s : List Link) :
    (∀ (R : Type) (m : Label → R), allows m s → m .anointed = m .exalted) ↔ edges ⊆ s := by
  constructor
  · intro h
    simpa [cut] using (h _ _ (allowed s)).symm
  · exact fun a _ _ h => names _ (fun k m => h k (a m))

abbrev separation (s : List Link) (t : List Duration.Item) : Study where
  R := Bool
  m := cut s
  X := Bool
  x := true
  died := (Duration.trial t).died
  raised := 1
  ascends := (Duration.trial t).ascends
  honored := (Duration.trial t).honored
  alive := (Duration.trial t).alive
  roll r := if r = cut s .exalted then (Duration.trial t).seat else fun _ => none

theorem same (s : List Link) (t : List Duration.Item) :
    date (separation s t) = Duration.trial t := by
  simp only [date,separation,↓reduceIte]

theorem given (s : List Link) (t : List Duration.Item) : assumeBoth (separation s t) s t :=
  ⟨allowed s, by rw [same]; exact Duration.accepted t⟩

theorem charge (s : List Link) (t : List Duration.Item) :
    answer (separation s t) ↔ edges ⊆ s ∧ Duration.list ⊆ t := by
  constructor
  · intro h
    have m := h.1
    by_cases y : edges ⊆ s
    · refine ⟨y,Duration.price t ?_⟩
      simpa only [Chain.finalHolder,separation,cut,decide_eq_true y,↓reduceIte] using m
    · obtain ⟨n,k⟩ := m
      have bad := k n (Nat.le_refl n)
      simp [separation,cut,y] at bad
  · rintro ⟨a,b⟩
    exact finish _ ⟨fun i h => (given s t).1 _ (a h),fun i h => (given s t).2 _ (b h)⟩

theorem price (s : List Link) (t : List Duration.Item) :
    (∀ w, assumeBoth w s t → answer w) ↔ edges ⊆ s ∧ Duration.list ⊆ t :=
  ⟨fun h => (charge _ _).mp (h _ (given _ _)),fun ⟨a,b⟩ _ ok =>
    finish _ ⟨fun i h => ok.1 i (a h),fun i h => ok.2 i (b h)⟩⟩

theorem bill : edges.length = 4 ∧ edges.Nodup ∧ (∀ k, k ∈ edges) ∧
    edges.length + Duration.list.length = 11 := by
  refine ⟨rfl,by decide,?_,rfl⟩
  intro k
  cases k <;> decide

theorem yes : answer (separation edges Duration.list) := finish _ (given _ _)

end Basis.Thrones
