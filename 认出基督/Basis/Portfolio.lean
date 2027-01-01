import Basis.Grounds
import Basis.NoAlias

/-!
Use a single, explicit exchange of the five action marks. The early
examples license whole descriptions, not a word already predicated of
a named individual. No rule here ever takes a later approval as input
to establish an earlier one.
-/
namespace Basis.Portfolio
open Criteria Pair Grouping
set_option maxHeartbeats 4000000

abbrev deeds (i : Mark) := scheme i = .deeds
abbrev splice (x y : Profile Mark) : Profile Mark :=
  fun i => if deeds i then x i else y i
def accepts (w : Words.Sense) := ∀ x y, w x → w y → w (splice x y)

theorem self (x : Profile Mark) : splice x x = x := by
  funext i
  simp [splice]

theorem group (x y) : Blocks.between scheme x y (splice x y) := by
  intro a
  by_cases h : a = .deeds
  · exact .inl (fun i e => by simp [splice,deeds,e,h])
  · exact .inr (fun i e => by simp [splice,deeds,e,h])

theorem weaker (w) (h : Blocks.closed scheme w) : accepts w :=
  fun _ _ a b => h _ _ _ a b (group _ _)

theorem later_eq : splice qumran psalms = later := by
  funext i
  apply propext
  cases i <;> unfold splice deeds scheme qumran psalms later <;> decide

def other := splice psalms qumran

theorem both (w) (p : w psalms) (q : w qumran) (a : accepts w) :
    w later ∧ w other :=
  ⟨later_eq ▸ a _ _ q p,a _ _ p q⟩

/-- The common seven are *not* automatically licensed by this exchange. -/
def splitOnly (x : Profile Mark) := x .spirit ∨ x .dynasty

theorem strict :
    splitOnly psalms ∧ splitOnly qumran ∧ accepts splitOnly ∧
    ¬splitOnly concord ∧ ¬Blocks.closed scheme splitOnly := by
  have a : splitOnly psalms := .inl (by unfold psalms; decide)
  have b : splitOnly qumran := .inr (by unfold qumran; decide)
  have n : ¬splitOnly concord := by unfold splitOnly concord; decide
  exact ⟨a,b,fun _ _ _ k => k,n,fun k => n (k _ _ _ a b Grounds.minimum)⟩

/-- Removing the second prediction can change the answer while retaining
both early uses AND the later approval. -/
def three (x : Profile Mark) := ¬ (x .purge ∧ x .dynasty)
theorem price : three psalms ∧ three qumran ∧ three later ∧ ¬three other ∧ ¬accepts three := by
  have a : three psalms := by unfold three psalms; decide
  have b : three qumran := by unfold three qumran; decide
  have n : ¬three other := fun h => h ⟨by change psalms .purge; unfold psalms; decide,
    by change qumran .dynasty; unfold qumran; decide⟩
  exact ⟨a,b,by unfold three later; decide,n,fun r => n (r _ _ a b)⟩

/-- If restricted to only these four possible descriptions, the local
law becomes just the two missing acceptances. -/
def localRule (w : Words.Sense) :=
  ∀ x y, (x = psalms ∨ x = qumran) → (y = psalms ∨ y = qumran) → w (splice x y)

theorem on_pair (w) (p : w psalms) (q : w qumran) : localRule w ↔ w later ∧ w other := by
  constructor
  · intro h
    exact ⟨later_eq ▸ h _ _ (.inr rfl) (.inl rfl),h _ _ (.inl rfl) (.inr rfl)⟩
  · rintro ⟨a,b⟩ x y (rfl|rfl) (rfl|rfl)
    · exact self _ ▸ p
    · exact b
    · rw [later_eq]
      exact a
    · exact self _ ▸ q

theorem back (w) (p : w psalms) (q : w qumran) (o : w other) : localRule w ↔ w later :=
  (on_pair _ p q).trans ⟨And.left,fun h => ⟨h,o⟩⟩

end Basis.Portfolio
