import Logos.Convergence

/-!
A world is a whole possible history. A past view identifies histories only
up to an initial record. This is a relative notion of open alternatives.
Neither causal determinism nor a theory of human responsibility is defined
by it. A truthful announcement interacting with a response is a *different*
mathematical problem from private knowledge of a history.
-/
namespace Logos.Foreknowledge
open Information

universe u v w z
variable {H : Type u} {View : Type v} {Sight : Type w} {A : Type z}

def Alternatives (past : H → View) (act : H → A) :=
  ∃ h k, past h = past k ∧ act h ≠ act k

theorem open_iff (past : H → View) (act : H → A) (fallback : A) :
    Alternatives past act ↔ ¬ Factors past act := by
  rw [identifiable_iff _ _ fallback]
  constructor
  · rintro ⟨h,k,same,diff⟩ readout
    exact diff (readout h k same)
  · intro no
    apply Classical.byContradiction
    intro none
    exact no (fun h k same => Classical.byContradiction fun d => none ⟨h,k,same,d⟩)

/-- A privately known choice can vary among histories with the same past
exactly when the observer can distinguish more than this past determines. -/
theorem known_but_open (past : H → View) (see : H → Sight) (fallback : Sight) :
    (∃ act : H → Bool, Factors see act ∧ Alternatives past act) ↔
      ¬ Factors past see := by
  constructor
  · rintro ⟨act,known,h,k,e,ne⟩ given
    exact ne (constant_on_fibers known (constant_on_fibers given e))
  · intro more
    classical
    obtain ⟨h,k,e,ne⟩ := (open_iff past see fallback).mpr more
    let check := fun a => decide (a = see h)
    exact ⟨fun m => check (see m),⟨check,fun _ => rfl⟩,h,k,e,by simp [check,Ne.symm ne]⟩

theorem same_information {past : H → View} {see : H → Sight} {act : H → A}
    (publicly : Factors past see) (knows : Factors see act) :
    ¬ Alternatives past act :=
  fun ⟨_,_,e,d⟩ => d (constant_on_fibers knows (constant_on_fibers publicly e))

theorem private_example :
    Attributes.AllQuestions (id : Bool → Bool) ∧
    Factors (id : Bool → Bool) id ∧ Alternatives (fun _ => ()) (id : Bool → Bool) :=
  ⟨fun t => ⟨t,fun _ => rfl⟩,⟨id,fun _ => rfl⟩,false,true,rfl,by decide⟩

/-- Forecasts are assumed correct. The responding agent observes only
the disclosed part of the forecast. The resulting action must agree
with the very forecast used to compute the signal. -/
def Consistent (disclose : A → Sight) (respond : Sight → A) (a : A) :=
  respond (disclose a) = a

def Silent (disclose : A → Sight) := ∀ i j, disclose i = disclose j

theorem silence_suffices (disclose : A → Sight) (a : A)
    (silent : Silent disclose) (f : Sight → A) :
    ExactlyOne (Consistent disclose f) := by
  refine ⟨f (disclose a),congrArg f (silent _ _),?_⟩
  intro b fixed
  exact fixed.symm.trans (congrArg f (silent b a))

theorem opposite_response (disclose : A → Sight) {a b : A}
    (distinguish : disclose a ≠ disclose b) :
    ∃ f, ∀ x, ¬ Consistent disclose f x := by
  classical
  refine ⟨fun s => if s = disclose a then b else a,?_⟩
  intro x h
  simp only [Consistent] at h
  by_cases e : disclose x = disclose a
  · rw [if_pos e] at h; subst x; exact distinguish e.symm
  · rw [if_neg e] at h; subst x; exact e rfl

theorem universal_iff (disclose : A → Sight) (a : A) :
    (∀ f, ∃ x, Consistent disclose f x) ↔ Silent disclose := by
  constructor
  · intro universal i j
    apply Classical.byContradiction
    intro different
    obtain ⟨f,no⟩ := opposite_response disclose different
    obtain ⟨x,h⟩ := universal f
    exact no x h
  · intro silent f
    obtain ⟨x,h,_⟩ := silence_suffices disclose a silent f
    exact ⟨x,h⟩

/-- Even a fully revealed forecast is compatible with many *particular*
responses. Universal quantification over possible responders mattered. -/
theorem full_disclosure (a : A) :
    ExactlyOne (Consistent id (fun _ : A => a)) ∧ (∀ x : A, Consistent id id x) ∧
    ¬ ∃ x, Consistent id Bool.not x := by
  refine ⟨⟨a,rfl,fun _ h => Eq.symm h⟩,fun _ => rfl,?_⟩
  rintro ⟨b,h⟩
  cases b <;> contradiction

end Logos.Foreknowledge
