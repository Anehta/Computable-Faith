import Basis.Order84
namespace Basis.DirectText
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200

variable (v : Setting) (s : accept v menu)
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

theorem all : fragment v := by
  intro i m
  simp only [old,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact one v s
  · exact two v s
  · exact three v s
  · exact six v s
  · exact seven v s
  · exact eleven v s
  · exact twelve v s
  · exact thirteen v s
  · exact fourteen v s
  · exact fifteen v s
  · exact sixteen v s
  · exact nineteen v s
  · exact twenty v s
  · exact throne v s
  · exact spirit v s
  · exact twentyfive v s
  · exact twentysix v s
  · exact fellowship v s
  · exact missions v s
  · exact rite v s
  · exact dead v s
  · exact future v s

omit s in
theorem coverage (t) :
    (∀ w, accept w menu → w.a.goal t) ↔ t ∈ old ∨ t = .t05 :=
  ⟨fun h => ((CloseRead.coverage t)).mp (fun w g => h w (before _ g)),
    fun h w g => h.elim (all w g t) (fun e => e.symm ▸ child w g)⟩

end Basis.DirectText
