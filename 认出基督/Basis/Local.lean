import Basis.Probe

/-!
Restrict every general principle to a single document. A counterexample
elsewhere may hide an equivalence at this point of use. A dated start
must itself have evidence and cannot be supplied by a mere promise.
-/
namespace Basis.Grant.Local
open Grant
variable (b : Record)

def held (t : Nat) := royal b b.notice t (b.toWhom b.notice)
def begins := ∃ t, held b t
def continues := ∀ t, occupied b b.notice t → occupied b b.notice (t+1)
def stays := ∀ t, held b t → occupied b b.notice (t+1) → held b (t+1)

theorem force (h : accepts b steps) :
    forecast b ∧ begins b ∧ continues b ∧ stays b := by
  have a : b.authorized b.notice := h .credible (by decide)
  have p : b.personal b.notice := h .person (by decide)
  exact ⟨report b (fun i m => h _ ((difference _).mpr (.inl m))),
    h .begin (by decide) _ a,h .line (by decide) _ a,h .protect (by decide) _ a p⟩

theorem dated (s : b.song = b.throne b.notice) (p : b.jesus = b.toWhom b.notice)
    (c : continues b) (k : stays b) (n) (a : held b n) : answer b := by
  unfold answer title
  rw [s,p]
  refine ⟨n,?_⟩
  intro t l
  induction l with
  | refl => exact a
  | step t ih => exact k _ ih (c _ ⟨_,ih⟩)

/-- A reappearance of equivalence disguised by the use of a universal
principle. The single local existential is not a fresh explanation. -/
theorem danger (s : b.song = b.throne b.notice) (p : b.jesus = b.toWhom b.notice)
    (c : continues b) (k : stays b) : begins b ↔ answer b := by
  constructor
  · rintro ⟨n,a⟩
    exact dated _ s p c k n a
  · intro h
    unfold answer title at h
    rw [s,p] at h
    obtain ⟨n,u⟩ := h
    exact ⟨n,u n (Nat.le_refl n)⟩

def flags (n : Nat) (i : Step) : Prop := match i with
  | .begin => held b n
  | .line => continues b
  | .protect => stays b
  | _ => ask b i

def checks : List Step := [.song,.david,.name,.pronoun,.begin,.line,.protect]
def pass (n : Nat) (s : List Step) := ∀ i ∈ s, flags b n i

theorem certify (n : Nat) (h : pass b n checks) : answer b :=
  dated _ (Eq.trans (h .song (by decide)) (h .david (by decide)))
    (Eq.trans (h .name (by decide)) (h .pronoun (by decide)))
    (h .line (by decide)) (h .protect (by decide)) n (h .begin (by decide))

/-- Vacancy, temporary replacement, or a later appointment, all in
a population of two. The time n below is fixed before inspecting the roll. -/
abbrev calendar (s : Nat → Bool → Prop) : Record :=
  {fiction True with rules := fun _ => s, authorized := fun _ => True}

inductive Check where
  | present | family | retain
  deriving DecidableEq, Repr

def mark : Check → Step
  | .present => .begin
  | .family => .line
  | .retain => .protect

def watch (n : Nat) (y : Prop) : Check → Nat → Bool → Prop
  | .present => fun t p => p = true ∧ n < t ∧ y
  | .family => fun t p => p = true ∧ (t = n ∨ (n+1 < t ∧ y))
  | .retain => fun t p => p = false ∨ (p = true ∧ (t = n ∨ (n+1 < t ∧ y)))

variable (n : Nat) (y : Prop)
abbrev timed (d : Check) := calendar (watch n y d)

theorem status (d : Check) : answer (timed n y d) ↔ y := by
  constructor
  · rintro ⟨m,h⟩
    have a := h (n+m+2) (by omega)
    have ne : n+m+2 ≠ n := by omega
    cases d with
    | present => exact a.2.2
    | family => exact (a.2.resolve_left ne).2
    | retain => exact ((a.resolve_left (by decide : true ≠ false)).2.resolve_left ne).2
  · intro z
    refine ⟨n+2,?_⟩
    intro t ge
    cases d with
    | present => exact ⟨rfl,by omega,z⟩
    | family => exact ⟨rfl,.inr ⟨by omega,z⟩⟩
    | retain => exact .inr ⟨rfl,.inr ⟨by omega,z⟩⟩

theorem values (d : Check) : (held (timed n y d) n ↔ d ≠ .present) ∧
    (continues (timed n y d) ↔ d ≠ .family) ∧
    (stays (timed n y d) ↔ d ≠ .retain) := by
  cases d with
  | present =>
    refine ⟨⟨fun a => (Nat.lt_irrefl n a.2.1).elim,fun u => (u rfl).elim⟩,
      ⟨fun _ => by decide,?_⟩,⟨fun _ => by decide,?_⟩⟩
    · rintro _ t ⟨p,a⟩
      exact ⟨p,a.1,Nat.lt_succ_of_lt a.2.1,a.2.2⟩
    · exact fun _ _ h _ => ⟨rfl,Nat.lt_succ_of_lt h.2.1,h.2.2⟩
  | family =>
    refine ⟨⟨fun _ => by decide,fun _ => ⟨rfl,.inl rfl⟩⟩,
      ⟨?_,fun u => (u rfl).elim⟩,⟨fun _ => by decide,?_⟩⟩
    · intro h
      obtain ⟨_,a⟩ := h n ⟨true,rfl,.inl rfl⟩
      exact (Nat.lt_irrefl _ (a.2.resolve_left (Nat.succ_ne_self n)).1).elim
    · rintro _ t _ ⟨_,a⟩
      exact ⟨rfl,a.2⟩
  | retain =>
    refine ⟨⟨fun _ => by decide,fun _ => .inr ⟨rfl,.inl rfl⟩⟩,
      ⟨fun _ => by decide,fun _ _ _ => ⟨false,.inl rfl⟩⟩,
      ⟨?_,fun u => (u rfl).elim⟩⟩
    intro h
    have a := h n (.inr ⟨rfl,.inl rfl⟩) ⟨false,.inl rfl⟩
    exact (Nat.lt_irrefl _
      ((a.resolve_left (by decide : true ≠ false)).2.resolve_left (Nat.succ_ne_self n)).1).elim

theorem calendar_rows (d : Check) : ∀ i ∈ checks, flags (timed n y d) n i ↔ i ≠ mark d := by
  intro i m
  have a := values n y d
  cases i with
  | begin => exact a.1.trans (by cases d <;> decide)
  | line => exact a.2.1.trans (by cases d <;> decide)
  | protect => exact a.2.2.trans (by cases d <;> decide)
  | credible | person => contradiction
  | _ => exact ⟨fun _ => by cases d <;> decide,fun _ => rfl⟩

end Basis.Grant.Local
