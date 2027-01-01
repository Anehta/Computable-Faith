import Basis.Chain

/-! Independent of the office-name question, and of the 31 propositions.
The primitive "ascends" refers to this particular event. Taking reports as
true, using a life-long office and ruling out later death are substantive
commitments. They must be audited, not absorbed into the type of the data.
-/
namespace Basis.Duration

structure Case where
  X : Type
  x : X
  died : Nat
  raised : Nat
  ascends : X → Nat → Prop
  honored : X → Nat → Prop
  alive : X → Nat → Prop
  seat : Nat → Option X

inductive Item where
  | up | later | living | undying | honor | install | keep
  deriving DecidableEq, Repr

def list : List Item := [.up,.later,.living,.undying,.honor,.install,.keep]

variable (c : Case)

def ask : Item → Prop
  | .up => c.ascends c.x c.raised
  | .later => c.died < c.raised
  | .living => ∀ p, c.ascends p c.raised → c.alive p c.raised
  | .undying => ∀ t, c.died < t → c.alive c.x t → c.alive c.x (t+1)
  | .honor => ∀ p, c.ascends p c.raised → c.honored p c.raised
  | .install => ∀ p, c.honored p c.raised → c.seat c.raised = some p
  | .keep => ∀ p t, c.seat t = some p → c.alive p (t+1) → c.seat (t+1) = some p

def assent (s : List Item) := ∀ i ∈ s, ask c i

theorem inventory : list.length = 7 ∧ list.Nodup ∧ ∀ k, k ∈ list := by
  refine ⟨rfl,by decide,?_⟩
  intro k
  cases k <;> decide

theorem duration (ok : assent c list) :
    ∀ t, c.raised ≤ t → c.alive c.x t ∧ c.seat t = some c.x := by
  intro t h
  induction h with
  | refl =>
    have asc := ok .up (by decide)
    exact ⟨ok .living (by decide) _ asc,
      ok .install (by decide) _ (ok .honor (by decide) _ asc)⟩
  | step le ih =>
    have a := ok .undying (by decide) _
      (Nat.lt_of_lt_of_le (ok .later (by decide)) le) ih.1
    exact ⟨a,ok .keep (by decide) _ _ ih.2 a⟩

theorem inhabit (ok : assent c list) : Warrant.tenure c.seat c.x :=
  ⟨_,fun t le => (duration c ok t le).2⟩

def initial (s : List Item) := Item.up ∈ s ∧ Item.honor ∈ s ∧ Item.install ∈ s

def pulse (s : List Item) (t : Nat) :=
  Item.living ∈ s ∧ (t = 1 ∨ (1 < t ∧ Item.later ∈ s ∧ Item.undying ∈ s))

def entry (s : List Item) (t : Nat) :=
  initial s ∧ (t = 1 ∨ (1 < t ∧ Item.keep ∈ s ∧ pulse s t))

instance makeEntry (s : List Item) (t : Nat) : Decidable (entry s t) := by
  unfold entry initial pulse
  infer_instance

abbrev trial (s : List Item) : Case where
  X := Bool
  x := true
  died := if Item.later ∈ s then 0 else 1
  raised := 1
  ascends p t := Item.up ∈ s ∧ p = true ∧ t = 1
  honored p t := Item.up ∈ s ∧ Item.honor ∈ s ∧ p = true ∧ t = 1
  alive p t := p = true ∧ pulse s t
  seat t := if entry s t then some true else none

theorem held (s : List Item) (p : Bool) (t : Nat) :
    (trial s).seat t = some p ↔ entry s t ∧ p = true := by
  by_cases h : entry s t <;> simp [trial,h,eq_comm]

theorem accepted (s : List Item) : assent (trial s) s := by
  intro i m
  cases i with
  | up => exact ⟨m,rfl,rfl⟩
  | later => simp [ask,trial,m]
  | living => exact fun _ h => ⟨h.2.1,m,Or.inl rfl⟩
  | undying =>
    rintro t d ⟨eq,living,old⟩
    refine ⟨eq,living,.inr ⟨?_,?_,m⟩⟩
    · rcases old with a|a
      · omega
      · exact Nat.lt.step a.1
    · by_cases q : Item.later ∈ s
      · exact q
      · simp only [trial,q,↓reduceIte] at d
        rcases old with e|e
        · omega
        · exact e.2.1
  | honor => exact fun _ h => ⟨h.1,m,h.2⟩
  | install =>
    rintro p ⟨u,h,e,_⟩
    exact (held _ _ _).mpr ⟨⟨⟨u,h,m⟩,Or.inl rfl⟩,e⟩
  | keep =>
    intro p t prior living
    obtain ⟨⟨i,j⟩,e⟩ := (held _ _ _).mp prior
    refine (held _ _ _).mpr ⟨⟨i,.inr ⟨?_,m,living.2⟩⟩,e⟩
    rcases j with j|j
    · omega
    · exact Nat.lt.step j.1

theorem price (s : List Item) (q : Warrant.tenure (trial s).seat (trial s).x) :
    list ⊆ s := by
  obtain ⟨n,z⟩ := q
  obtain ⟨⟨⟨a,b,c⟩,e⟩,_⟩ := (held _ _ _).mp (z (n+2) (by omega))
  rcases e with e | ⟨_,k,l,e⟩
  · omega
  rcases e with e | ⟨_,d,u⟩
  · omega
  simp [list,List.cons_subset,a,b,c,d,u,k,l]

theorem exact (s : List Item) :
    (∀ w, assent w s → Warrant.tenure w.seat w.x) ↔ list ⊆ s :=
  ⟨fun h => price s (h _ (accepted s)),
    fun sub w h => inhabit w (fun i a => h i (sub a))⟩

end Basis.Duration
