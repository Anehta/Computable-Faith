import Basis.Joint113

/-! Same target for both lists: former questions, unique title,
a meeting, all three offices, lordship, personal authority. -/
namespace Basis.CompleteWork
open JointWitness
open Simeon (HearingRecord)
open Canon.Free Threefold
open Seven (World)
set_option maxHeartbeats 8000000
set_option maxRecDepth 9800

inductive Further where
  | song | right | work (k : Supplement.Fee)
  deriving DecidableEq
abbrev Cost := Sum Fee Further
def more := [Further.song,.right] ++ Supplement.five.map Further.work

variable (b : Bool) (w : HearingRecord)

def oldPay : Fee → Prop := if b then All31.entry w else entry w
def earlier : Prop := if b then All31.aim w else aim w
def previous := if b then All31.order else (Sum.inl Key.lordName :: JointWitness.order)
def newPay : Further → Prop
  | .song => Seven.link (Appointment.world w.hearing) .song
  | .right => Service.sacred (Appointment.world w.hearing).b
  | .work k => Supplement.asksFor w.hearing.body.story k
def pay : Cost → Prop
  | .inl k => oldPay b w k
  | .inr j => newPay w j
def bill : List Cost := (previous b).map Sum.inl ++ more.map Sum.inr

def goal := earlier b w ∧ found w.hearing.body.story ∧
  (reg w).a.lord (reg w).a.jesus ∧ Service.person (Appointment.world w.hearing).b

theorem available (j) : j ∈ more := by
  cases j with
  | work k => cases k <;> decide
  | _ => decide

theorem size : (bill false).length = 101 ∧ (bill true).length = 119 := ⟨rfl,rfl⟩

theorem once : (bill b).Nodup := by
  have old : (previous b).Nodup := by
    cases b
    · apply List.nodup_cons.mpr
      exact ⟨by simp [JointWitness.order]; decide,JointWitness.size.2⟩
    · exact All31.size.2
  unfold bill List.Nodup
  rw [List.pairwise_append]
  refine ⟨?_,?_,?_⟩
  · apply List.pairwise_map.mpr
    simpa [List.Nodup] using old
  · apply List.pairwise_map.mpr
    simpa [List.Nodup] using (by decide : more.Nodup)
  · intro i a j c
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp c
    simp

theorem oldGoals (s : ∀ i ∈ previous b, oldPay b w i) :
    earlier b w ∧ CloseRead.accept (reg w) CloseRead.menu ∧
    asks (reg w) .lordName ∧ extra w .david := by
  cases b
  · have paid : ∀ i ∈ JointWitness.order, entry w i :=
      fun _ m => s _ (List.mem_cons_of_mem _ m)
    exact ⟨high _ paid,existing w paid,s _ (List.mem_cons_self _ _),
      paid (.inr .david) (by simp [JointWitness.order,JointWitness.more])⟩
  · have paid : ∀ i ∈ All31.order, All31.entry w i := s
    have f : Plain.assumeAll (reg w) :=
      fun i a => paid (.inl i) (by simp [All31.order,Plain.mem,a])
    have v := Short.cheaper (reg w) (fun i m => f i ((Previous.entry _).mp m).1)
    exact ⟨All31.high _ paid,CloseRead.before _ v,f .lordName (by decide),
      paid (.inr .david) (by simp [All31.order,JointWitness.more])⟩

theorem high : Canon.Enough (pay b) (goal b) (bill b) := by
  intro w s
  have paid : ∀ i ∈ previous b, oldPay b w i := fun i m =>
    s (.inl i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)))
  have g (j) : newPay w j := s (.inr j)
    (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨j,available j,rfl⟩)))
  obtain ⟨u,d,h,o⟩ := oldGoals _ _ paid
  have f := CloseRead.all _ d
  have j := (f .t25 (by decide)).2.1.1
  refine ⟨u,?_,h _ j,g .right _ j⟩
  apply Supplement.finish
  · have e := Appointment.throne (Appointment.world w.hearing) (f .t21 (by decide)) o
    obtain ⟨t,a⟩ := e
    refine ⟨t,fun n l => ?_⟩
    have k := (a n l _).mpr rfl
    have eq : (Appointment.world w.hearing).song = (Appointment.world w.hearing).david := g .song
    change Fusion.roll (Appointment.world w.hearing).b (Appointment.world w.hearing).song n = _
    rw [eq]
    exact k
  · exact ⟨(CloseRead.after _ d).2 _ (Nat.le_refl _),d .permanent (by decide)⟩
  · exact fun k => g (.work k)

end Basis.CompleteWork
