import Basis.Pieces

namespace Basis.Focus
open Canon.Free Logos
set_option maxHeartbeats 3600000

/-- 使人得生命 -/
theorem small11 : deduces .t11 (route .t11) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have onlySon : asks v .onlySon := h .onlySon (by decide)
  have given : asks v .given := h .given (by decide)
  have lifeGoal : asks v .lifeGoal := h .lifeGoal (by decide)
  have raiseGoal : asks v .raiseGoal := h .raiseGoal (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have supply : Finite.joint v.a.Repairs := h .supply (by decide)
  have license : asks v .license := h .license (by decide)
  have embodied : asks v .embodied := h .embodied (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have finiteAgent : Finite.outside v := h .finiteAgent (by decide)
  have penitent : asks v .penitent := h .penitent (by decide)
  have son := uniqueSon v childWord sameChild namesake (Saving.born assumes sonAlone) onlySon
  have able := capacity v son supply finiteAgent license embodied sonAlone
  obtain ⟨i,h,g⟩ := penitent
  have p := given i h g
  have a (j) (m : v.a.people j) : v.a.goalLife v.a.jesus j := son.1.symm ▸ lifeGoal _ m
  exact ⟨⟨i,p,a _ p⟩,fun j m => ⟨raiseGoal _ _ m (a _ m),a j m,able.1 _⟩⟩

/-- 受孕与所生者 -/
theorem small12 : deduces .t12 (route .t12) := by
  intro v h
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have mother : asks v .mother := h .mother (by decide)
  have virgin : asks v .virgin := h .virgin (by decide)
  have early : asks v .early := h .early (by decide)
  have agency : asks v .agency := h .agency (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have sourceHelp : asks v .sourceHelp := h .sourceHelp (by decide)
  have sourceSpirit : asks v .sourceSpirit := h .sourceSpirit (by decide)
  have justOne : asks v .justOne := h .justOne (by decide)
  have h := justOne _ _ sourceHelp sourceSpirit
  rw [Data.goal,← sameChild]
  exact ⟨mother,virgin,early,agency.trans h,childWord⟩

/-- 一位二性 -/
theorem small13 : deduces .t13 (route .t13) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have ever : asks v .ever := h .ever (by decide)
  have begins : asks v .begins := h .begins (by decide)
  have divineBearer : asks v .divineBearer := h .divineBearer (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have twoKinds : asks v .twoKinds := h .twoKinds (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have eq := identity v namesake sameChild childWord
  have born : v.a.begotten v.a.jesus := eq.symm ▸ (show v.a.begotten v.a.word from Saving.born assumes sonAlone)
  have ne : v.a.deity ≠ v.a.humanity := fun e => begins (e ▸ ever)
  refine ⟨⟨eq.symm,born,ne,?_⟩,ever,begins⟩
  intro t ge
  have god := divineBearer _ born t
  have man : v.a.bears v.a.jesus v.a.humanity t := eq.symm ▸ assumes t ge
  refine ⟨fun n => ⟨twoKinds _ n t,?_⟩,_,⟨eq,god,man⟩,fun _ h => h.1.trans eq.symm⟩
  rintro (rfl|rfl)
  · exact god
  · exact man

/-- 中保 -/
theorem small14 : deduces .t14 (route .t14) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have onlySon : asks v .onlySon := h .onlySon (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have divineBearer : asks v .divineBearer := h .divineBearer (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have supply : Finite.joint v.a.Repairs := h .supply (by decide)
  have license : asks v .license := h .license (by decide)
  have embodied : asks v .embodied := h .embodied (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have finiteAgent : Finite.outside v := h .finiteAgent (by decide)
  have divinity : asks v .divinity := h .divinity (by decide)
  have son := uniqueSon v childWord sameChild namesake (Saving.born assumes sonAlone) onlySon
  have able := capacity v son supply finiteAgent license embodied sonAlone
  exact ⟨able.1,able.2.1,able.2.2,divinity _ _ (divineBearer _ son.2.1 v.a.start)⟩

/-- 受难与埋葬 -/
theorem small15 : deduces .t15 (route .t15) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have governor : asks v .governor := h .governor (by decide)
  have crucifixion : asks v .crucifixion := h .crucifixion (by decide)
  have death : asks v .death := h .death (by decide)
  have grave : asks v .grave := h .grave (by decide)
  have prisoner : asks v .prisoner := h .prisoner (by decide)
  have toCross : asks v .toCross := h .toCross (by decide)
  have toDeath : asks v .toDeath := h .toDeath (by decide)
  have toBurial : asks v .toBurial := h .toBurial (by decide)
  have sameVictim : asks v .sameVictim := h .sameVictim (by decide)
  have later : asks v .later := h .later (by decide)
  have deathIndex : asks v .deathIndex := h .deathIndex (by decide)
  have trulyDead : asks v .trulyDead := h .trulyDead (by decide)
  have eq := identity v namesake sameChild childWord
  have victim : v.a.who v.a.order = some v.a.word :=
    prisoner.trans (congrArg some eq)
  have x := (sameVictim _ _ toCross).symm.trans victim
  have y := (sameVictim _ _ toDeath).symm.trans x
  have z := (sameVictim _ _ toBurial).symm.trans y
  have story : v.a.Story v.a.word :=
    ⟨⟨governor,victim⟩,⟨crucifixion,x⟩,⟨death,y⟩,⟨grave,z⟩⟩
  have first := Nat.lt_trans (later _ _ toCross) (later _ _ toDeath)
  have last := Nat.lt_trans (later _ _ toDeath) (later _ _ toBurial)
  refine ⟨story,⟨_,story,fun _ h => Option.some.inj (h.1.2.symm.trans victim)⟩,
    first,last,Nat.lt_trans first (later _ _ toBurial),?_⟩
  exact deathIndex ▸ trulyDead _ _ death y

/-- 为罪与医治 -/
theorem small16 : deduces .t16 (route .t16) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have onlySon : asks v .onlySon := h .onlySon (by decide)
  have given : asks v .given := h .given (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have supply : Finite.joint v.a.Repairs := h .supply (by decide)
  have license : asks v .license := h .license (by decide)
  have embodied : asks v .embodied := h .embodied (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have finiteAgent : Finite.outside v := h .finiteAgent (by decide)
  have grave : asks v .grave := h .grave (by decide)
  have prisoner : asks v .prisoner := h .prisoner (by decide)
  have toCross : asks v .toCross := h .toCross (by decide)
  have toDeath : asks v .toDeath := h .toDeath (by decide)
  have toBurial : asks v .toBurial := h .toBurial (by decide)
  have sameVictim : asks v .sameVictim := h .sameVictim (by decide)
  have atoning : asks v .atoning := h .atoning (by decide)
  have covered : asks v .covered := h .covered (by decide)
  have benefit : asks v .benefit := h .benefit (by decide)
  have penitent : asks v .penitent := h .penitent (by decide)
  have son := uniqueSon v childWord sameChild namesake (Saving.born assumes sonAlone) onlySon
  have able := capacity v son supply finiteAgent license embodied sonAlone
  obtain ⟨i,m,t⟩ := penitent
  have p := given i m t
  have o : v.a.who v.a.order = some v.a.word := prisoner.trans (congrArg some son.1)
  have x := (sameVictim _ _ toCross).symm.trans o
  have y := (sameVictim _ _ toDeath).symm.trans x
  have z := (sameVictim _ _ toBurial).symm.trans y
  have heal (a) (h : v.a.included a) : v.a.heals v.a.word a :=
    benefit _ a y atoning h (son.1 ▸ able.1 (v.a.need a))
  exact ⟨_,rfl,y,atoning,grave,z,⟨i,heal i (covered i p)⟩,heal⟩

end Basis.Focus
