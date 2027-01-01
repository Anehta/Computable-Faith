import Basis.Refund88
import Basis.Reopened

namespace Basis.Joined88
open CloseRead Seven Casebook
open Variant Cert
set_option maxHeartbeats 6500000
set_option maxRecDepth 6700

def pay (w : World) : Fee → Prop
  | .assumption k => check w.b.v k
  | i => Casebook.pay w i

abbrev target := goal .lord .eighteen

theorem required (xs) (h : Canon.Enough pay target xs) : Fee.assumption .penitent ∈ xs := by
  apply Classical.byContradiction
  intro nope
  have given : ∀ i ∈ xs, pay (embed w_penitent) i := by
    intro i m
    cases i with
    | assumption k => exact testTurn k (by rintro rfl; exact nope m)
    | edge j =>
      cases j with
      | old k => cases k <;> rfl
      | _ => rfl
    | person => rfl
    | right => exact fun _ _ _ _ => trivial
    | point => exact ⟨rfl,rfl⟩
  obtain ⟨_,_,_,_,bad,_⟩ := (h _ given).2.1 .t29 (by decide)
  exact bad

theorem old (xs) (h : Canon.Enough pay target xs) :
    Canon.Enough Casebook.pay target (.assumption .sameChild :: .assumption .justOne :: xs) := by
  intro w s
  have rest (k) (p : Fee.assumption k ∈ xs) : Short.useAt w.b.v k :=
    s (.assumption k) (by simp [p])
  apply h
  intro i m
  cases i with
  | assumption k =>
    refine weaken _ _ (rest _ m) (s (.assumption .sameChild) (by simp))
      (s (.assumption .justOne) (by simp)) ?_
    rintro rfl
    obtain ⟨i,r,q⟩ := (show asks w.b.v .penitent from rest _ (required _ h))
    exact ⟨i,rest _ m i r q⟩
  | _ => exact s _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ m))

def order := Fee.right :: Fee.assumption .lordName ::
    (CloseRead.menu.map Fee.assumption ++ (Seven.first .eighteen).map Fee.edge)

theorem size : order.length = 92 ∧ (take .lord .eighteen).length = 94 := ⟨rfl,rfl⟩

theorem low (xs) (h : Canon.Enough pay target xs) : order.length ≤ xs.length := by
  have p := (optimal .lord .eighteen).2.2 _ (old _ h)
  rw [size.2,List.length_cons,List.length_cons] at p
  rw [size.1]
  omega

theorem high : Canon.Enough pay target order := by
  intro w s
  have facts : accept w.b.v CloseRead.menu := fun k m =>
    s (.assumption k) (by simp [order,m])
  have f := CloseRead.all _ facts
  have j := (f .t25 (by decide)).2.1.1
  have e : title w .eighteen :=
    identify w .eighteen ⟨_,f .t21 (by decide)⟩ (· ∈ Seven.first .eighteen)
      (fun x m => s (.edge x) (by simp [order,m]))
      ((modes _ _).mpr ⟨_,first_in _,fun _ a => a⟩)
  exact ⟨e,f,s (.assumption .lordName) (by simp [order]) _ j,s .right (by simp [order]) _ j⟩

theorem haveAll : ∀ i, pay (embed good) i := by
  intro i
  cases i with
  | assumption j =>
    exact weaken _ _ (allKeys j) (allKeys .sameChild) (allKeys .justOne) (fun _ => ⟨i0,rfl⟩)
  | edge j =>
    cases j with
    | old k => cases k <;> rfl
    | _ => rfl
  | person => rfl
  | point => exact ⟨rfl,rfl⟩
  | right => exact fun _ _ _ _ => trivial

def base (a : World × Unit) := pay a.1

theorem work : Supplement.priced base Supplement.former 98 order := by
  refine Supplement.price _ _ _ ?_ ⟨(embed good,()),haveAll⟩ (fun _ g => low _ (fun w => g (w,())))
  rintro ⟨w,_⟩ s
  have h := high w.world s
  have p : accept w.world.b.v CloseRead.menu :=
    fun k g => s (.assumption k) (by simp [order,g])
  have u := (after _ p).2
  exact ⟨h,h.1,u _ (Nat.le_refl _),p .permanent (by decide)⟩

theorem titlePrice : TenMore.total base Supplement.former 108 order :=
  TenMore.addTen work ⟨(embed good,()),haveAll⟩

end Basis.Joined88
