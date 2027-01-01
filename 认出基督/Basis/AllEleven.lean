import Basis.Alternatives
import Basis.NoAlias
import Basis.Supplement

/-! No reliance on a source label or an answer from the old hearing.
All possible patterns, including exact "no" answers, have realizations.
The population includes both a former holder and an outsider. -/
namespace Basis.Appointment
open LastDay Named Seven Fusion
set_option maxHeartbeats 5400000
set_option maxRecDepth 6400

open Variant Diagram
noncomputable section
open Classical

variable (z : Fact → Prop) (q : Prop)

def badge (x : X) :=
  (x = last z q ∧ (¬complete z ∨ q)) ∨
  (x = past ∧ ¬z .later) ∨ (x = out ∧ ¬z .king)

theorem positive : badge z q son ↔ q := by
  constructor
  · rintro (⟨e,c⟩|⟨e,_⟩|⟨e,_⟩)
    · unfold last at e
      split at e
      · rename_i p
        exact p.elim (fun a => c.resolve_left (fun h => h a)) id
      · exact (by decide : son ≠ peer) e |>.elim
    · exact (by decide : son ≠ past) e |>.elim
    · exact (by decide : son ≠ out) e |>.elim
  · intro h
    exact .inl ⟨by simp [last,h],.inr h⟩

theorem someName : (∃ x, badge z q x) ↔ (complete z → z .king → z .later → q) := by
  constructor
  · rintro ⟨x,a⟩ c k l
    rcases a with ⟨_,v⟩|⟨_,v⟩|⟨_,v⟩
    · exact v.resolve_left (fun w => w c)
    · exact (v l).elim
    · exact (v k).elim
  · intro g
    by_cases a : z .king
    · by_cases b : z .later
      · by_cases c : complete z
        · exact ⟨_,(positive z q).mpr (g c a b)⟩
        · exact ⟨_,.inl ⟨rfl,.inl c⟩⟩
      · exact ⟨_,.inr (.inl ⟨rfl,b⟩)⟩
    · exact ⟨_,.inr (.inr ⟨rfl,a⟩)⟩

theorem kingAnswer : royal (rule z q) (badge z q) ↔ z .king := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    exact outside _ _ (g _ (.inr (.inr ⟨rfl,n⟩)))
  · rintro k x (⟨rfl,_⟩|⟨rfl,_⟩|⟨_,n⟩)
    · exact (star z q).1
    · exact previous z q
    · exact (n k).elim

theorem laterAnswer : continuing (rule z q) (badge z q) ↔ z .later := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    exact once _ _ (g _ (.inr (.inl ⟨rfl,n⟩)))
  · rintro k x (⟨rfl,_⟩|⟨_,n⟩|⟨rfl,_⟩)
    · exact (star z q).2
    · exact (n k).elim
    · exact otherDay z q

def vow : Option Prop → Prop
  | none => z .promise
  | some p => p = False ∧ ¬z .trueToWord

abbrev trial : File :=
  ⟨⟨⟨Supplement.everyone (scenario z q),fun _ _ => False,fun _ => False⟩,badge z q⟩,vow z⟩

theorem faithful (h : (∀ i, z i) → q) : reliable (trial z q) ↔ z .trueToWord := by
  constructor
  · intro g
    apply Classical.byContradiction
    exact fun n => g (some False) ⟨rfl,n⟩
  · intro a j m
    cases j with
    | some p => exact (m.2 a).elim
    | none =>
      apply (someName z q).mpr
      intro c k l
      apply h
      intro i
      cases i with
      | king => exact k
      | later => exact l
      | promise => exact m
      | trueToWord => exact a
      | _ => exact c _ (by decide)

theorem response (h : (∀ i, z i) → q) : tells (trial z q) = z := by
  have d := days (dates z) q
  simp only [dated,dates,decide_eq_true_eq] at d
  funext i
  apply propext
  cases i with
  | rise => exact d.1
  | alive => exact d.2.1
  | remains => exact d.2.2.1
  | honor => exact d.2.2.2.1
  | enter => exact d.2.2.2.2.1
  | retain => exact d.2.2.2.2.2
  | david => exact decide_eq_true_iff
  | king => exact kingAnswer z q
  | later => exact laterAnswer z q
  | promise => rfl
  | trueToWord => exact faithful z q h

theorem table : NoAlias.exactRows tells conclusion := by
  intro r p
  constructor
  · rintro ⟨f,e,g⟩ h
    exact g.mp (truth f (e.symm ▸ h))
  · intro h
    exact ⟨trial r p,response r p h,positive r p⟩

end
end Basis.Appointment
