import Basis.RoyalUsage

/-! A silence test. In this experiment all three old uses are accepted.
Only the oil on the old Persian king and on the new candidate is left
unspecified in the displayed records. The target is granted every other
positive mark. A failure to force a label does not force its negation. -/
namespace Basis.OpenOil
open Transfer Anointed

def cyrus (C : Prop) : Profile Sign := fun i => i = .grant ∨ (i = .oil ∧ C)
def target (J : Prop) : Profile Sign := fun i => i ≠ .oil ∨ J
def fits (C : Prop) (f : Profile Sign → Prop) :=
  upward f ∧ f (evidence .saul) ∧ f (evidence .david) ∧ f (cyrus C)
def everyRule (C J : Prop) := ∀ f, fits C f → f (target J)

theorem exactCondition (C J) : everyRule C J ↔ (C → J) := by
  constructor
  · intro h c
    have p : fits C (fun a => a .oil) :=
      ⟨fun _ _ k => k .oil,(by decide : Sign.oil ≠ .throne),trivial,.inr ⟨rfl,c⟩⟩
    exact (h _ p).resolve_left (fun u => u rfl)
  · rintro h f ⟨g,_,_,a⟩
    apply g _ _ _ a
    rintro _ (rfl|⟨_,k⟩)
    · exact .inl (by decide)
    exact .inr (h k)

theorem alternatives (C J) :
    (∃ f, fits C f ∧ f (target J)) ∧
    ((∃ f, fits C f ∧ ¬f (target J)) ↔ C ∧ ¬J) := by
  refine ⟨⟨fun _ => True,⟨fun _ _ _ x => x,trivial,trivial,trivial⟩,trivial⟩,?_⟩
  constructor
  · rintro ⟨f,p,n⟩
    have e : ¬ (C → J) := fun h => n ((exactCondition C J).mpr h _ p)
    exact ⟨Classical.byContradiction (fun a => e (fun c => (a c).elim)),fun j => e (fun _ => j)⟩
  · rintro ⟨c,n⟩
    exact ⟨fun a => a .oil,⟨fun _ _ k => k .oil,(by decide : Sign.oil ≠ .throne),
      trivial,.inr ⟨rfl,c⟩⟩,fun h => n (h.resolve_left (fun k => k rfl))⟩

theorem silence : everyRule False False ∧ everyRule False True ∧
    everyRule True True ∧ ¬ everyRule True False := by
  simp [exactCondition]

end Basis.OpenOil
