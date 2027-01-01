import Basis.WithTitle
namespace Basis.Freedom
open Canon.Free Variant CloseRead
set_option maxHeartbeats 8000000
set_option maxRecDepth 6300

open Named Applied

abbrev record (h : Hearing) := h.body.story.world.b.v
def pattern (p : Item → Prop) (h : Hearing) := ∀ k ∈ old, (record h).a.goal k ↔ p k
def fixed (h : Hearing) := accept (record h) extras ∧ uniqueName h

theorem judgment (p : Item → Prop) :
    ∃ h, fixed h ∧ (∀ i ∈ bareSet, observe h i) ∧ named h ∧ pattern p h := by
  classical
  let b := fun k => decide (p k)
  exact ⟨trial b J,⟨ready b,sole b J⟩,bare b,title _ (bare b),
    fun k m => (values b k m).trans (iff_of_eq decide_eq_true_eq)⟩

theorem withoutRule (p : Item → Prop) :
    ∃ h, fixed h ∧ pays (see h.body) ∧ ¬named h ∧ pattern p h := by
  classical
  let b := fun k => decide (p k)
  exact ⟨trial b F,⟨ready b,sole b F⟩,short b,(by decide : J ≠ F),
    fun k m => (values b k m).trans (iff_of_eq decide_eq_true_eq)⟩

theorem forces (h : Hearing) (g : ∀ i, observe h i) : (record h).a.goal .t21 := by
  have a (i) : Threefold.test h.body.story i := g (some (.role i))
  apply Nine.history (record h) (a .ascend)
  intro k m
  simp only [Nine.life,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl
  · exact fun _ => a .alive
  · exact a .forever
  · exact a .honor
  · exact a .enter
  · exact a .reign

theorem complete (p : Item → Prop) :
    (∃ h, fixed h ∧ (∀ i, observe h i) ∧ combined h ∧ pattern p h) ↔ p .t21 := by
  constructor
  · rintro ⟨h,_,a,_,q⟩
    exact (q .t21 (by decide)).mp (forces h a)
  · intro r
    classical
    let b := fun k => decide (p k)
    have a := plus b (decide_eq_true r)
    exact ⟨trial b J,⟨ready b,sole b J⟩,a,full _ a,
      fun k m => (values b k m).trans (iff_of_eq decide_eq_true_eq)⟩

theorem count : 2 ^ old.length = 4194304 ∧ 2 ^ (old.length - 1) = 2097152 := by decide

end Basis.Freedom
