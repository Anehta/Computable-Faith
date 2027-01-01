import Basis.Outside83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant

def varies := Key.jurisdiction :: modified
def givenOld := DirectText.menu.filter (fun k => decide (k ∉ varies))

theorem inventory : modified.length = 8 ∧ varies.length = 9 ∧ varies.Nodup ∧
    varies ⊆ DirectText.menu ∧ givenOld.length = 75 := by
  refine ⟨rfl,rfl,by decide,?_,rfl⟩
  simp only [varies,modified,List.cons_subset,List.nil_subset,and_true]
  repeat' first | constructor | decide

theorem stable (v) (h : accept v menu) (k) (m : k ∈ DirectText.menu)
    (n : k ∉ varies) : DirectText.check v k := by
  have a : k ∈ menu :=
    (mem _).mpr ⟨m,by rintro rfl; exact n (by decide)⟩
  cases c : DirectText.mark k with
  | contained => exact DirectText.restore _ _ m c (all v h)
  | context =>
    rcases DirectText.contexts _ c with rfl|rfl
    · exact (n (by decide)).elim
    exact h .dedicated (by decide)
  | extra =>
    have e := (DirectText.contains _).mpr ⟨m,c⟩
    have b : k ∉ change := by
      intro y
      simp only [change,List.mem_cons,List.not_mem_nil,or_false] at y
      rcases y with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
        first | exact (n (by decide)).elim | contradiction
    rw [← ordinary v k b]
    exact h k a

theorem follows (v) (h : accept v menu) (p : DirectText.check v .arrive) :
    DirectText.check v .jurisdiction := by
  intro who seat i _
  have eq := Option.some.inj ((throne v h _ p).symm.trans seat)
  exact eq ▸ (twenty v h).1 i

theorem pattern (s : Key → Prop) :
    (∃ v, accept v menu ∧ ∀ i ∈ DirectText.menu, DirectText.check v i ↔ s i) ↔
    ((∀ i ∈ givenOld, s i) ∧ (s .arrive → s .jurisdiction)) := by
  constructor
  · rintro ⟨v,a,b⟩
    constructor
    · intro i m
      simp [givenOld] at m
      exact (b i m.1).mp (stable v a _ m.1 m.2)
    exact fun f => (b _ (by decide)).mp (follows _ a ((b _ (by decide)).mpr f))
  rintro ⟨u,b⟩
  refine ⟨_,stays s,?_⟩
  intro i m
  by_cases n : i ∈ varies
  · rcases List.mem_cons.mp n with rfl|t
    · exact (kingOld s).trans ⟨fun g => g.elim b id,Or.inr⟩
    exact switches s i t
  exact iff_of_true (stable _ (stays s) i m n) (u i (by simp [givenOld,m,n]))

theorem difference (xs) (m : xs ⊆ DirectText.menu) :
    (∀ v, accept v menu → DirectText.accept v xs → DirectText.accept v DirectText.menu)
      ↔ modified ⊆ xs := by
  constructor
  · intro h i a
    apply Classical.byContradiction
    intro e
    have c : i ≠ .jurisdiction := by rintro rfl; exact absurd a (by decide)
    obtain ⟨v,t,p⟩ := (pattern (fun j => j ≠ i)).mpr
      ⟨fun j g => by
        rintro rfl
        simp [givenOld,varies,a] at g,fun _ => Ne.symm c⟩
    have b := inventory.2.2.2.1 (List.mem_cons_of_mem _ a)
    exact (p i b).mp (h v t (fun j g => (p j (m g)).mpr
      (by rintro rfl; exact e g)) _ b) rfl
  intro u v h old k g
  by_cases a : k ∈ varies
  · rcases List.mem_cons.mp a with rfl|e
    · exact follows v h (old .arrive (u (by decide)))
    exact old k (u e)
  exact stable v h k g a

theorem strictly : (∀ v, DirectText.accept v DirectText.menu → accept v menu) ∧
    (∃ v, accept v menu ∧ ¬DirectText.accept v DirectText.menu) := by
  refine ⟨before,_,stays (fun _ => False),?_⟩
  exact fun h => (switches _ _ (by decide : Key.presence ∈ modified)).mp
    (h _ (by decide))

end Basis.Rooted
