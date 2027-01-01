import Basis.Journey83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 9900000
set_option maxRecDepth 7900

variable (v : Setting) (s : accept v menu)
include s


theorem fellowship : v.a.goal .t27 :=
  body v (s .earlier (by decide)) (s .keepBody (by decide)) (s .different (by decide))

theorem missions : v.a.goal .t28 := by
  obtain ⟨⟨_,common,_⟩,⟨i,_,_,hi,_⟩⟩ := fellowship v s
  have path : network v := s .earlier (by decide)
  have atStart := initial v path i hi
  obtain ⟨j,a,fromJ⟩ := (show line v from s .apostle (by decide))
  constructor
  · intro u m
    have forward := memberPath v path u m
    have route := Transport.change forward (s := v.a.sends) (fun _ _ d => d.1)
    refine ⟨?_,j,a,fromJ.chain route⟩
    exact Walk.transport (P := fun x => v.a.member x → v.a.setApart x)
      forward (fun _ => s .dedicated (by decide))
      (fun x y h e n => (s .carry (by decide)) x y e.1 n (h (e.2 n))) m
  intro z
  obtain ⟨y,m,g⟩ := Walk.transport (P := Transport.present v)
    ((show Transport.mission v from s .connected (by decide)) z)
    (s .firstField (by decide)) (fun _ _ e t => t.2 e)
  exact ⟨y,m,g,(common _ m).trans (common _ atStart).symm⟩

theorem rite : v.a.goal .t29 :=
  Derive.p29 v (fellowship v s) (s .oneRite (by decide)) (s .penitent (by decide)) (s .forgive (by decide))

theorem dead : v.a.goal .t30 :=
  Derive.p30 v (s .deadWitness (by decide)) (s .hearAll (by decide)) (s .answer (by decide)) (s .emergence (by decide))

theorem twenty : v.a.goal .t20 := by
  have call := dead v s
  have h := nineteen v s
  obtain ⟨d,z,_⟩ := call.1
  obtain ⟨x,y,e,_⟩ := (fellowship v s).2
  have living : asks v .living := s .living (by decide)
  have both : asks v .everyone := s .everyone (by decide)
  obtain ⟨i,j,n,a,b⟩ := Saving.pair living (show ∃ i, v.a.dead i from ⟨d,z⟩) both ⟨x,y,e⟩
  have who (t) := (s .jurisdiction (by decide)) _ h.2.2.1 h.2.2.2 t
    ((both t).imp id (fun g => (call.2 t g).2.2))
  exact ⟨who,j,i,n.symm,b,a,who j,who i⟩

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

end Basis.Rooted
