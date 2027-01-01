import Basis.SharedTime

/- A test of which aspect of a shared essence the inference actually uses.
If the entries were independent at the three names, what has to agree? -/
namespace Basis.Hope.World
variable (w : World)
def agreement :=
  (∀ i, w.deposit (w.essence w.spirit) i → w.deposit (w.essence w.father) i) ∧
  (∀ i d, w.fulfilled (w.essence w.father) i d → w.fulfilled (w.essence w.son) i d)

def others := ∀ k, k ≠ Step.oneSon → k ≠ Step.oneSpirit → w.rule k

theorem oneWork (a : w.rule .oneSon) (b : w.rule .oneSpirit) : w.agreement := by
  change w.essence w.son = _ at a
  change w.essence w.spirit = _ at b
  unfold agreement
  rw [a,b]
  exact ⟨fun _ g => g,fun _ _ g => g⟩

theorem paired (a : w.others) (c : w.agreement) : w.finalDay := by
  obtain ⟨i,f,s⟩ := a .entrusted (by decide) (by decide)
  have plan := a .will (by decide) (by decide) i f
  have mark := c.1 i (a .gift (by decide) (by decide) i s)
  obtain ⟨d,b⟩ := a .faithful (by decide) (by decide) _ _ plan mark
  have m := a .mediator (by decide) (by decide)
  obtain ⟨t,l,g⟩ := a .meeting (by decide) (by decide) _ _ _ m (c.2 _ _ b)
  have e : w.finalAt w.son t := by
    refine ⟨i,a .home (by decide) (by decide) _ _ _ b _ l,g,?_⟩
    intro u r
    have k := Nat.le_trans l r
    exact ⟨a .life (by decide) (by decide) _ _ _ b _ k,
      a .death (by decide) (by decide) _ _ _ b _ k⟩
  exact ⟨t,w.still (a .pending (by decide) (by decide)) e,e⟩

end Basis.Hope.World

namespace Basis.Hope.Work
open Model
abbrev aligned : World where
  Person := Role
  Human := Unit
  Source := Role
  father := .parent
  son := .child
  spirit := .breath
  essence p := p
  mediates p := p = .child
  given _ := True
  dwells p _ := p = .breath
  purpose _ _ := True
  deposit _ _ := True
  fulfilled _ _ t := t = 1
  mortality t := t = 0
  alive _ _ := True
  here _ t := 1 ≤ t
  face p _ t := p = .child ∧ t = 1
  now := 0

theorem cooperation :
    ∃ w, different w ∧ w.others ∧ w.agreement ∧ w.finalDay ∧
       ¬ w.rule .oneSon ∧ ¬ w.rule .oneSpirit := by
  have a : aligned.others := by
    intro k x y
    cases k with
    | oneSon => exact (x rfl).elim
    | oneSpirit => exact (y rfl).elim
    | mediator | pending => rfl
    | entrusted => exact ⟨(),trivial,rfl⟩
    | will | gift => exact fun _ _ => trivial
    | faithful => exact fun _ _ _ _ => ⟨1,rfl⟩
    | death => exact fun _ _ _ h _ l =>
        Nat.ne_of_gt (Nat.le_trans (Nat.le_of_eq (Eq.symm h)) l)
    | home => exact fun _ _ _ h _ l => Nat.le_trans (Nat.le_of_eq (Eq.symm h)) l
    | life => exact fun _ _ _ _ _ _ => trivial
    | meeting => exact fun _ _ t m h => ⟨t,Nat.le_refl _,m,h⟩
  have c : aligned.agreement := ⟨fun _ g => g,fun _ _ g => g⟩
  refine ⟨aligned,⟨(by decide : Role.parent ≠ .child),(by decide : Role.parent ≠ .breath),
    (by decide : Role.child ≠ .breath),?_⟩,a,c,aligned.paired a c,
    (by decide : Role.child ≠ .parent),(by decide : Role.breath ≠ .parent)⟩
  intro p
  change Role at p
  cases p <;> simp [aligned]

end Basis.Hope.Work
