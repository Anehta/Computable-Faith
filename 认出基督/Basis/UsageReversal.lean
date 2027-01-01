import Basis.UsageExact
namespace Basis.Anointed
open Transfer LastDay
set_option maxHeartbeats 6900000
set_option maxRecDepth 6600
open Appointment (Fact seven nine son out past trial)
noncomputable section
open Classical

variable (b : Bool) (k : King)
def refund (i : Ticket) :=
  ∃ w, sole w ∧ ¬check b w i ∧ ∀ j ∈ uniqueRoute b k, j ≠ i → check b w j

theorem refundDay (i) (m : i ∈ seven) : refund b k (.date i) := by
  let z := fun j : Fact => j ≠ i
  let v := trial z True
  let w := rewrite v (fun _ => True) (eligible (Appointment.holds v)) True True True
  have h : only (Appointment.holds v) son := by
    have e : Appointment.last z True = son := if_pos (.inr trivial)
    exact e ▸ steady _ _ (Appointment.cutoff z True)
  have n : sole w := fun y => ⟨h.2 _,fun d => d.symm ▸ h.1⟩
  have p : Appointment.tells v = z := Appointment.response _ _ (fun _ => trivial)
  refine ⟨w,n,?_,?_⟩
  · rw [sameDate _ _ _ _ _ _ _ _ m,p]
    exact fun g => g rfl
  intro j _ d
  cases j with
  | date l =>
    by_cases a : l ∈ seven
    · apply (sameDate _ _ _ _ _ _ _ _ a).mpr
      rw [p];exact fun e => d (e ▸ rfl)
    · exact enoughScope _ _ _ _ _ _ _ (fun _ g => g) _ a
  | shared => exact allLabels w (fun _ => trivial) (fun _ g => g) _
  | _ => trivial

theorem fixedSole (a g s o) : sole (fixed a g s o) := by
  have h := Appointment.candidate _ Anonymous.notes
  exact fun y => ⟨h.2 _,fun d => d.symm ▸ h.1⟩

theorem fixedDays (a g s o) (j) : check b (fixed a g s o) (.date j) := by
  by_cases u : j ∈ seven
  · exact enoughDates _ _ _ _ _ _ _ u
  · exact enoughScope _ _ _ _ _ _ _ (fun _ h => h) _ u

abbrev fewer (i : Ticket) :=
  fixed (fun _ => True) (i ≠ .grant) (i ≠ .spirit) (i ≠ .oil)
theorem fewerStill (i : Ticket) (j) (n : j ≠ i) : check b (fewer i) j := by
  cases j with
  | date => exact fixedDays _ _ _ _ _ _
  | use => trivial
  | shared => exact allLabels (fewer i) (fun _ => trivial) (fun _ h => h) _
  | _ => exact Ne.symm n

theorem refundEvidence (i) (u : i = Ticket.grant ∨ i = .spirit ∨ i = .oil) :
    refund b k i := by
  refine ⟨fewer i,fixedSole _ _ _ _,?_,fun j _ => fewerStill b i j⟩
  rcases u with rfl|rfl|rfl <;> exact fun h => h rfl

abbrev fromDavid := fixed (· = .david) True True True

theorem fromThrone (i) (u : scope fromDavid i) :
    label fromDavid i ↔ marks fromDavid b i .throne := by
  have e : active b .throne := .inl (by decide)
  cases i with
  | inl j =>
    cases j
    · simp [label,fromDavid,marks,readAt,evidence,fixed,rewrite]
    · exact ⟨fun _ => ⟨e,trivial⟩,fun _ => rfl⟩
    · simp [label,fromDavid,marks,readAt,evidence,fixed,rewrite]
  | inr j => exact ⟨fun _ => ⟨e,u.1⟩,fun _ => u⟩

theorem support : carry fromDavid b := by
  intro i j g e h s
  exact (fromThrone b j e).mpr (s _ ((fromThrone b i g).mp h))

theorem singleExample (j) (u : Ticket.use j ∈ uniqueRoute b k) : j = k := by
  cases b <;> cases k <;>
    simp [uniqueRoute,route,common,basis,extra,seven] at u <;> exact u

theorem refundExample (neq : k ≠ .david) : refund b k (.use k) := by
  refine ⟨fromDavid,fixedSole _ _ _ _,neq,?_⟩
  intro j m e
  cases j with
  | date => exact fixedDays _ _ _ _ _ _
  | use i => exact (e (congrArg Ticket.use (singleExample b k i m))).elim
  | shared => exact support b
  | _ => trivial

theorem refundShared : refund b k .shared := by
  let w := fixed (fun i => i = k) True True True
  by_cases d : k = .david
  · subst k
    let u := fixed (fun i => i = .david ∨ i = .cyrus) True True True
    refine ⟨u,fixedSole _ _ _ _,fun p => ?_,?_⟩
    · have n : King.saul = .david ∨ King.saul = .cyrus := (forecast _ _ p).1 (.inr rfl)
      rcases n with n|n <;> contradiction
    intro j m e
    cases j with
    | date => exact fixedDays _ _ _ _ _ _
    | use i => exact .inl (singleExample b .david i m)
    | shared => contradiction
    | _ => trivial
  refine ⟨w,fixedSole _ _ _ _,fun p => ?_,?_⟩
  · have a := forecast _ _ p
    by_cases s : k = .saul
    · exact d (Eq.symm (a.2 s.symm))
    · have g : King.cyrus = k := by cases k <;> first | contradiction | rfl
      exact s (Eq.symm (a.1 g))
  intro j m e
  cases j with
  | date => exact fixedDays _ _ _ _ _ _
  | use i => exact singleExample b k i m
  | shared => contradiction
  | _ => trivial

end
end Basis.Anointed
