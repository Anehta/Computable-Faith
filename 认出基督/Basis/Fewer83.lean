import Basis.Reprice83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant

def back (k) := ∀ v, fragment v → check v k
def withRest (k) := ∀ v, fragment v → (∀ i ∈ menu, i ≠ k → check v i) → check v k
def lost (k) := ∃ v, fragment v ∧ ¬check v k ∧ ∀ i ∈ menu, i ≠ k → check v i
def timedLost (k) := ∃ v, fragment v ∧ v.a.ascent ≤ v.a.coming ∧ ¬check v k ∧
    ∀ i ∈ menu, i ≠ k → check v i
def modified := [Key.earlier,Key.presence,Key.license,Key.embodied,Key.covered,Key.arrive,Key.apostle,Key.firstField]

variable (v : Setting)

theorem firstMember (f : fragment v) (h : network v) : v.a.member v.a.first := by
  obtain ⟨i,_,_,m,_⟩ := (f .t27 (by decide)).2
  exact initial v h i m

theorem humanity (f : fragment v) (h : check v .sonAlone) : human v := by
  intro p b
  exact ((fifth f).2.2 _ (h p _ b)).symm ▸ (f .t14 (by decide)).2.2.1

theorem passed (f : fragment v) (h : DirectText.check v .license)
    (g : DirectText.check v .sonAlone) (k) (m : k ∈ menu) (p : DirectText.check v k) :
    check v k := by
  by_cases c : k ∈ change
  · simp only [change,List.mem_cons,List.not_mem_nil,or_false] at c
    rcases c with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact fromOld v p
    · exact restore v _ m rfl f
    · exact restore v _ m rfl f
    · exact small v p
    · exact humanity _ f g
    · exact fun q a => p q (h _ a.1)
    · obtain ⟨i,w,_⟩ := (f .t11 (by decide)).1
      exact ⟨i,p i w⟩
    · exact restore v _ m rfl f
    · exact apostle _ p
    · exact restore v _ m rfl f
  rw [ordinary v k c]
  exact p

theorem before (h : DirectText.accept v DirectText.menu) : accept v menu :=
  fun k m => passed v (DirectText.all _ h) (h .license (by decide)) (h .sonAlone (by decide))
    _ m (h k ((mem _).mp m).1)

theorem complete (k) : check good k := by
  by_cases m : k ∈ change
  · exact before _ (fun j _ => DirectText.complete j) k (size.2.2.2 m)
  rw [ordinary _ _ m]
  exact DirectText.complete _

theorem transfer (k) (m : k ∈ extras) (b : k ≠ .embodied) (c : k ≠ .covered)
    (d : k ≠ .sonAlone) (z : k ≠ .earlier) : timedLost k := by
  have a : k ∈ DirectText.extras ∧ k ∉ change ∧ k ≠ .license := by
    rw [items] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      first | contradiction | rw [DirectText.items]; decide
  obtain ⟨w,f,no,s⟩ := DirectText.extra_loss _ a.1
  have ne : Key.arrive ≠ k := by
    rintro rfl
    exact absurd m (by rw [items]; decide)
  refine ⟨w,f,s .arrive (by decide) ne,by rwa [ordinary w k a.2.1],?_⟩
  exact fun i h e => passed w f (s _ (by decide) (Ne.symm a.2.2)) (s _ (by decide) (Ne.symm d))
    _ h (s i ((mem _).mp h).1 e)

theorem pick (k : Key) (f : fragment v) (no : ¬check v k)
    (h : ∀ i ∈ extras, i ≠ k → check v i) (b : check v .license)
    (l : check v .apostle) (d : check v .dedicated)
    (t : v.a.ascent ≤ v.a.coming) : timedLost k := by
  refine ⟨v,f,t,no,?_⟩
  intro i g n
  cases c : mark i with
  | contained => exact restore _ _ g c f
  | extra => exact h i ((contains i).mpr ⟨g,c⟩) n
  | context =>
    have j := which _ c
    simp only [contexts,List.mem_cons,List.not_mem_nil,or_false] at j
    rcases j with rfl|rfl|rfl
    · exact b
    · exact l
    · exact d

end Basis.Rooted
