import Basis.House
import Basis.Shared

/-!
An alternative restricted sense. D indexes claims of divine grants of
enduring kingships. Being in D does not imply that a grant was made,
nor that it was personal. The three general rules are defeasible
theological assumptions, not grammatical conventions. Simultaneous
holders are permitted throughout. -/
namespace Basis.Grant

structure Record where
  X : Type
  R : Type
  D : Type
  jesus : X
  child : X
  song : R
  david : R
  notice : D
  toWhom : D → X
  throne : D → R
  authorized : D → Prop
  personal : D → Prop
  rules : R → Nat → X → Prop

inductive Step where
  | song | david | name | pronoun | credible | person | begin | line | protect
  deriving DecidableEq, Repr

def steps : List Step := [.song,.david,.name,.pronoun,.credible,.person,.begin,.line,.protect]
theorem length : steps.Nodup ∧ steps.length = 9 ∧ ∀ k, k ∈ steps := by
  refine ⟨by decide,rfl,?_⟩
  intro k
  cases k <;> decide

variable (b : Record)

abbrev royal (d : b.D) := b.rules (b.throne d)
def occupied (d : b.D) (t : Nat) := ∃ x, royal b d t x

def ask : Step → Prop
  | .song => b.song = b.david
  | .david => b.david = b.throne b.notice
  | .name => b.jesus = b.child
  | .pronoun => b.child = b.toWhom b.notice
  | .credible => b.authorized b.notice
  | .person => b.personal b.notice
  | .begin => ∀ d, b.authorized d → ∃ t, royal b d t (b.toWhom d)
  | .line => ∀ d, b.authorized d → ∀ t, occupied b d t → occupied b d (t+1)
  | .protect => ∀ d, b.authorized d → b.personal d →
      ∀ t, royal b d t (b.toWhom d) → occupied b d (t+1) → royal b d (t+1) (b.toWhom d)

def accepts (xs : List Step) := ∀ k ∈ xs, ask b k

/-- Only a claim *about the presentation*. No fulfillment or even the
existence of a real promise is asserted. -/
def forecast := House.older ∧ House.wording ∧ b.song = b.throne b.notice ∧
    b.jesus = b.toWhom b.notice ∧ b.personal b.notice

def title (x : b.X) := Shared.lasts (b.rules b.song) x
def answer := title b b.jesus

def text : List Step := [.song,.david,.name,.pronoun,.person]
def trust : List Step := [.credible,.begin,.line,.protect]

theorem difference (i : Step) : i ∈ steps ↔ i ∈ text ∨ i ∈ trust := by
  cases i <;> decide

theorem report (h : accepts b text) : forecast b :=
  ⟨House.song_checked,House.wording_checked,
    Eq.trans (h .song (by decide)) (h .david (by decide)),
    Eq.trans (h .name (by decide)) (h .pronoun (by decide)),h .person (by decide)⟩

theorem effective (f : forecast b) (h : accepts b trust) : answer b := by
  obtain ⟨_,_,place,child,one⟩ := f
  have a : b.authorized b.notice := h .credible (by decide)
  obtain ⟨n,start⟩ := h .begin (by decide) _ a
  unfold answer title
  rw [place,child]
  refine ⟨n,?_⟩
  intro t later
  induction later with
  | refl => exact start
  | step t ih =>
    exact h .protect (by decide) _ a one _ ih
      (h .line (by decide) _ a _ ⟨_,ih⟩)

theorem complete (h : accepts b steps) : answer b :=
  effective b (report b (fun i m => h i ((difference i).mpr (.inl m))))
    (fun i m => h i ((difference i).mpr (.inr m)))

theorem uniqueness (h : answer b) :
    (∀ x, title b x → x = b.jesus) ↔ Shared.part (b.rules b.song) := by
  rw [← Shared.cost]
  exact ⟨fun f x y hx hy => (f x hx).trans (f y hy).symm,fun one x u => one _ _ u h⟩

/-- A forecast with an arbitrary real-world outcome on a two-person population. -/
def fiction (a : Prop) : Record where
  X := Bool
  R := Unit
  D := Unit
  jesus := true
  child := true
  song := ()
  david := ()
  notice := ()
  toWhom _ := true
  throne _ := ()
  authorized _ := False
  personal _ := True
  rules _ _ x := a ∧ x = true

theorem story (a : Prop) : forecast (fiction a) ∧ (answer (fiction a) ↔ a) :=
  ⟨⟨House.song_checked,House.wording_checked,rfl,rfl,trivial⟩,
   fun ⟨n,h⟩ => (h n (Nat.le_refl n)).1,fun y => ⟨0,fun _ _ => ⟨y,rfl⟩⟩⟩

end Basis.Grant
