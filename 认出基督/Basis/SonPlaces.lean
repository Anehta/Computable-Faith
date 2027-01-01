import Basis.SonGaps
import Basis.ReserveCosts

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

variable (v : Setting)

theorem finiteGiven (g : v.a.goal .t08) : pool v.a.Repairs := by
  refine ⟨0,[none,some v.a.father,some v.a.jesus,some v.a.spirit],?_⟩
  rintro (_|p) _
  · simp
  rcases g.2.1 p with rfl|rfl|rfl <;> simp

theorem tenWhenEight (f : fragment v) (g : v.a.goal .t08) :
    base .finite v ↔ Rooted.accept v ten :=
  ⟨fun s => ((balance _ _).mp s).2.1, fun a => (balance _ _).mpr ⟨f,a,finiteGiven v g⟩⟩

theorem fewerTests (g : v.a.goal .t08) :
    batch .finite v ↔ Role.four v.a.Repairs := (Role.equivalenceFour v g).symm

open Rooted.Local (vary)
theorem possible (scale : Scale) (b : Bits) : assumptions scale (vary b) := by
  refine ⟨Rooted.Local.smaller (Rooted.Local.stillFree b).1 index.2.1,pass scale _ ?_⟩
  exact ⟨some J,none,fun _ u => u.1⟩

theorem freedom (scale : Scale) (a : Item → Prop) :
    ∃ w, assumptions scale (Replies.reg w) ∧ Rooted.Local.bonus w ∧
      ∀ i ∈ old, (Replies.reg w).a.goal i ↔ a i := by
  classical
  let b := fun i => decide (a i)
  obtain ⟨_,p,g,j,_⟩ := Replies.attach (vary b)
  exact ⟨_,possible scale b,⟨Rooted.Local.stillFree b,p,j,g,_,Jordan.anything (vary b)⟩,
    fun i m => (Rooted.Local.unchanged b i m).trans (iff_of_eq decide_eq_true_eq)⟩

theorem noProof (scale : Scale) (i) (h : i ∈ old) :
    ¬∀ v, assumptions scale v → v.a.goal i := by
  obtain ⟨w,e,_,f⟩ := freedom scale (fun _ => False)
  exact fun s => (f _ h).mp (s _ e)

end Basis.Sonship
