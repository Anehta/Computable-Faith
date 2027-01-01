import Basis.ReportBill
import Basis.Other101

/-!
The combined question can impose that the named person is on the throne
arbitrarily late. To obtain a genuine lower bound even for an injective
roll, compare the original answers with answers on such settings.
-/
namespace Basis.LateCheck
open Canon.Free Previous Logos
open UseTogether (full)
set_option maxHeartbeats 12900000
set_option maxRecDepth 8500

abbrev Pay := Setting → Key → Prop
abbrev Goal := Setting → Prop
def ends (v : Setting) := ∃ n, ∀ t, n ≤ t → v.a.throne t = some v.a.jesus
def late (pay : Pay) (g : Goal) (xs : List Key) :=
  ∀ v, ends v → (∀ k ∈ xs, pay v k) → g v
def same (pay : Pay) (g : Goal) :=
  ∀ xs, late pay g xs → Canon.Enough pay g xs
variable (v : Setting)

abbrev steady : Setting := {v with a := {v.a with
  throne := fun t => if v.a.ascent ≤ t then some v.a.jesus else none
  judges := fun p i => v.a.judges p i ∨
    (p = v.a.jesus ∧ v.a.ascent ≤ v.a.coming ∧ (v.a.live i ∨ v.a.raised i)) }}

theorem holds : (steady v).a.goal .t21 :=
  fun _ h => if_pos h

theorem existsEnd : ends (steady v) := ⟨_,holds v⟩

theorem judges : asks (steady v) .jurisdiction := by
  intro p c i l
  by_cases m : v.a.ascent ≤ v.a.coming
  · exact .inr ⟨Option.some.inj (c.symm.trans (if_pos m)),m,l⟩
  have d : none = some p := (if_neg m).symm.trans c
  contradiction

theorem continues : DirectText.check (steady v) .succession := by
  intro p t g u _
  exact (holds v _ (Nat.le.step g)).trans ((holds v t g).symm.trans u)

theorem basic (s : Source.four v) : Source.four (steady v) := by
  intro q i
  apply s q
  cases i with
  | actual t => exact @Source.Test.actual v.a t
  | positive _ g => exact .positive _ g
  | discerns x y => exact @Source.Test.discerns v.a x y
  | offers x y => exact @Source.Test.offers v.a x y

theorem keep22 (k) (h : DirectText.check v k) : DirectText.check (steady v) k := by
  by_cases b : k = .installation
  · subst k; exact fun _ => holds v _ (Nat.le_refl _)
  by_cases c : k = .jurisdiction
  · subst k; exact judges v
  by_cases f : k = .succession
  · subst k; exact continues v
  by_cases m : k = .meet
  · subst k; exact basic v h
  cases k <;> rename_i r <;> cases r <;> first | exact h | contradiction

theorem keep31 (k) (h : Role.check v k) : Role.check (steady v) k := by
  by_cases b : k = .installation
  · subst k; exact fun _ => holds v _ (Nat.le_refl _)
  by_cases c : k = .jurisdiction
  · subst k; exact judges v
  by_cases f : k = .succession
  · subst k; exact continues v
  by_cases m : k = .meet
  · subst k; exact basic v h
  cases k <;> rename_i r <;> cases r <;> first | exact h | contradiction

theorem back19 (p : DirectText.check v .installation) (h : (steady v).a.goal .t19) :
    v.a.goal .t19 := ⟨h.1,h.2.1,p h.2.1,h.2.2.2⟩

theorem back20 (j : asks v .jurisdiction) (r : v.a.goal .t21) (h : (steady v).a.goal .t20) :
    v.a.goal .t20 := by
  have a (i) : v.a.judges v.a.jesus i :=
    (h.1 i).elim id (fun b => j _ (r _ b.2.1) i b.2.2)
  obtain ⟨i,l,q,d,u,_⟩ := h.2
  exact ⟨a,i,l,q,d,u,a i,a l⟩

theorem back (p : DirectText.check v .installation) (j : asks v .jurisdiction)
    (r : v.a.goal .t21) (i) (h : (steady v).a.goal i) : v.a.goal i := by
  cases i <;> first | exact h | exact r | exact back20 v j r h | exact back19 v p h

end Basis.LateCheck
