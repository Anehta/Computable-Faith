import Basis.Criteria

/-!
A trial of a stated-feature convention. No equation or actual occurrence
concerning a person. The predicate on reports is free. Its only training
labels are in Psalms of Solomon 17 and 4Q252, column V, lines 1 to 4.
The short register in docs/用词.txt describes every human coding decision.
-/
namespace Basis.Pair
open Criteria

inductive Mark where
  | expected
  | royal
  | david
  | overIsrael
  | granted
  | just
  | enduring
  | spirit
  | purge
  | gather
  | divide
  | judge
  | arms
  | dynasty
  | staff
  deriving Repr, DecidableEq

def all : List Mark :=
  [.expected,.royal,.david,.overIsrael,.granted,.just,.enduring,.spirit,.purge,.gather,.divide,.judge,.arms,.dynasty,.staff]

def psalms : Profile Mark := fun k => k ∈
  [.expected,.royal,.david,.overIsrael,.granted,.just,.enduring,.spirit,.purge,.gather,.divide,.judge,.arms]
def qumran : Profile Mark := fun k => k ∈
  [.expected,.royal,.david,.overIsrael,.granted,.just,.enduring,.dynasty,.staff]
def later : Profile Mark := fun k => k ∈
  [.expected,.royal,.david,.overIsrael,.granted,.just,.enduring,.spirit]

def concord : Profile Mark := fun k => k ∈
  [.expected,.royal,.david,.overIsrael,.granted,.just,.enduring]

abbrev early := both psalms qumran
abbrev common := core early

theorem inventory : all.length = 15 ∧ all.Nodup ∧ ∀ i, i ∈ all := by
  refine ⟨rfl,by decide,?_⟩
  intro m
  cases m <;> decide

theorem data (k : Mark) : common k ↔ concord k := by
  rw [common,early,meet_pair]
  cases k <;> unfold meet psalms qumran concord <;> decide

theorem trial : robust early later := by
  rw [boundary]
  intro k e
  have c := (data k).mp e
  revert c
  cases k <;> unfold concord later <;> decide

/-- An uninterpreted reading for records. The transfer rule mentions
neither an ancient nor a later figure, and does not name any feature. -/
theorem shared_reading (word : Profile Mark → Prop) (more : upward word)
    (commonPart : together word) (p : word psalms) (q : word qumran) :
    word later := by
  have h : below (meet psalms qumran) later :=
    fun k a => (boundary _ _).mp trial k ((meet_pair _ _ _).mpr a)
  exact (two _ _ _).mpr h word more commonPart p q

theorem alone : ¬below psalms later ∧ ¬below qumran later :=
  ⟨fun h => (by unfold later; decide : ¬later .divide) (h _ (by unfold psalms; decide)),
   fun h => (by unfold later; decide : ¬later .dynasty) (h _ (by unfold qumran; decide))⟩

def fork (x : Profile Mark) := x .divide ∨ x .dynasty

theorem rival : upward fork ∧ fork psalms ∧ fork qumran ∧ ¬fork later ∧
    ¬together fork := by
  have p : fork psalms := by unfold fork psalms; decide
  have q : fork qumran := by unfold fork qumran; decide
  refine ⟨?_,p,q,by unfold fork later; decide,?_⟩
  · intro a b h r
    exact r.imp (h .divide) (h .dynasty)
  · intro bothOK
    have no : ¬fork (meet psalms qumran) := by unfold fork meet psalms qumran; decide
    exact no (bothOK p q)

/-- The two sources can *individually* be withdrawn under the intended
convention. In each case a different admissible criterion changes the verdict. -/
theorem two_needed :
    (∃ w, upward w ∧ together w ∧ w psalms ∧ ¬w later) ∧
    (∃ w, upward w ∧ together w ∧ w qumran ∧ ¬w later) :=
  ⟨⟨fun x => x .divide,fun {_ _} h => h _,fun {_ _} a b => ⟨a,b⟩,
    by unfold psalms; decide,by unfold later; decide⟩,
   ⟨fun x => x .dynasty,fun {_ _} h => h _,fun {_ _} a b => ⟨a,b⟩,
    by unfold qumran; decide,by unfold later; decide⟩⟩

def removeOne (x : Profile Mark) (k : Mark) : Profile Mark := fun i => i ≠ k ∧ x i

theorem loss (k : Mark) : robust early (removeOne later k) ↔ ¬concord k := by
  rw [boundary]
  constructor
  · exact fun h a => (h k ((data _).mpr a)).1 rfl
  · intro n i ok
    exact ⟨fun e => n (e ▸ (data i).mp ok),(boundary _ _).mp trial _ ok⟩

def offered (luke acts : Prop) : Profile Mark :=
  fun i => (i ≠ .just ∨ luke ∨ acts) ∧ later i

theorem justice (luke acts : Prop) :
    robust early (offered luke acts) ↔ luke ∨ acts := by
  rw [boundary]
  constructor
  · intro h
    have z := h .just ((data _).mpr (by unfold concord; decide))
    exact z.1.resolve_left (fun n => n rfl)
  · exact fun ok i h => ⟨.inr ok,(boundary _ _).mp trial i h⟩

def silent (grant : Prop) : Bool → Profile Mark
  | false => psalms
  | true => fun k => qumran k ∨ (k = .divide ∧ grant)

theorem change (grant : Prop) :
    robust (silent grant) later ↔ ¬grant := by
  rw [boundary]
  constructor
  · intro h g
    have bad : later .divide := h .divide (by
      intro i
      cases i
      · exact (by unfold psalms; decide : psalms .divide)
      · exact .inr ⟨rfl,g⟩)
    exact (by unfold later; decide : ¬later .divide) bad
  · intro n k ok
    apply (boundary _ _).mp trial k
    intro b
    cases b
    · exact ok false
    · exact (show qumran k ∨ (k = .divide ∧ grant) from ok true).elim id (fun h => (n h.2).elim)

/-- Unrecorded details could still be essential. No input here makes the
open-world jump. This variation changes just one silent feature. -/
theorem unknown :
    ¬stable early (silent True) later later := by
  intro s
  have h : robust (silent True) later := by
    apply s
    · intro i
      refine ⟨?_,fun _ a => a⟩
      cases i
      · exact fun _ a => a
      · exact fun _ a => .inl a
    · exact ⟨fun _ a => a,fun _ a => a⟩
  exact (change True).mp h trivial

end Basis.Pair
