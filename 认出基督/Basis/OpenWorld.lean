import Basis.Voice
import Basis.Weaker
import Basis.Variant

/-!
A tempting shortcut is valid in a typed diagram. The price is that the
name already denotes someone in P. Show exactly when that shortcut extends
to a larger population. Then give an alternative procedure for *locating*
the public name via an accepted reading, before restricting it to P.
-/
namespace Basis.OpenWorld
open Voice

variable {D X : Type} (showAs : D → X) (word : D) (human : X → Prop)
def listed (x : X) := ∃ p, showAs p = x

def uniqueBearer := ∀ p, human (showAs p) → p = word

theorem price (one : uniqueBearer showAs word human) (x : X) (h : human x) :
    x = showAs word ↔ listed showAs x := by
  constructor
  · exact fun e => ⟨word,e.symm⟩
  · rintro ⟨p,rfl⟩
    exact congrArg showAs (one _ h)

/-- A three-person roster plus as many ordinary people as desired. -/
def inSkin : Sum Variant.Position Nat → Prop
  | .inl p => p = Variant.J
  | .inr _ => True

theorem outsider (n : Nat) :
    uniqueBearer Sum.inl Variant.J inSkin ∧ inSkin (.inl Variant.J) ∧ inSkin (.inr n) ∧
    ¬ listed Sum.inl (Sum.inr n : Sum Variant.Position Nat) ∧
    (Sum.inr n : Sum Variant.Position Nat) ≠ Sum.inl Variant.J :=
  ⟨(fun _ h => h),rfl,trivial,(fun ⟨_,e⟩ => by cases e),by simp⟩

/-- No "the named person is divine" is taken as an input. Instead one
pays separately for a story, a map of its characters into the world,
and the accuracy of the two anchors. If no such map is warranted the
conclusion stays at the level of the story. -/
theorem locate {S : Type} (s : Reading S) (h : accepts s steps)
    (realization : S → X) (x : X)
    (w : realization s.word = showAs word) (j : realization s.jesus = x) :
    x = showAs word ∧ listed showAs x := by
  have eq := referents s (match_sentences s h) realization _ _ w j
  exact ⟨eq.symm,word,eq⟩

variable (v : Setting)

def birthHuman := ∀ p, v.a.named v.a.delivered = some p →
  ∃ t, v.a.bears p v.a.humanity t

theorem human_name (named : asks v .namesake) (birth : birthHuman v)
    (inc : asks v .assumes) (role : asks v .sonAlone) (one : asks v .onlySon) :
    v.a.jesus = v.a.word := by
  obtain ⟨t,h⟩ := birth _ named
  exact one _ _ (role _ t h) (Saving.born inc role)

theorem conditional (same : asks v .sameChild) (named : asks v .namesake)
    (inc : asks v .assumes) (role : asks v .sonAlone) (one : asks v .onlySon) :
    birthHuman v ↔ asks v .childWord := by
  have e : v.a.conceived = v.a.delivered := same
  constructor
  · intro birth
    have id := human_name _ named birth inc role one
    exact (congrArg v.a.named e).trans (named.trans (congrArg some id))
  · intro a p eq
    have id := Option.some.inj (eq.symm.trans ((congrArg v.a.named e).symm.trans a))
    exact ⟨_,id.symm ▸ inc _ (Nat.le_refl _)⟩

theorem child {S : Type} (s : Reading S) (h : accepts s steps)
    (meaning : S → v.a.P) (wordOK : meaning s.word = v.a.word)
    (nameOK : meaning s.jesus = v.a.jesus)
    (same : asks v .sameChild) (named : asks v .namesake) : asks v .childWord := by
  have eq := referents _ (match_sentences _ h) meaning _ _ wordOK nameOK
  exact (congrArg v.a.named same).trans (named.trans (congrArg some eq.symm))

end Basis.OpenWorld
