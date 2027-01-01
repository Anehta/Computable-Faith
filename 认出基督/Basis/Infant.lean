import Basis.SimeonPrice

/-! An identification across a lifetime is not a claim of having
already begun a reign at the time of the encounter. -/
namespace Basis.Simeon
open LastDay Named
open Appointment (Fact seven nine tests)
set_option maxHeartbeats 5700000
set_option maxRecDepth 6400

variable (w : HearingRecord)
def current := ∀ d, w.departure = some d →
  ∃ x t, t < d ∧ w.saw x t ∧ w.hearing.christ x ∧ Appointment.holds (previous w) x t
def occupied := ∃ d t, w.departure = some d ∧ t < d ∧ w.saw (who w) t ∧
    Appointment.holds (previous w) (who w) t

theorem actualTime (h : given w) (d : dies w) :
    current w ↔ goal w ∧ occupied w := by
  obtain ⟨day,e⟩ := d
  constructor
  · intro g
    obtain ⟨x,k,a,v,m,s⟩ := g day e
    have eq : x = who w := (Appointment.bounded _).mpr (fun _ m => m) _ (prior w h) _ m
    subst x
    exact ⟨m,day,k,e,a,v,s⟩
  · rintro ⟨m,y,k,q,l,a,v⟩ n s
    have eq := Option.some.inj (s.symm.trans q)
    subst n
    exact ⟨_,k,l,a,m,v⟩

theorem early (h : given w) (d : dies w)
    (e : ∀ n, w.departure = some n → ∀ t, t < n →
      ¬Appointment.holds (previous w) (who w) t) : ¬current w := by
  intro g
  obtain ⟨_,n,t,q,l,_,a⟩ := (actualTime w h d).mp g
  exact e n q t l a

noncomputable section
abbrev infant := sample True True

theorem before : (∀ i, answers infant i) ∧ result infant ∧ ¬current infant := by
  have x (i) : answers infant i := by
    have a := Appointment.response initial True (fun _ => trivial)
    have h : Appointment.tells (Appointment.trial initial True) (index i)
        ↔ initial (index i) := by rw [a]
    cases i with
    | assurance =>
      intro d v
      have e : 2 = d := Option.some.inj v
      subst d
      exact ⟨_,1,by decide,⟨rfl,.inr trivial⟩,(Appointment.positive _ _).mpr trivial⟩
    | death => exact ⟨2,rfl⟩
    | _ => exact h.mpr (by unfold index initial; decide)
  refine ⟨x,(all infant x).2,early infant (fun i _ => x i) (x .death) ?_⟩
  intro n e t l a
  have eq : 2 = n := Option.some.inj e
  have g : Appointment.rule initial True Appointment.son t := a
  rw [Appointment.rule,Appointment.seat,Appointment.split] at g
  have yes : initial .david := by unfold initial;decide
  rw [if_pos yes] at g
  have time : t = 0 ∨ t = 1 := by omega
  have k : (Appointment.dates initial).k = true := by
    simp [Appointment.dates,initial]
  rcases time with rfl|rfl <;>
    simp [Appointment.record,Diagram.Days.chair,Diagram.Days.seats,k] at g
end
end Basis.Simeon
