import Basis.Redact

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

variable {I S : Type} (p : Plan I)
variable (obs : I → S)

def withdraw (s : S) : Plan I := fun i => p i ∧ obs i ≠ s
def individual (i : I) := ∀ j, p j → obs j = obs i → j = i
def optionSet (r : Plan I) := r = p ∨ ∃ s, r = withdraw p obs s
def hasEdits (allowed : Plan I → Prop) := ∀ s, allowed (withdraw p obs s)

theorem one (i) (a : individual p obs i) :
    withdraw p obs (obs i) = delete p i := by
  funext j; apply propext
  exact ⟨fun g => ⟨g.1,fun d => g.2 (congrArg obs d)⟩,
    fun h => ⟨h.1,fun e => h.2 (a j h.1 e)⟩⟩

theorem possibleEdit (i) (h : p i) :
    optionSet p obs (delete p i) ↔ individual p obs i := by
  constructor
  · rintro (e|⟨s,e⟩)
    · have g : delete p i i := e.symm ▸ h
      exact (g.2 rfl).elim
    have x : obs i = s := by
      apply Classical.byContradiction
      intro n
      have y : withdraw p obs s i := ⟨h,n⟩
      have g : delete p i i := e.symm ▸ y
      exact g.2 rfl
    intro j g q
    apply Classical.byContradiction
    intro n
    have d : delete p i j := ⟨g,n⟩
    have w : withdraw p obs s j := e ▸ d
    exact w.2 (q.trans x)
  exact fun g => .inr ⟨obs i,(one p obs i g).symm⟩

theorem signal (i) (a : p i) :
    guarantee p (optionSet p obs) i ↔ individual p obs i := by
  rw [criterion,imp_iff_right a,possibleEdit p obs i a]

theorem compatible (t : Plan I) :
    efficient p (optionSet p obs) t ↔
      ∀ i, p i → ∃ j, obs j = obs i ∧ p j ∧ t j := by
  constructor
  · intro h i a
    apply Classical.byContradiction
    intro b
    refine h _ (.inr ⟨obs i,rfl⟩) ⟨?_,fun _ g _ => g.1,i,a,?_,fun g => g.2 rfl⟩
    · exact fun j g q => ⟨g,fun u => b ⟨j,u,g,q⟩⟩
    exact fun e => b ⟨i,rfl,a,e⟩
  rintro h r (rfl|⟨s,rfl⟩) ⟨g,_,i,a,_,c⟩
  · exact c a
  obtain ⟨j,d,e,f⟩ := h i a
  exact c ⟨a,fun b => (g _ e f).2 (d.trans b)⟩

theorem attainable (i) (h : individual p obs i) (allowed)
    (a : hasEdits p obs allowed) :
    guarantee p allowed i :=
  (criterion p allowed i).mpr (fun _ => (one p obs i h) ▸ a (obs i))

theorem restricted (allowed : Plan I → Prop) (i)
    (h : ∀ r, allowed r → optionSet p obs r) (a : p i) :
    guarantee p allowed i → individual p obs i :=
  fun g => (possibleEdit _ _ _ a).mp (h _ ((criterion _ _ _).mp g a))

/- Perfect observation alone does not supply an alternative or justify
excluding choices. Both are separate from what is asserted. -/
def values (t : Plan I) (preferred : Plan I → Prop) := ∀ r, better p t r → preferred r
def rational (allowed preferred : Plan I → Prop) := ∀ r, allowed r → ¬preferred r

theorem factor (allowed) (t) :
    efficient p allowed t ↔
      ∃ preferred, values p t preferred ∧ rational allowed preferred := by
  constructor
  · exact fun h => ⟨better p t,fun _ g => g,h⟩
  exact fun ⟨_,a,b⟩ r m g => b r m (a r g)

end Basis.Correction
