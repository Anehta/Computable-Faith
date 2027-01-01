import Basis.TenMore

namespace Basis.TenMore
open Applied Named Threefold Supplement Canon.Existence
set_option maxHeartbeats 7000000
set_option maxRecDepth 8400

variable {α U : Type} {base : Seven.World × U → α → Prop} {goal : Seven.World × U → Prop}

def total (a : Seven.World × U → α → Prop) (t : Seven.World × U → Prop)
    (n : Nat) (l : List α) :=
  let xs := includeA0 (order (Supplement.bill l))
  let given := law (ask (Supplement.ask a))
  let desired := actual (aim (wants t))
  Canon.Enough given desired xs ∧ xs.length = n ∧
    (∀ ys, Canon.Enough given desired ys → n ≤ ys.length) ∧
    ∃ w, (∀ i ∈ xs, given w i) ∧ desired w

theorem addTen {xs n}
    (h : priced base goal n xs) (p : ∃ w, ∀ i, base w i) :
    total base goal (n+10) xs := by
  obtain ⟨good,size,low⟩ := h
  let a := Supplement.ask base
  let t := wants goal
  let paid := Supplement.bill xs
  have old : Canon.Enough a t paid := (normal _ _ _).mp good
  obtain ⟨⟨w,d⟩,b⟩ := p
  have witness (i) : a (everyone w,d) i := by
    cases i with
    | basic j => exact b j
    | more j => exact possible w j
  have y := sufficient a t paid old (fun _ z => z.2)
  have z : (order paid).length + 1 = n+10 := by
    have eq : paid.length+1 = n := by simpa [includeA0,paid] using size
    simp only [order,List.length_append,List.length_map,list.1]
    omega
  have least (l) (k : Canon.Enough (ask a) (aim t) l) : (order paid).length ≤ l.length := by
    have p1 := low _ ((normal _ _ _).mpr (project _ _ _ k))
    rw [includeA0,List.length_cons,List.length_map] at p1
    have p2 := unavoidable _ _ _ k ⟨_,witness⟩
    have len := lengths l
    omega
  obtain ⟨success,quantity,bound⟩ := minimum y least
  let candidate := (decorate (everyone w),d)
  have ok (i) : ask a candidate i := by
    cases i with
    | inl j => exact witness j
    | inr j => exact ready _ _
  have takeAll (j) : law (ask a) (point candidate) j := by
    cases j with
    | none => exact ⟨()⟩
    | some i => exact fun _ => ok i
  exact ⟨success,quantity.trans z,fun _ k => Nat.le_trans (Nat.le_of_eq z.symm) (bound _ k),
    _,fun i _ => takeAll i,success (point candidate) (fun i _ => takeAll i)⟩

theorem completeJoint : total bound complete 126 (Mixed.bill .eighteen) := by
  refine addTen completeCost ⟨(Casebook.embed Variant.good,()),?_⟩
  intro i
  cases i with
  | assumption j => exact Price113.already _ (Basis.Test.witness False) j
  | edge j =>
    cases j with
    | old k => cases k <;> rfl
    | _ => rfl
  | person => rfl
  | right => exact fun _ _ _ _ => trivial

theorem formerJoint : total limited former 110 main := by
  refine addTen partialCost ⟨(Casebook.embed Variant.good,()),?_⟩
  intro i
  cases i with
  | assumption j => exact Casebook.allKeys j
  | edge j =>
    cases j with
    | old k => cases k <;> rfl
    | _ => rfl
  | person => rfl
  | point => exact ⟨rfl,rfl⟩
  | right => exact fun _ _ _ _ => trivial

theorem literaryJoint : total Folio.pay (Folio.want true .eighteen) 101
    (Folio.take true .eighteen) := by
  refine addTen pageCost ⟨(Casebook.embed Variant.good,Passion.accepted),?_⟩
  intro i
  cases i with
  | key j => exact Folio.able _ _ Passion.base ⟨rfl,rfl⟩ j
  | loss => exact fun h => h.elim Bool.false_ne_true (fun v => v.2.2.1 rfl)
  | _ => rfl

end Basis.TenMore
