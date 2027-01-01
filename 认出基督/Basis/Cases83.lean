import Basis.Loss101
import Basis.Fewer83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant
open Inverse (exampleGoals)

theorem keepAudit (q) (e : q = Key.son ∨ q = Key.license) (k)
    (a : q = Key.son → k = Key.sonAlone) (b : q = Key.license → k = Key.embodied)
    (no : ¬check (Role.audit q) k) : timedLost k := by
  refine pick _ k (fun i _ => Role.keeps q i) no ?_ ?_ (complete .apostle) (complete .dedicated) (by decide : (6:Nat) ≤ 9)
  · intro i m d
    rw [items] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact complete .bare
    · exact complete .earlier
    · rintro p ⟨u,_⟩
      rcases u with j|⟨_,z|⟨z,_⟩⟩
      · exact ⟨1,.inr (.inl ⟨Option.some.inj j,by decide⟩)⟩
      · rcases e with rfl|rfl <;> contradiction
      exact (d (b z).symm).elim
    · rintro p t (h|⟨h,_⟩|⟨_,⟨z,_⟩|⟨z,_⟩⟩)
      · contradiction
      · exact h
      · rcases e with rfl|rfl <;> contradiction
      exact (d (a z).symm).elim
    · apply (DirectText.atomize (Role.audit q) (R := fun x y => (Role.audit q).a.tick x < (Role.audit q).a.tick y)).mpr
      rcases e with rfl|rfl <;> decide
    · exact complete .covered
    · exact complete .report
    · exact complete .permanent
    · exact complete .everyone
    · exact complete .chainText
    · exact complete .connected
    · exact complete .received
  · rintro p (h|⟨h,_⟩|⟨_,⟨z,_⟩|⟨_,z⟩⟩)
    · contradiction
    · exact .inl (congrArg some h)
    · rcases e with rfl|rfl <;> contradiction
    exact absurd z (by decide : (1:Nat) ≠ 2)

theorem lossBear : timedLost .embodied := by
  refine keepAudit .license (.inr rfl) .embodied nofun (fun _ => rfl) ?_
  intro h
  obtain ⟨t,b⟩ := h F ⟨.inr ⟨rfl,.inr ⟨rfl,rfl⟩⟩,.inr (by decide)⟩
  rcases b with g|⟨g,_⟩|⟨_,⟨g,_⟩|⟨g,_⟩⟩ <;> contradiction

theorem lossSon : timedLost .sonAlone := by
  refine keepAudit .son (.inl rfl) .sonAlone (fun _ => rfl) nofun ?_
  exact fun h => absurd (h F 2 (.inr (.inr ⟨rfl,.inr ⟨rfl,rfl⟩⟩))) (by decide : F ≠ J)

abbrev emptyPatients : Setting := {good with a := {good.a with included := fun _ => False}}

theorem lossPatient : timedLost .covered := by
  refine pick emptyPatients _ ?_ (fun ⟨_,h⟩ => h) ?_ (complete .license)
    (complete .apostle) (complete .dedicated) (by decide : (6:Nat) ≤ 9)
  · intro i _
    have h := exampleGoals i
    cases i <;> try exact h
    case t16 =>
      obtain ⟨a,b,c,d,e,f,g,_⟩ := h
      exact ⟨a,b,c,d,e,f,g,fun _ r => r.elim⟩
  · intro i m n
    rw [items] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact complete .bare
    · exact complete .earlier
    · exact complete .embodied
    · exact complete .sonAlone
    · exact complete .later
    · contradiction
    · exact complete .report
    · exact complete .permanent
    · exact complete .everyone
    · exact complete .chainText
    · exact complete .connected
    · exact complete .received


abbrev orphan : Setting := {good with a := {good.a with sends := fun x y => x = i0 ∧ y = i1}}

theorem lossContact : timedLost .earlier := by
  refine pick orphan _ ?_ ?_ ?_ (complete .license) (apostle _ ⟨rfl,rfl⟩) (complete .dedicated) (by decide : (6:Nat) ≤ 9)
  · intro i _
    have h := exampleGoals i
    cases i <;> try exact h
    case t28 =>
      refine ⟨?_,h.2⟩
      intro u m
      refine ⟨m,i0,⟨rfl,rfl⟩,?_⟩
      change u ≠ i2 at m
      rcases u with _|(_|_)
      · exact .stay
      · exact .step .stay ⟨rfl,rfl⟩
      · exact (m rfl).elim
  · intro h
    have no : i2 ≠ i2 := Walk.transport (P := fun x => x ≠ i2) (h i2)
      (by decide : i0 ≠ i2) (fun _ _ _ e =>
        e.1.elim (fun a => a.2.symm ▸ (by decide : i1 ≠ i2))
          (fun a => a.1.symm ▸ (by decide : i0 ≠ i2)))
    exact no rfl
  · intro i m n
    rw [items] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact complete .bare
    · contradiction
    · exact complete .embodied
    · exact complete .sonAlone
    · exact complete .later
    · exact complete .covered
    · exact complete .report
    · exact complete .permanent
    · exact complete .everyone
    · exact complete .chainText
    · exact complete .connected
    · exact complete .received

theorem timed_loss (k) (m : k ∈ extras) : timedLost k := by
  by_cases b : k = .embodied
  · exact b.symm ▸ lossBear
  by_cases c : k = .covered
  · exact c.symm ▸ lossPatient
  by_cases d : k = .sonAlone
  · exact d.symm ▸ lossSon
  by_cases z : k = .earlier
  · exact z.symm ▸ lossContact
  exact transfer k m b c d z

theorem extra_loss (k) (m : k ∈ extras) : lost k := by
  obtain ⟨v,f,_,n,h⟩ := timed_loss k m
  exact ⟨v,f,n,h⟩

end Basis.Rooted
