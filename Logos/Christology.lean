import Logos.Communion
import Logos.Mediator

/-!
What joins a description, an individual, a nature and a time?  Separate
arguments for personal reference, origin, predication and temporal order.
Neither a proof of a birth event nor an identification from bare arithmetic.
-/
namespace Logos.Christology

variable {P N : Type}

theorem unique_reference {description : P → Prop} (single : ExactlyOne description)
    {word jesus : P} (j1 : description word) (gospel : description jesus) :
    word = jesus := by
  obtain ⟨_,_,u⟩ := single
  exact (u _ j1).trans (u _ gospel).symm

/-- Scope matters: "all that came to be" must include the Word IF it came
to be. Excluding the Word from the quantifier invalidates the argument. -/
theorem uncreated_word (began : P → Prop) (through : P → P → Prop) (word : P)
    (all : ∀ x, began x → through word x) (noSelf : ∀ x, ¬ through x x) :
    ¬ began word := fun h => noSelf word (all word h)

theorem scope_counterexample :
    ∃ (began : Bool → Prop) (through : Bool → Bool → Prop),
      (∀ x, x ≠ true → began x → through true x) ∧
      (∀ x, ¬ through x x) ∧ began true :=
  ⟨fun _ => True, (· ≠ ·), fun _ ne _ => Ne.symm ne, fun _ ne => ne rfl, True.intro⟩

structure Incarnation (P N : Type) where
  word : P
  jesus : P
  son : P → Prop
  divine : N
  human : N
  eternal : N → Prop
  bears : P → N → Nat → Prop
  conception : Nat
  oneSon : ExactlyOne son
  wordIsSon : son word
  jesusIsSon : son jesus
  deity : eternal divine
  creature : ¬ eternal human
  alwaysDivine : ∀ t, bears word divine t
  assumed : bears jesus human conception
  persists : ∀ t, conception ≤ t → bears jesus human conception → bears jesus human t
  exhaustive : ∀ n t, bears word n t → n = divine ∨ n = human

variable (b : Incarnation P N)

theorem same_person : b.word = b.jesus :=
  unique_reference b.oneSon b.wordIsSon b.jesusIsSon

theorem not_confused : b.divine ≠ b.human := by
  intro e
  exact b.creature (e ▸ b.deity)

theorem two_natures (t : Nat) (after : b.conception ≤ t) :
    b.divine ≠ b.human ∧
    ∀ n, b.bears b.jesus n t ↔ n = b.divine ∨ n = b.human := by
  refine ⟨not_confused b, fun n => ⟨?_, ?_⟩⟩
  · rw [← same_person b]
    exact b.exhaustive n t
  · rintro (rfl|rfl)
    · rw [← same_person b]
      exact b.alwaysDivine t
    · exact b.persists t after b.assumed

theorem undivided_subject (t : Nat) (after : b.conception ≤ t) :
    ExactlyOne (fun p => b.son p ∧ b.bears p b.divine t ∧ b.bears p b.human t) := by
  have two := (two_natures b t after).2
  exact ⟨b.jesus, ⟨b.jesusIsSon, (two _).mpr (Or.inl rfl), (two _).mpr (Or.inr rfl)⟩,
    fun _ hp => unique_reference b.oneSon hp.1 b.jesusIsSon⟩

structure Passion (b : Incarnation P N) where
  lives : P → N → Nat → Prop
  death : Nat
  rising : Nat
  bornFirst : b.conception ≤ death
  later : death < rising
  trulyDead : ¬ lives b.jesus b.human death
  immortal : ∀ t, lives b.word b.divine t
  raised : lives b.jesus b.human rising
  final : ∀ t, rising ≤ t → lives b.jesus b.human t

variable {b} (h : Passion b)

/-- Mortality predicated with a respect is consistent with enduring deity.
Flattening either nature or time is not faithful to this language. -/
theorem two_respects : h.lives b.jesus b.divine h.death ∧
    ¬ h.lives b.jesus b.human h.death ∧ b.bears b.jesus b.human h.death := by
  refine ⟨?_, h.trulyDead, b.persists _ h.bornFirst b.assumed⟩
  rw [← same_person b]
  exact h.immortal _

theorem no_flattening :
    ¬ ∃ alive : P → Nat → Prop, ∀ p n t, b.bears p n t → (alive p t ↔ h.lives p n t) := by
  rintro ⟨alive, encode⟩
  have d := ((two_natures b _ h.bornFirst).2 b.divine).mpr (Or.inl rfl)
  have r := two_respects h
  exact r.2.1 ((encode _ _ _ r.2.2).mp ((encode _ _ _ d).mpr r.1))

theorem one_through_death :
    ∃ p, b.son p ∧ b.bears p b.human h.death ∧ ¬ h.lives p b.human h.death ∧
      h.death < h.rising ∧ ∀ t, h.rising ≤ t → b.bears p b.human t ∧ h.lives p b.human t := by
  refine ⟨b.jesus, b.jesusIsSon, (two_respects h).2.2, h.trulyDead, h.later, fun t ht => ?_⟩
  have after := Nat.le_trans h.bornFirst (Nat.le_trans (Nat.le_of_lt h.later) ht)
  exact ⟨b.persists _ after b.assumed, h.final _ ht⟩

/-- The incarnation fragment does not decide resurrection. The same
individual/natures can support alternative histories if testimony is withheld. -/
theorem incarnation_alone (b : Incarnation P N) (t : Nat) :
    (∃ lives : P → N → Nat → Prop, lives b.jesus b.human t) ∧
    (∃ lives : P → N → Nat → Prop, ¬ lives b.jesus b.human t) :=
  ⟨⟨fun _ _ _ => True,True.intro⟩,⟨fun _ _ _ => False,fun e => e⟩⟩

end Logos.Christology
