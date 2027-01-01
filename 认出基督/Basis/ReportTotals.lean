import Basis.JointReport

namespace Basis.Christmas
open Bethlehem LastDay LateCheck
open Appointment (Fact son past out peer)
set_option maxHeartbeats 9500000
set_option maxRecDepth 7300

open Canon.Existence (includeA0 law minimum normal)
open Previous (fragment)
open UseTogether (full)

theorem v22 : need DirectText.check fragment :=
  ⟨old22,UseTogether.local84.2.2.2,fun _ h => h .t21 (by decide)⟩
theorem v31 : need Role.check full :=
  ⟨old31,Role.every,fun _ h => h .t21⟩

theorem exact22 (u xs) :
    enough DirectText.check fragment u xs ↔
      DirectText.menu ⊆ xs.filterMap onlyLeft ∧ route u (xs.filterMap onlyRight) :=
  (exact _ _ v22 _ _).trans (and_congr_left' (DirectText.exact _))

theorem exact31 (u xs) :
    enough Role.check full u xs ↔
      (Role.menu ⊆ xs.filterMap onlyLeft ∨ Role.otherMenu ⊆ xs.filterMap onlyLeft) ∧
        route u (xs.filterMap onlyRight) :=
  (exact _ _ v31 _ _).trans (and_congr_left' ((Role.exact _).trans (Role.alternatives _)))

def cost (p g f u) (n : Nat) :=
  Canon.Enough (law (pay p)) (Canon.Existence.actual (aim g u)) (includeA0 (bill f branch)) ∧
  (includeA0 (bill f branch)).length = n ∧
  (∀ ys, Canon.Enough (law (pay p)) (Canon.Existence.actual (aim g u)) ys → n ≤ ys.length) ∧
  Canon.Enough (law (pay p)) (Canon.Existence.actual (aim g false)) (includeA0 (bill f withName)) ∧
  (includeA0 (bill f withName)).length = n+1 ∧
  (∀ ys, Canon.Enough (law (pay p)) (Canon.Existence.actual (aim g u)) ys →
    ¬links ⊆ (ys.filterMap id).filterMap onlyRight → u = false ∧ n+1 ≤ ys.length)

theorem amount (p g) (c : need p g) (f) (u) (old : Canon.Enough p g f)
    (n : ∀ ys, Canon.Enough p g ys → f.length ≤ ys.length) :
    cost p g f u (f.length+12) := by
  obtain ⟨e,d,s,r,q,t⟩ := amounts _ _ c u f old n
  obtain ⟨a,b,k⟩ := minimum e (fun _ h => by rw [s]; exact q _ h)
  rw [s] at b k
  refine ⟨a,b,k,(normal _ _ _).mpr d,?_,?_⟩
  · simp [includeA0,r]
  · intro ys h loss
    obtain ⟨y,z⟩ := t _ ((Canon.Existence.price _ _ _).mp h).2 loss
    exact ⟨y,Nat.le_trans (Nat.succ_le_succ z) (Canon.Existence.below _ h)⟩

theorem cost22 (u) : cost DirectText.check fragment DirectText.menu u 96 :=
  amount _ _ v22 _ _ DirectText.all
    (fun _ h => (Canon.compare DirectText.size.2.1 ((DirectText.exact _).mp h)).1)

theorem cost31 (u) : cost Role.check full Role.menu u 113 ∧
    cost Role.check full Role.otherMenu u 113 :=
  ⟨amount _ _ v31 _ _ Role.high (fun _ h => (Role.optimum.2.2 _ h).1),
    amount _ _ v31 _ _ Role.optimum.2.1 (fun _ h => (Role.optimum.2.2 _ h).1)⟩

theorem simultaneous : ∃ w, (civil w).a.Full ∧ text w ∧ sole w ∧
    (∀ j, pay Role.check w j) ∧ ∀ j, pay DirectText.check w j := by
  refine ⟨agreement,realized.1,shown _ (fun _ _ => realized.2.1 _),realized.2.2,?_,?_⟩
  · rintro (k|j)
    · exact Role.every k
    cases j with
    | record k => exact fun _ => realized.2.1 k
    | identify => exact fun _ _ a => Option.some.inj a
    | time k => exact fun _ => stored .word True (by decide) (.time k) (by intro h; contradiction)
  · rintro (k|j)
    · exact UseTogether.local84.2.2.2 k
    cases j with
    | record k => exact fun _ => realized.2.1 k
    | identify => exact fun _ _ a => Option.some.inj a
    | time k => exact fun _ => stored .word True (by decide) (.time k) (by intro h; contradiction)

end Basis.Christmas
