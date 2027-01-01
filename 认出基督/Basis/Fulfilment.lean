import Basis.CommonHope
namespace Basis.Hope

inductive Aim where
  | promise | rescue | encounter | later | victory
  deriving DecidableEq, Repr

def promiseSteps : List Step := [.oneSpirit,.entrusted,.will,.gift]
def rescueSteps := Step.faithful :: promiseSteps
def contactSteps := [Step.oneSon,.mediator,.home,.meeting] ++ rescueSteps
def timeSteps := [Step.death,.pending] ++ contactSteps

def needed : Aim → List Step
  | .promise => promiseSteps
  | .rescue => rescueSteps
  | .encounter => contactSteps
  | .later => timeSteps
  | .victory => list

namespace World
variable (w : World)
def goal : Aim → Prop
  | .promise => w.promised
  | .rescue => w.achieved
  | .encounter => w.openDay
  | .later => w.future
  | .victory => w.finalDay

theorem plan (h : w.accepts promiseSteps) : w.promised := by
  obtain ⟨i,f,s⟩ := h .entrusted (by decide)
  have joint : w.essence w.spirit = w.essence w.father := h .oneSpirit (by decide)
  exact ⟨i,h .will (by decide) i f,joint ▸ h .gift (by decide) i s⟩

theorem rescue (h : w.accepts rescueSteps) : w.achieved := by
  obtain ⟨i,a,b⟩ := w.plan (fun k m => h k (List.mem_cons_of_mem _ m))
  exact ⟨i,h .faithful (by decide) _ i a b⟩

theorem person (h : w.accepts contactSteps) :
    ∃ i d t, w.fulfilled (w.essence w.father) i d ∧ d ≤ t ∧
      w.here i t ∧ w.face w.son i t := by
  obtain ⟨i,d,g⟩ := w.rescue (fun k m => h k (List.mem_append_right _ m))
  have one : w.essence w.son = w.essence w.father := h .oneSon (by decide)
  obtain ⟨t,b,f⟩ := h .meeting (by decide) w.son i d (h .mediator (by decide)) (one.symm ▸ g)
  exact ⟨i,d,t,g,b,h .home (by decide) _ i d g t b,f⟩

theorem meet (h : w.accepts contactSteps) : w.openDay := by
  obtain ⟨i,_,t,_,_,r,f⟩ := w.person h
  exact ⟨t,i,r,f⟩

theorem later (h : w.accepts timeSteps) : w.future := by
  obtain ⟨i,d,t,g,b,r,f⟩ := w.person (fun k m => h k (List.mem_append_right _ m))
  have before : w.now < d := Nat.lt_of_not_le (fun c =>
    h .death (by decide) _ i d g w.now c (h .pending (by decide)))
  exact ⟨t,Nat.lt_of_lt_of_le before b,i,r,f⟩

theorem victory (h : w.all) : w.finalDay := by
  obtain ⟨i,d,t,g,b,r,f⟩ := w.person (fun k _ => h k)
  have a : w.finalAt w.son t := by
    refine ⟨i,r,f,?_⟩
    intro u ahead
    have le := Nat.le_trans b ahead
    exact ⟨h .life _ _ _ g _ le,h .death _ _ _ g _ le⟩
  exact ⟨t,w.still (h .pending) a,a⟩

theorem sufficient (a : Aim) (h : w.accepts (needed a)) : w.goal a := by
  cases a
  · exact w.plan h
  · exact w.rescue h
  · exact w.meet h
  · exact w.later h
  · exact w.victory (w.acceptsAll.mp h)

end World
end Basis.Hope
