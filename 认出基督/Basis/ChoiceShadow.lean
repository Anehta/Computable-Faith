import Basis.ChoicePrice

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

open Canon.Free
open Sight (info image)
open Classical
noncomputable section

variable (w : Inquiry) (v : Venue) (a : (info w).W)
abbrev shadow : Voice w where
  Signal := (info w).Observation
  point := a
  channel := image w
  elsewhere _ _ := True
  facts _ _ := True
  free _ := False
  prefer _ := False

abbrev indistinct : Voice w := {shadow w a with
  free := optionSet (asserted w v (shadow w a)) (port (shadow w a))
  prefer := better (asserted w v (shadow w a)) (judged w (shadow w a)) }

theorem dim (b) (n : b ≠ a) (e : image w b = image w a) :
    ∀ k, dispute w v (indistinct w v a) k := by
  intro k
  cases k with
  | access => exact fun _ _ h => h
  | edit => exact fun i => .inr ⟨i,rfl⟩
  | concern => exact fun _ h => h
  | choice =>
    apply (compatible (asserted w v (shadow w a)) (port (shadow w a))
      (judged w (shadow w a))).mpr
    rintro ⟨u,t⟩ h
    by_cases i : u = a
    · subst u
      refine ⟨(b,t),Prod.ext e rfl,?_,?_⟩ <;> simp [asserted,policy,judged,real,shadow,n]
    exact ⟨_,rfl,h,by simp [judged,real,shadow,i]⟩

variable (l : List Line)
theorem challenge (u : Setting)
    (h : ∀ w f, reg w = u → rulesHold v (read l) (applyTo l) w f → named w) :
    u.a.goal .t07 := by
  apply (Sight.separatesExactly _).mpr
  intro b j e
  apply Classical.byContradiction
  intro n
  let w := Jordan.retitle (Replies.model u) (fun _ => False)
  have g : holding w v := by
    intro k m
    exact (Seal.blind _ v _ k m).mpr ((Replies.attach _).2.2.1 (.inr k))
  exact h w (indistinct w v j) rfl ⟨fun _ m _ => g _ m,fun _ _ => dim w v j b n e _⟩

theorem characterization (u : Setting) :
    (∀ t f, reg t = u → rulesHold v (read (lines v)) (applyTo (lines v)) t f →
      named t) ↔ u.a.goal .t07 := by
  constructor
  · exact challenge v (lines v) u
  rintro h t f rfl g
  exact (laws v _).mpr (fun _ m => m) t f h g

end
end Basis.Correction
