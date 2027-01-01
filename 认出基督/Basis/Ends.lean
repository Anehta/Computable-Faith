import Basis.Appointment

/-! A previous incumbent and a possible different future incumbent.
The named one need not continue in office when a date condition fails. -/
namespace Basis.Appointment
open LastDay Named Seven Fusion
set_option maxHeartbeats 5400000
set_option maxRecDepth 6400

open Variant Diagram
noncomputable section
open Classical

variable (a : Days) (q : Prop)

def future := if a.complete ∨ q then J else S

def record (t : Nat) : Option Position :=
  if t = 2 then some F else if 7 ≤ t then some (future a q) else a.chair True t

abbrev change : Setting := {a.draft True with
  a := {(a.draft True).a with throne := record a q}}

theorem keep : asks (change a q) .succession ↔ a.k := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    have f : record a q 0 = some F := by simp [record,Days.chair,n]
    have bad : record a q 1 = some F := g _ _ f (.inr (.inr ⟨rfl,rfl⟩))
    simp [record,Days.chair,Days.seats] at bad
  · intro k p t sat life
    change record a q t = some p at sat
    change record a q (t+1) = some p
    by_cases u : 7 ≤ t
    · have e : future a q = p := Option.some.inj (by
        simpa [record,show t ≠ 2 by omega,u] using sat)
      simp [record,show t+1 ≠ 2 by omega,show 7 ≤ t+1 by omega,e]
    by_cases b : t = 2
    · subst t
      obtain rfl : F = p := Option.some.inj sat
      have dead : ¬(change a q).a.lives F 3 := by
        intro g
        exact g.elim (by decide : ¬(false = true))
          (fun v => v.elim (fun r => (by decide : F ≠ J) r.1)
            (fun r => (by decide : (3:Nat) ≠ 1) r.2))
      exact (dead life).elim
    have s : a.chair True t = some p := by simpa [record,b,u] using sat
    by_cases r : t+1 = 2
    · have ht : t = 1 := by omega
      simp [ht,Days.chair,Days.seats] at s
    rw [record,if_neg r]
    by_cases gt : 7 ≤ t+1
    · have ht : t = 6 := by omega
      have y : a.complete ∧ J = p := by
        by_cases z : a.complete
        · exact ⟨z,by simpa [ht,Days.chair,Days.seats,z] using s⟩
        · simp [ht,Days.chair,Days.seats,z] at s
      simp [future,gt,y.1,y.2]
    rw [if_neg gt]
    exact (a.keep True).mpr k p t s life

theorem install : asks (change a q) .installation ↔ a.i := a.install True

theorem days : dated a (change a q) :=
  ⟨a.rises True,(drawing a True).2.1,a.duration True,a.honor True,
    install a q,keep a q⟩

end
end Basis.Appointment
