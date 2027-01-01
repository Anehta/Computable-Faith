import Basis.DirectText
namespace Basis.DirectText
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200

variable (v : Setting) (s : accept v menu)
include s

theorem one : v.a.goal .t01 := Source.root v (s .meet (by decide)) (s .bare (by decide)) (s .inhabitedWorld (by decide)) (s .formerGlory (by decide)) (s .goodExample (by decide))

theorem two : v.a.goal .t02 := Transport.prayer v (s .earlier (by decide)) (s .ourFather (by decide)) (s .sameAddress (by decide))

theorem three : v.a.goal .t03 := Source.capacity v (s .meet (by decide)) (s .bare (by decide)) (s .separate (by decide))

theorem child : v.a.goal .t05 := by
  have h : v.a.named v.a.conceived = some v.a.jesus := (s .namesake (by decide))
  have c : v.a.named v.a.conceived = some v.a.word := (s .childWord (by decide))
  have e := Option.some.inj (h.symm.trans c)
  have born : v.a.begotten v.a.word := Saving.born (v := v) (s .assumes (by decide)) (s .sonAlone (by decide))
  have g : v.a.begotten v.a.jesus := e.symm ▸ born
  exact ⟨e,g,fun p u => (s .onlySon (by decide)) p _ u g⟩

theorem six : v.a.goal .t06 := by
  have son := child v s
  obtain ⟨x,h,_⟩ := one v s
  have here (w p) : v.a.present w p := (s .presence (by decide)) w p ((h.2.2.2 p).symm ▸ h.2.1 w)
  obtain ⟨w,r,a⟩ := (show asks v .formerGlory from (s .formerGlory (by decide)))
  refine ⟨fun u => here u _,⟨w,r,here _ _,here _ _,?_⟩,_,son.2⟩
  exact son.1.symm ▸ a

theorem seven : v.a.goal .t07 := by
  intro q
  apply (Information.identifiable_iff _ _ False).mpr
  intro x y sameImage
  apply congrArg q
  apply Classical.byContradiction
  intro d
  obtain ⟨z,neq⟩ := (s .separate (by decide)) x y d
  have low : v.a.see (v.a.essence v.a.jesus) x = v.a.see (v.a.essence v.a.jesus) y :=
    (s .icon (by decide)) _ (child v s).2.1 _ _ sameImage
  exact Source.collect v (s .meet (by decide)) (s .bare (by decide)) (.discerns x y) v.a.jesus z neq low

theorem thirteen : v.a.goal .t13 := by
  obtain ⟨eq,born,_⟩ := child v s
  have ever : v.a.eternal v.a.deity := (s .ever (by decide))
  have begins : ¬v.a.eternal v.a.humanity := (s .begins (by decide))
  have ne : v.a.deity ≠ v.a.humanity := fun e => begins (e ▸ ever)
  refine ⟨⟨eq.symm,born,ne,?_⟩,ever,begins⟩
  intro t ge
  have god : v.a.bears v.a.jesus v.a.deity t := (s .divineBearer (by decide)) _ born t ge
  have man : v.a.bears v.a.jesus v.a.humanity t := eq.symm ▸ (s .assumes (by decide)) t ge
  refine ⟨fun n => ⟨(s .twoKinds (by decide)) _ n t born ge,?_⟩,_,⟨eq,god,man⟩,fun _ h => h.1.trans eq.symm⟩
  rintro (rfl|rfl)
  · exact god
  · exact man

theorem fourteen : v.a.goal .t14 := by
  have son := child v s
  have able := Focus.capacity v son (s .supply (by decide)) (s .finiteAgent (by decide)) (s .license (by decide)) (s .embodied (by decide)) (s .sonAlone (by decide))
  have nature := (s .divineBearer (by decide)) _ son.2.1 v.a.start (Nat.le_refl _)
  exact ⟨able.1,able.2.1,able.2.2,(s .divinity (by decide)) _ _ son.2.1 nature⟩

theorem eleven : v.a.goal .t11 := by
  have son := child v s
  obtain ⟨i,g⟩ := (show ∃ i, v.a.people i from (s .given (by decide)))
  have a (j) (m : v.a.people j) : v.a.goalLife v.a.jesus j := son.1.symm ▸ (s .lifeGoal (by decide)) _ m
  exact ⟨⟨i,g,a i g⟩,fun j m => ⟨(s .raiseGoal (by decide)) _ _ son.2.1 m (a _ m),a j m,(fourteen v s).1 _⟩⟩

theorem spirit : v.a.goal .t24 := by
  have p : v.a.origin v.a.father v.a.helper := (s .sourceHelp (by decide))
  have m : v.a.mission v.a.jesus v.a.helper := (s .sendHelp (by decide))
  have i : v.a.helper = v.a.spirit := (s .sourceSpirit (by decide)) _ p m
  exact ⟨i,i ▸ p,i ▸ m,_,⟨i ▸ p,i ▸ m⟩,fun _ g => (s .sourceSpirit (by decide)) _ g.1 g.2⟩

theorem twelve : v.a.goal .t12 := by
  have origin : v.a.source v.a.delivered = v.a.helper := (s .agency (by decide))
  exact ⟨(s .mother (by decide)),(s .virgin (by decide)),(s .early (by decide)),origin.trans (spirit v s).1,(s .childWord (by decide))⟩

end Basis.DirectText
