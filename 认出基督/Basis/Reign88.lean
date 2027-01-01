import Basis.Persons88
namespace Basis.CloseRead
open Canon.Free Previous Logos
set_option maxHeartbeats 6500000
set_option maxRecDepth 6000

variable (v : Setting) (s : accept v menu)
include s

theorem fifteen : v.a.goal .t15 := by
  have eq := (child v s).1
  have prisoner : v.a.who v.a.order = some v.a.jesus := (s .prisoner (by decide))
  have victim : v.a.who v.a.order = some v.a.word := prisoner.trans (congrArg some eq)
  have step : asks v .sameVictim := (s .sameVictim (by decide))
  have later : asks v .later := (s .later (by decide))
  have x := (step _ _ (s .toCross (by decide))).symm.trans victim
  have y := (step _ _ (s .toDeath (by decide))).symm.trans x
  have z := (step _ _ (s .toBurial (by decide))).symm.trans y
  have story : v.a.Story v.a.word :=
    ⟨⟨(s .governor (by decide)),victim⟩,⟨(s .crucifixion (by decide)),x⟩,⟨(s .death (by decide)),y⟩,⟨(s .grave (by decide)),z⟩⟩
  have first := Nat.lt_trans (later _ _ (s .toCross (by decide))) (later _ _ (s .toDeath (by decide)))
  have last := Nat.lt_trans (later _ _ (s .toDeath (by decide))) (later _ _ (s .toBurial (by decide)))
  refine ⟨story,⟨_,story,fun _ h => Option.some.inj (h.1.2.symm.trans victim)⟩,
    first,last,Nat.lt_trans first (later _ _ (s .toBurial (by decide))),?_⟩
  have index : v.a.tick v.a.expiry = v.a.died := (s .deathIndex (by decide))
  exact index ▸ (s .trulyDead (by decide)) _ (s .death (by decide)) y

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

theorem throne : v.a.goal .t21 := by
  have u := nineteen v s
  have life := Short.alive v u (s .report (by decide)) (s .permanent (by decide))
  intro t g
  induction g with
  | refl => exact u.2.2.1
  | step previous ih => exact (s .succession (by decide)) _ _ previous ih (life _ (Nat.le.step previous))

theorem after : v.a.died < v.a.ascent ∧ ∀ t, v.a.ascent ≤ t → v.a.lives v.a.jesus t := by
  have life := Short.alive v (nineteen v s) (s .report (by decide)) (s .permanent (by decide))
  exact ⟨Nat.lt_of_not_le (fun h => (fifteen v s).2.2.2.2.2 ((child v s).1 ▸ life _ h)),life⟩

theorem twentyfive : v.a.goal .t25 := by
  obtain ⟨x,h,_⟩ := one v s
  have both (p) (c : p = v.a.father ∨ p = v.a.jesus ∨ p = v.a.spirit) :
      v.a.worship p ∧ v.a.glory p := by
    have a : v.a.worship p := (s .revere (by decide)) p c ((h.2.2.2 p).symm ▸ h)
    exact ⟨a,(s .praise (by decide)) p c a⟩
  exact ⟨both _ (.inl rfl),both _ (.inr (.inl rfl)),both _ (.inr (.inr rfl))⟩

theorem twentysix : v.a.goal .t26 := by
  have inspired : v.a.moved v.a.spirit v.a.prophet := (spirit v s).1 ▸ (s .inspire (by decide))
  have msg := (s .sourceText (by decide)) inspired (s .utter (by decide))
  exact ⟨(s .utter (by decide)),inspired,msg,Walk.transport (P := v.a.behind v.a.spirit)
    (show Transport.record v from (s .chainText (by decide))) msg (fun _ _ a e => e.2 _ a)⟩

end Basis.CloseRead
