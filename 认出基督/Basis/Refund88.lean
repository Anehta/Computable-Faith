import Basis.Answer88
namespace Basis.CloseRead
open Canon.Free Previous Logos
set_option maxHeartbeats 6500000
set_option maxRecDepth 6000

def restore := Short.menu.filter (fun k => decide (Inverse.mark k = .extra ∧ k ∉ extras))

theorem restored : restore = [Key.sameChild,Key.given,Key.raiseGoal,Key.divineBearer,Key.twoKinds,
  Key.divinity,Key.trulyDead,Key.honor,Key.installation,Key.succession,
  Key.justOne,Key.revere,Key.praise,Key.sourceText,Key.noExile,Key.inhabit,
  Key.noTears,Key.noDeath] := rfl

theorem sizes : restore.length = 18 ∧ restore.Nodup ∧
    extras.length = 22 ∧ extras.Nodup :=
  ⟨rfl,Short.size.2.filter _,rfl,size.2.1.filter _⟩

theorem old_mem (k) : k ∈ restore ↔
    k ∈ Short.menu ∧ Inverse.mark k = .extra ∧ k ∉ extras := by simp [restore]

theorem miss (k) (m : k ∈ restore) :
    ∃ v, accept v menu ∧ ¬Short.useAt v k ∧ ∀ i ∈ Short.menu, i ≠ k → Short.useAt v i := by
  obtain ⟨g,e,n⟩ := (old_mem k).mp m
  obtain ⟨v,f,no,rest⟩ := Refund.extra_loss g e
  refine ⟨v,(balance v).mpr ⟨f,?_⟩,no,rest⟩
  intro i a
  obtain ⟨w,d,_⟩ := unchanged _ a
  rw [same _ _ d]
  exact rest i w (by rintro rfl; exact n a)

theorem difference (xs) (m : xs ⊆ Short.menu) :
    (∀ v, accept v menu → Short.allows v xs → Short.allows v Short.menu) ↔ restore ⊆ xs := by
  constructor
  · intro h k a
    obtain ⟨v,t,no,r⟩ := miss k a
    apply Classical.byContradiction
    intro n
    exact no (h v t (fun i g => r i (m g) (by rintro rfl; exact n g)) k ((old_mem _).mp a).1)
  · intro g v p h
    obtain ⟨f,r⟩ := (balance v).mp p
    refine (Refund.balance v).mpr ⟨f,?_⟩
    intro i c m
    by_cases j : i ∈ extras
    · rw [← same _ _ (unchanged _ j).2.1]
      exact r i j
    · exact h i (g ((old_mem _).mpr ⟨m,c,j⟩))

theorem strictly : (∀ v, Short.allows v Short.menu → accept v menu) ∧
    (∃ v, accept v menu ∧ ¬Short.allows v Short.menu) := by
  obtain ⟨v,p,n,_⟩ := miss .sameChild (by rw [restored]; decide)
  exact ⟨before,v,p,fun s => n (s .sameChild (by decide))⟩

theorem realized : ∃ v, accept v menu ∧ fragment v ∧ v.a.goal .t05 := by
  obtain ⟨v,p,_⟩ := strictly.2
  exact ⟨v,p,all v p,child v p⟩

end Basis.CloseRead
