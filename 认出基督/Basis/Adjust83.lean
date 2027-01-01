import Basis.Result83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)


/- A lower bound may use an auxiliary structure. The old goals used
when returning to v below are precisely fields not altered by padding.
In particular no new judgement, presence or healing is carried back. -/
abbrev pad (v : Setting) : Setting := {v with a := {v.a with
  present := fun _ _ => True
  judges := fun _ _ => True
  human := fun _ => True
  included := fun _ => True
  heals := fun _ _ => True
  membersSent := fun _ _ => True } }

def fee := [Key.presence,Key.license,Key.sonAlone,Key.earlier,Key.penitent,Key.arrive]

variable (v : Setting) (aux : DirectText.accept v fee)

include aux in
theorem padded (j : Key) (h : DirectText.check v j) : check (pad v) j := by
  by_cases b : j = .meet
  · subst j
    intro q i
    apply (show Source.four v from h) q
    cases i with
    | actual t => exact @Source.Test.actual v.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns v.a x y
    | offers x y => exact @Source.Test.offers v.a x y
  by_cases b1 : j = .earlier
  · subst j; exact fromOld _ h
  by_cases b2 : j = .formerGlory
  · subst j
    obtain ⟨w,t,g⟩ := (show asks v .formerGlory from h)
    exact ⟨w,t,trivial,g⟩
  by_cases b3 : j = .presence
  · subst j; exact fun _ _ _ _ => trivial
  by_cases b4 : j = .supply
  · subst j; exact small _ h
  by_cases b5 : j = .license
  · subst j; exact fun _ _ => trivial
  by_cases b6 : j = .embodied
  · subst j; exact fun p t => h p ((aux .license (by decide)) _ t.1)
  by_cases b7 : j = .covered
  · subst j; exact ⟨v.a.first,trivial⟩
  by_cases b8 : j = .benefit
  · subst j; exact fun _ _ _ _ _ _ => trivial
  by_cases b9 : j = .jurisdiction
  · subst j; exact fun _ _ _ _ _ => trivial
  by_cases b10 : j = .apostle
  · subst j; exact apostle _ h
  by_cases b11 : j = .firstField
  · subst j
    obtain ⟨i,m,_⟩ := (show asks v .penitent from aux .penitent (by decide))
    exact ⟨i,m,trivial⟩
  by_cases b12 : j = .connected
  · subst j
    intro i
    exact Transport.change (h i) (s := Transport.going (pad v))
      (fun _ _ u => ⟨u.1,fun ⟨x,m,_⟩ => ⟨x,m,trivial⟩⟩)
  by_cases b13 : j = .continueMission
  · subst j
    exact fun i _ _ m _ _ => ⟨i,m,trivial⟩
  cases j <;> rename_i k <;> cases k <;> first | exact h | contradiction

end Basis.Rooted
