import Basis.TrialRanges

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

/- Every slot is a situation and a possible assertion. No statistical
assumptions. No names or titles occur in the general criterion.
"Available" means available without losing any separately valued good. -/
abbrev Plan (I : Type) := I → Prop

variable {I : Type} (p : Plan I) (allowed : Plan I → Prop)
def delete (i : I) : Plan I := fun j => p j ∧ j ≠ i
def better (t r : Plan I) :=
  (∀ j, p j → t j → r j) ∧
  (∀ j, r j → ¬t j → p j) ∧
  (∃ j, p j ∧ ¬t j ∧ ¬r j)
def efficient (t : Plan I) := ∀ r, allowed r → ¬better p t r
def guarantee (i : I) := ∀ t, efficient p allowed t → p i → t i

theorem cut (i : I) (t : Plan I) (a : p i) (d : ¬t i) :
    better p t (delete p i) := by
  exact ⟨fun j q h => ⟨q,fun z => d (z ▸ h)⟩,fun _ h _ => h.1,
    i,a,d,fun h => h.2 rfl⟩

/- Assign a true value to every assertion except the one under
challenge, and a false value to every new assertion. Any effective
improvement must now be exactly the deletion of that one slot. -/
theorem uniqueEdit (i) (r) (g : better p (delete p i) r) :
    r = delete p i := by
  obtain ⟨preserve,avoid,j,a,b,c⟩ := g
  have e : j = i := Classical.byContradiction (fun h => b ⟨a,h⟩)
  subst j
  funext k
  apply propext
  constructor
  · intro h
    by_cases t : delete p i k
    · exact t
    exact ⟨avoid _ h t,fun eq => c (eq ▸ h)⟩
  exact fun t => preserve _ t.1 t

theorem blocked (i) (d : ¬allowed (delete p i)) :
    efficient p allowed (delete p i) :=
  fun r a g => d ((uniqueEdit p i r g) ▸ a)

theorem criterion (i : I) :
    guarantee p allowed i ↔ (p i → allowed (delete p i)) := by
  constructor
  · intro h a
    exact Classical.byContradiction (fun d =>
      (h _ (blocked p allowed i d) a).2 rfl)
  intro h t e a
  exact Classical.byContradiction (fun d => e _ (h a) (cut p _ _ a d))

theorem sound : efficient p allowed p :=
  fun _ _ ⟨_,_,_,a,n,_⟩ => n a

theorem two (i) (a : p i) (d : ¬allowed (delete p i)) :
    ∃ t u, efficient p allowed t ∧ efficient p allowed u ∧ t i ∧ ¬u i ∧
      ∀ k, k ≠ i → (t k ↔ u k) :=
  ⟨p,delete p i,sound p allowed,blocked _ _ _ d,a,fun h => h.2 rfl,
    fun _ n => ⟨fun h => ⟨h,n⟩,And.left⟩⟩

theorem everywhere :
    (∀ t, efficient p allowed t → ∀ i, p i → t i) ↔
    ∀ i, p i → allowed (delete p i) :=
  ⟨fun h i => (criterion _ _ _).mp (fun t e => h t e i),
   fun h t e i => (criterion _ _ i).mpr (h i) t e⟩

end Basis.Correction
