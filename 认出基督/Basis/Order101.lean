import Basis.Needs101
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open DirectText (atomize)
variable (v : Setting) (s : core v)
include s

theorem fifteen : v.a.goal .t15 := by
  have eq := (child v s).1
  have prisoner : v.a.who v.a.order = some v.a.jesus := (s .prisoner (by decide))
  have victim : v.a.who v.a.order = some v.a.word := prisoner.trans (congrArg some eq)
  obtain ⟨f1,f2,f3⟩ := (atomize v (R := fun x y => v.a.who x = v.a.who y)).mp (s .sameVictim (by decide))
  obtain ⟨t1,t2,t3⟩ := (atomize v (R := fun x y => v.a.tick x < v.a.tick y)).mp (s .later (by decide))
  have x := f1.symm.trans victim
  have y := f2.symm.trans x
  have z := f3.symm.trans y
  have story : v.a.Story v.a.word :=
    ⟨⟨(s .governor (by decide)),victim⟩,⟨(s .crucifixion (by decide)),x⟩,⟨(s .death (by decide)),y⟩,⟨(s .grave (by decide)),z⟩⟩
  have first := Nat.lt_trans t1 t2
  exact ⟨story,⟨_,story,fun _ h => Option.some.inj (h.1.2.symm.trans victim)⟩,
    first,Nat.lt_trans t2 t3,Nat.lt_trans first t3,(s .trulyDead (by decide)) _ (s .death (by decide)) y⟩

theorem sixteen : v.a.goal .t16 := by
  have eq := (child v s).1
  obtain ⟨_,_,d,g⟩ := (fifteen v s).1
  obtain ⟨i,q⟩ := (show ∃ i, v.a.people i from (s .given (by decide)))
  have heal (j) (h : v.a.included j) : v.a.heals v.a.word j :=
    (s .benefit (by decide)) _ j d.2 (s .atoning (by decide)) h (eq ▸ (fourteen v s).1 (v.a.need j))
  exact ⟨_,rfl,d.2,(s .atoning (by decide)),g.1,g.2,⟨i,heal i ((s .covered (by decide)) _ q)⟩,heal⟩

theorem nineteen : v.a.goal .t19 := by
  have up : v.a.ascends v.a.jesus v.a.ascent := (child v s).1.symm ▸ (s .ascentRecord (by decide))
  have seat := (s .honor (by decide)) up
  exact ⟨up,seat,(s .installation (by decide)) seat,(s .returnPledge (by decide)) up⟩

theorem seventeen : v.a.goal .t17 :=
  Derive.p17 v (s .report (by decide)) (s .bodily (by decide)) (s .restDay (by decide)) (s .resurrection (by decide))

theorem eighteen : v.a.goal .t18 :=
  Derive.p18 v (child v s) (thirteen v s) (fifteen v s) (seventeen v s)
    (s .alreadyBorn (by decide)) (s .divineLife (by decide)) (s .permanent (by decide))

theorem throne : v.a.goal .t21 := by
  intro t g
  induction g with
  | refl => exact (nineteen v s).2.2.1
  | step previous ih =>
    have a : v.a.third ≤ v.a.ascent := s .afterThird (by decide)
    exact (s .succession (by decide)) _ _ previous ih
      ((eighteen v s).2 _ (Nat.le_trans a (Nat.le.step previous))).2

theorem twentyfive : v.a.goal .t25 :=
  Source.worship v (eight v s) (ten v s) (nine v s) (s .revere (by decide))
    (fun p => (s .praise (by decide)) p ((eight v s).2.1 p))

theorem twentytwo : v.a.goal .t22 :=
  Derive.p22 v (eight v s) (spirit v s) (twentyfive v s) (s .lordName (by decide))

theorem twentythree : v.a.goal .t23 :=
  Derive.p23 v (eleven v s) (seventeen v s) (s .guest (by decide)) (s .renew (by decide))

theorem twentysix : v.a.goal .t26 := by
  have inspired : v.a.moved v.a.spirit v.a.prophet := (spirit v s).1 ▸ (s .inspire (by decide))
  have msg := (s .sourceText (by decide)) inspired (s .utter (by decide))
  exact ⟨(s .utter (by decide)),inspired,msg,Walk.transport (P := v.a.behind v.a.spirit)
    (show Transport.record v from (s .chainText (by decide))) msg (fun _ _ a e => e.2 _ a)⟩

end Basis.Role
