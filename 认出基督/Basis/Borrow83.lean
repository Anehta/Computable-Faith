import Basis.Adjust83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)


variable (v : Setting)

theorem backTo (aux : DirectText.accept v fee) (f : fragment (pad v))
    (i) (h : DirectText.check v i) : check v i := by
  by_cases c : i ∈ change
  · have child : v.a.goal .t05 := Previous.fifth (v := pad v) f
    simp only [change,List.mem_cons,List.not_mem_nil,or_false] at c
    rcases c with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact fromOld _ h
    · obtain ⟨w,t,g⟩ := (show asks v .formerGlory from h)
      obtain ⟨x,z,_⟩ := (show v.a.goal .t01 from f .t01 (by decide))
      have r : v.a.real w (v.a.essence v.a.father) := (z.2.2.2 v.a.father).symm ▸ z.2.1 w
      exact ⟨w,t,(aux .presence (by decide)) _ _ r,g⟩
    · exact fun w p _ r => h w p r
    · exact small v h
    · intro p u
      have e := child.2.2 p ((aux .sonAlone (by decide)) p _ u)
      subst p
      exact h _ ((f .t14 (by decide)).1 0).1
    · exact fun p t => h p ((aux .license (by decide)) _ t.1)
    · obtain ⟨x,m,_⟩ := (f .t11 (by decide)).1
      exact ⟨x,h x m⟩
    · intro p throne _ i y
      have g : v.a.goal .t19 := f .t19 (by decide)
      have b : v.a.goal .t21 := f .t21 (by decide)
      have e := Option.some.inj (throne.symm.trans g.2.2.1)
      exact h p ((b _ (aux .arrive (by decide))).trans (congrArg some e.symm)) i y
    · exact apostle _ h
    · obtain ⟨j,_,_,g,_⟩ := (f .t27 (by decide)).2
      exact ⟨_,Transport.first v (aux .earlier (by decide)) j g,h⟩
  rw [ordinary v i c]
  exact h

theorem borrow (xs) (h : price xs) : DirectText.menu ⊆ xs ++ fee := by
  apply (DirectText.exact _).mp
  intro w r
  have a : DirectText.accept w fee := fun _ m => r _ (List.mem_append.mpr (.inr m))
  have b : DirectText.accept w xs := fun _ m => r _ (List.mem_append.mpr (.inl m))
  have p := h (pad w) (fun k m => padded _ a k (b k m))
  exact h w (fun i m => backTo w a p _ (b i m))

end Basis.Rooted
