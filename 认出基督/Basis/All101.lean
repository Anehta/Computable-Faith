import Basis.Order101
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

variable (v : Setting) (s : core v)
include s

theorem fellowship : v.a.goal .t27 :=
  Source.fellowship v (s .earlier (by decide)) (s .keepBody (by decide)) (s .different (by decide))

theorem missions : v.a.goal .t28 :=
  Transport.commission v (s .earlier (by decide)) (fellowship v s) (s .apostle (by decide)) (s .dedicated (by decide)) (s .carry (by decide)) (s .firstField (by decide)) (s .connected (by decide))

theorem rite : v.a.goal .t29 :=
  Derive.p29 v (fellowship v s) (s .oneRite (by decide)) (s .penitent (by decide)) (s .forgive (by decide))

theorem dead : v.a.goal .t30 :=
  Derive.p30 v (s .deadWitness (by decide)) (s .hearAll (by decide)) (s .answer (by decide)) (s .emergence (by decide))

theorem twenty : v.a.goal .t20 :=
  Saving.judge (fellowship v s) (throne v s) (dead v s)
    (s .living (by decide)) (s .everyone (by decide)) (s .arrive (by decide)) (s .jurisdiction (by decide))

theorem future : v.a.goal .t31 := by
  have hope (i) (m : v.a.welcomed i) (t) (g : v.a.beginning ≤ t) : v.a.Future i t := by
    have reside : v.a.home i t := by
      induction g with
      | refl => exact (s .entry (by decide)) _ m
      | step a ih => exact (s .noExile (by decide)) _ _ m a ih
    exact ⟨(s .inhabit (by decide)) _ _ m g reside,reside,(s .noTears (by decide)) _ _ m g reside,(s .noDeath (by decide)) _ _ m g reside⟩
  obtain ⟨i,x⟩ := (show asks v .received from (s .received (by decide)))
  exact ⟨(s .afterComing (by decide)),hope,i,fun t g => (hope i x t g).1⟩

theorem fromCore : v.a.Full := by
  intro t
  cases t with
  | t01 => exact one v s
  | t02 => exact two v s
  | t03 => exact three v s
  | t04 => exact fourth v s
  | t05 => exact child v s
  | t06 => exact six v s
  | t07 => exact seven v s
  | t08 => exact eight v s
  | t09 => exact nine v s
  | t10 => exact ten v s
  | t11 => exact eleven v s
  | t12 => exact twelve v s
  | t13 => exact thirteen v s
  | t14 => exact fourteen v s
  | t15 => exact fifteen v s
  | t16 => exact sixteen v s
  | t17 => exact seventeen v s
  | t18 => exact eighteen v s
  | t19 => exact nineteen v s
  | t20 => exact twenty v s
  | t21 => exact throne v s
  | t22 => exact twentytwo v s
  | t23 => exact twentythree v s
  | t24 => exact spirit v s
  | t25 => exact twentyfive v s
  | t26 => exact twentysix v s
  | t27 => exact fellowship v s
  | t28 => exact missions v s
  | t29 => exact rite v s
  | t30 => exact dead v s
  | t31 => exact future v s

omit s v in
theorem all (w : Setting) (h : accept w menu) : w.a.Full := fromCore w (common _ h)

omit s v in
theorem high : price menu := all

end Basis.Role
