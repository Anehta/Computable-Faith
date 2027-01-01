import Basis.UnseenDays
import Basis.ElevenPrice
/-! First ask what follows for *every* rule without supposing
that the independent word of the hearing is governed by any such rule.
Second, audit a rule whose actual answers are exactly that old word. -/
namespace Basis.Anonymous
open Verdict
open Appointment (Fact seven)
set_option maxHeartbeats 7800000
set_option maxRecDepth 6800

variable {X : Type} (r : X → Calendar) (x : X)
def agreement := ∀ f : Rule X, standard f → ∀ y, f y (r y) ↔ y = x

theorem classify : agreement r x ↔ lasts (r x) ∧ ∀ y, y ≠ x → bounded (r y) := by
  constructor
  · intro a
    refine ⟨(a _ (validNarrow x) x).mpr rfl,?_⟩
    intro y n
    exact (never _).mp (fun h => n ((a _ (validBroad x) y).mp h))
  · rintro ⟨u,v⟩ f s y
    constructor
    · intro m
      apply Classical.byContradiction
      intro n
      exact ((never _).mpr (v _ n)) (can _ s _ _ m)
    · rintro rfl
      exact must _ s _ _ u

theorem unity (o : LastDay.alone r x) : agreement r x := by
  obtain ⟨n,h⟩ := o
  exact (classify _ _).mpr ⟨⟨n,fun t g => (h t g x).mpr rfl⟩,
    fun y m => ⟨n,fun t g p => m ((h t g y).mp p)⟩⟩

theorem pool (g : agreement r x) : LastDay.only r x := by
  obtain ⟨h,z⟩ := (classify r x).mp g
  exact (LastDay.exact r x).mpr ⟨beyond _ h,z⟩

theorem decideRule (h : one r) : agreement r x ↔ lasts (r x) := by
  refine ⟨fun a => ((classify _ _).mp a).1,?_⟩
  rintro ⟨n,g⟩
  exact unity r x ⟨n,fun t k y =>
    ⟨fun p => h t y x p (g _ k),fun e => e.symm ▸ g t k⟩⟩

abbrev consensus (v : Appointment.File) :=
  agreement (Appointment.holds v) (Appointment.subject v)

theorem exactly (xs) : Canon.Enough Appointment.tells consensus xs ↔ seven ⊆ xs := by
  constructor
  · exact fun h => (Appointment.cover xs).mp (fun v s => pool _ _ (h v s))
  · exact fun u v s => unity _ _ (Appointment.outcome v (fun _ m => s _ (u m)))

theorem independence : ∃ v, Appointment.accept v seven ∧ consensus v ∧
    ¬Named.named v.hearing := by
  let z := fun i : Fact => i ≠ .king
  let v := Appointment.trial z False
  have a : Appointment.accept v seven := by
    unfold Appointment.accept v
    rw [Appointment.response z _ (fun h => h _ rfl)]
    intro i g m
    exact absurd (m ▸ g) (by decide : Fact.king ∉ seven)
  exact ⟨v,a,unity _ _ (Appointment.outcome _ a),(Appointment.positive _ _).mp⟩

structure File where
  h : Named.Hearing
  other : Rule (Appointment.world h).b.X

abbrev record (w : File) : Appointment.File := ⟨w.h,fun _ => False⟩
abbrev persons (w : File) := (Appointment.world w.h).b.X
abbrev terms (w : File) := Appointment.seat (Appointment.world w.h)
abbrev target (w : File) := Appointment.who w.h

noncomputable section
open Classical

def vote (w : File) : Rule (persons w) := fun y a =>
  if a = terms w y then w.h.christ y else w.other y a

theorem actual (w) (y) : vote w y (terms w y) ↔ w.h.christ y := by simp [vote]

abbrev realize (v : Appointment.File) (f : Rule (Appointment.world v.hearing).b.X) : File :=
  ⟨⟨v.hearing.body,fun y => f y (Appointment.holds v y)⟩,f⟩

theorem realized (v) (f) : vote (realize v f) = f := by
  funext y a
  unfold vote
  split
  · rename_i h; rw [h]
  · rfl

theorem every (h : Named.Hearing) : ∃ w : File, w.h = h := ⟨⟨h,fun _ _ => False⟩,rfl⟩

theorem old (w : File) (g : Appointment.accept (record w) seven)
    (h : standard (vote w)) : LastDay.isOnly (target w) w.h.christ := by
  have a : consensus (record w) := unity _ _ (Appointment.outcome _ g)
  exact fun y => (actual w y).symm.trans (a _ h y)

theorem alias (w : File) (g : Appointment.accept (record w) seven)
    (h : regular (vote w)) : positive (vote w) ↔ Named.named w.h :=
  (truth _ h _ _ ((classify _ _).mp (unity _ _ (Appointment.outcome _ g))).1).trans (actual w _)

end
end Basis.Anonymous
