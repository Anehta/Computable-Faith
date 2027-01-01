import Basis.Clues

/-!
John 1:14, 15 and 29, 30. Use an unrestricted population X. Do not
require the later named person to belong to a list of divine persons.
A repetition of words does not itself imply a repetition of referents.
The comparison with 1:17 or 20:31 belongs downstream.
-/
namespace Basis.Voice

structure Reading (X : Type) where
  word : X
  jesus : X
  earlier : X
  later : X

inductive Step where
  | antecedent | returnTo | named
  deriving DecidableEq, Repr

def steps : List Step := [.antecedent,.returnTo,.named]

variable {X : Type} (s : Reading X)

def read : Step → Prop
  | .antecedent => s.word = s.earlier
  | .returnTo => s.earlier = s.later
  | .named => s.later = s.jesus

def accepts (xs : List Step) := ∀ k ∈ xs, read s k

def textual := Clues.prologue = true ∧ Clues.bank = true ∧ s.word = s.jesus

theorem match_sentences (h : accepts s steps) : textual s :=
  ⟨Clues.same_words.1,Clues.same_words.2.1,
   (show s.word = s.earlier from h .antecedent (by decide)).trans
     (Eq.trans (h .returnTo (by decide)) (h .named (by decide)))⟩

abbrev test (xs : List Step) : Reading Bool where
  word := true
  earlier := decide (Step.antecedent ∈ xs)
  later := decide (Step.antecedent ∈ xs ∧ Step.returnTo ∈ xs)
  jesus := decide (steps ⊆ xs)

theorem available (xs : List Step) : accepts (test xs) xs := by
  intro k h
  cases k <;> simp [read,test,steps,List.cons_subset,h]

theorem exact (xs : List Step) :
    (∀ (P : Type) (r : Reading P), accepts r xs → textual r) ↔ steps ⊆ xs := by
  constructor
  · intro h
    simpa [test] using (h _ _ (available xs)).2.2.symm
  · exact fun k _ r h => match_sentences r (fun i m => h i (k m))

theorem same_saying (a : read s .antecedent) (b : read s .named) :
    textual s ↔ read s .returnTo := by
  have e : s.word = s.earlier := a
  have f : s.later = s.jesus := b
  simp [textual,Clues.same_words.1,Clues.same_words.2.1,e,← f,read]

/-- The adverse reading leaves both quoted strings exactly where
they were. It does not dispute that both are presented as John's words. -/
theorem words_alone : ∃ r : Reading Bool,
    Clues.prologue = true ∧ Clues.bank = true ∧
    read r .antecedent ∧ read r .named ∧ ¬textual r :=
  ⟨⟨true,false,true,false⟩,Clues.same_words.1,Clues.same_words.2.1,rfl,rfl,
    fun h => (by decide : true ≠ false) h.2.2⟩

/-- A story can have one figure in both roles while a description
of the world fails to assign the same referent (or any referent) to them. -/
theorem story_and_world (p : Prop) :
    ∃ (r : Reading Unit) (w j : Option Bool), textual r ∧ (w = j ↔ p) := by
  classical
  exact ⟨⟨(),(),(),()⟩,some true,if p then some true else none,
    ⟨Clues.same_words.1,Clues.same_words.2.1,rfl⟩,by by_cases h : p <;> simp [h]⟩

/-- The claim to identify the two actual referents requires both
readings of this source to be faithful about reference. -/
theorem referents {Y : Type} (ok : textual s) (interpret : X → Y) (w j : Y)
    (wordOK : interpret s.word = w) (nameOK : interpret s.jesus = j) : w = j :=
  wordOK.symm.trans ((congrArg interpret ok.2.2).trans nameOK)

end Basis.Voice
