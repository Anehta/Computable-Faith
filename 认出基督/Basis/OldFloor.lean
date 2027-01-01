import Basis.CompleteWork
namespace Basis.CompleteWork
open JointWitness
open Simeon (HearingRecord)
open Canon.Free Threefold
open Seven (World)
set_option maxHeartbeats 8000000
set_option maxRecDepth 9800

open Variant

abbrev update (w : HearingRecord) : World :=
  let v := Appointment.world w.hearing
  {v with b := {v.b with authority := fun _ _ => True},song := v.david}

abbrev add (w : HearingRecord) : HearingRecord :=
  ⟨⟨⟨Supplement.everyone (update w),w.hearing.body.facts,w.hearing.body.usage⟩,
    w.hearing.christ⟩,w.departure,w.saw⟩

theorem preserved (w : HearingRecord) (i) : extra (add w) i ↔ extra w i := by
  cases i <;> rfl

theorem oldMoney (b) (w : HearingRecord) (i) :
    oldPay b (add w) i ↔ oldPay b w i := by
  cases b <;> cases i with
  | inl k => rfl
  | inr j => exact preserved w j

theorem other (w : HearingRecord) : ∀ j, newPay (add w) j := by
  intro j
  cases j with
  | song => rfl
  | right => exact fun _ _ _ _ => trivial
  | work k => exact Supplement.possible _ k

def previousKey : Cost → Option Fee
  | .inl i => some i
  | _ => none

def solves (b) (xs : List Cost) :=
    ∀ w, distinct w → (∀ i ∈ xs, pay b w i) → goal b w

theorem lift (b xs) (h : solves b xs) (w) (d : distinct w)
    (a : ∀ i ∈ xs.filterMap previousKey, oldPay b w i) :
    earlier b w ∧ (reg w).a.lord (reg w).a.jesus := by
  have g : goal b (add w) := by
    refine h _ d ?_
    intro i m
    cases i with
    | inl k =>
      exact (oldMoney _ _ _).mpr (a k (List.mem_filterMap.mpr ⟨_,m,rfl⟩))
    | inr j => exact other _ j
  exact ⟨by cases b <;> exact g.1,g.2.2.1⟩

theorem missing : ∀ k, k ≠ Key.lordName → CloseRead.check Cert.w_lordName k := by
  have b : Focus.Keep Cert.w_lordName [Key.lordName] := {
    lordName := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [Cert.w_lordName,Variant.model,Variant.scene,dim,bright] using h
      | offers => exact .inl rfl) }
  have e := Nine.hold b {} (by decide)
  intro j g
  apply CloseRead.weaken _ _ (e j g) (e .sameChild (by decide)) (e .justOne (by decide))
  exact fun _ => ⟨i0,rfl⟩

theorem lord (xs) (h : solves false xs) :
    Sum.inl Key.lordName ∈ xs.filterMap previousKey := by
  have v : CloseRead.accept Cert.w_lordName CloseRead.menu := by
    intro i m
    exact missing _ (by rintro rfl; exact (by decide : Key.lordName ∉ CloseRead.menu) m)
  have d := CloseRead.all _ v
  obtain ⟨w,e,sep,p⟩ := occupant _ ⟨_,_,d .t21 (by decide)⟩
  apply Classical.byContradiction
  intro n
  have free : (reg w).a.lord (reg w).a.jesus := by
    apply (lift false xs h w sep _).2
    intro i m
    cases i with
    | inl k =>
      change CloseRead.check (reg w) k
      rw [e]
      exact missing _ (by rintro rfl; exact n m)
    | inr j => exact p j
  rw [e] at free
  exact free

theorem project (b xs) (h : solves b xs) : (previous b).map Sum.inl ⊆ xs := by
  have a : previous b ⊆ xs.filterMap previousKey := by
    cases b with
    | false =>
      exact List.cons_subset.mpr ⟨lord _ h,(JointWitness.exact _).mp
        (fun w d k => (lift false xs h w d k).1)⟩
    | true => exact (All31.exact _).mp (fun w d k => (lift true xs h w d k).1)
  intro i m
  obtain ⟨j,n,rfl⟩ := List.mem_map.mp m
  obtain ⟨t,g,v⟩ := List.mem_filterMap.mp (a n)
  cases t with
  | inl x =>
    obtain rfl := Option.some.inj v
    exact g
  | inr => contradiction

end Basis.CompleteWork
