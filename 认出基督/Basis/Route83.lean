import Basis.Rooted
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 9900000
set_option maxRecDepth 7900

variable (v : Setting) (s : accept v menu)
include s


theorem one : v.a.goal .t01 := Source.root v (s .meet (by decide)) (s .bare (by decide)) (s .inhabitedWorld (by decide)) (pre v (s .formerGlory (by decide))) (s .goodExample (by decide))

theorem two : v.a.goal .t02 := prayer v (s .earlier (by decide)) (s .ourFather (by decide)) (s .sameAddress (by decide))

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
  have here (w) : v.a.present w v.a.jesus :=
    (s .presence (by decide)) w _ son.2.1 ((h.2.2.2 v.a.jesus).symm ▸ h.2.1 w)
  obtain ⟨i,r,p,a⟩ := (show share v from s .formerGlory (by decide))
  exact ⟨here,⟨i,r,p,here _,son.1.symm ▸ a⟩,_,son.2⟩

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
  obtain ⟨m,b⟩ := (show Finite.outside v from s .finiteAgent (by decide))
  have identify (x) (one : v.a.Repairs x 0) (two : v.a.Repairs x m) :
      x = some v.a.jesus := by
    cases x with
    | none => exact (b two).elim
    | some t =>
      obtain ⟨u,h⟩ := (s .embodied (by decide)) t one
      exact congrArg some (son.2.2 _ ((s .sonAlone (by decide)) t u h))
  have able : v.a.Universal (some v.a.jesus) := by
    intro n
    obtain ⟨x,l,mx,t⟩ := (s .supply (by decide)) m n
    exact identify x l mx ▸ t
  have both := (thirteen v s).1.2.2.2 _ (Nat.le_refl _)
  exact ⟨able,fun x t => identify x (t 0) (t m),
    (s .license (by decide)) _ ((both.1 _).mpr (.inr rfl)),
    (s .divinity (by decide)) _ _ son.2.1 ((both.1 _).mpr (.inl rfl))⟩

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

end Basis.Rooted
