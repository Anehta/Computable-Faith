import Basis.Pieces

namespace Basis.Focus
open Canon.Free Logos
set_option maxHeartbeats 3600000

/-- 第三日 -/
theorem small17 : deduces .t17 (route .t17) := by
  intro v h
  have report : asks v .report := h .report (by decide)
  have bodily : asks v .bodily := h .bodily (by decide)
  have restDay : asks v .restDay := h .restDay (by decide)
  have resurrection : asks v .resurrection := h .resurrection (by decide)
  exact Derive.p17 v report bodily restDay resurrection

/-- 死与不再死 -/
theorem small18 : deduces .t18 (route .t18) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have divineBearer : asks v .divineBearer := h .divineBearer (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have death : asks v .death := h .death (by decide)
  have prisoner : asks v .prisoner := h .prisoner (by decide)
  have toCross : asks v .toCross := h .toCross (by decide)
  have toDeath : asks v .toDeath := h .toDeath (by decide)
  have sameVictim : asks v .sameVictim := h .sameVictim (by decide)
  have deathIndex : asks v .deathIndex := h .deathIndex (by decide)
  have trulyDead : asks v .trulyDead := h .trulyDead (by decide)
  have report : asks v .report := h .report (by decide)
  have bodily : asks v .bodily := h .bodily (by decide)
  have alreadyBorn : asks v .alreadyBorn := h .alreadyBorn (by decide)
  have divineLife : asks v .divineLife := h .divineLife (by decide)
  have permanent : asks v .permanent := h .permanent (by decide)
  have eq := identity v namesake sameChild childWord
  have born : v.a.begotten v.a.jesus := eq.symm ▸ (show v.a.begotten v.a.word from Saving.born assumes sonAlone)
  have x := (sameVictim _ _ toCross).symm.trans prisoner
  have y := (sameVictim _ _ toDeath).symm.trans x
  have god := divineLife _ _ (divineBearer _ born v.a.died)
  have perished : ¬v.a.lives v.a.jesus v.a.died := deathIndex ▸ trulyDead _ _ death y
  obtain ⟨n,dt,lt,w⟩ := report
  refine ⟨⟨god,perished⟩,?_⟩
  intro t le
  have after := Nat.le_trans lt le
  have start := Nat.le_trans alreadyBorn (Nat.le_trans (Nat.le_of_lt dt) after)
  exact ⟨eq.symm ▸ assumes _ start,Derive.forever _ (bodily _ _ w)
    (fun j ge => permanent j (Nat.lt_of_lt_of_le dt ge)) _ after⟩

/-- 升天和再来 -/
theorem small19 : deduces .t19 (route .t19) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have ascentRecord : asks v .ascentRecord := h .ascentRecord (by decide)
  have honor : asks v .honor := h .honor (by decide)
  have installation : asks v .installation := h .installation (by decide)
  have returnPledge : asks v .returnPledge := h .returnPledge (by decide)
  have eq := identity v namesake sameChild childWord
  have up : v.a.ascends v.a.jesus v.a.ascent := eq.symm ▸ ascentRecord
  have seat := honor _ up
  exact ⟨up,seat,installation _ seat,returnPledge _ up⟩

/-- 审判范围 -/
theorem small20 : deduces .t20 (route .t20) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have report : asks v .report := h .report (by decide)
  have bodily : asks v .bodily := h .bodily (by decide)
  have permanent : asks v .permanent := h .permanent (by decide)
  have ascentRecord : asks v .ascentRecord := h .ascentRecord (by decide)
  have honor : asks v .honor := h .honor (by decide)
  have installation : asks v .installation := h .installation (by decide)
  have living : asks v .living := h .living (by decide)
  have everyone : asks v .everyone := h .everyone (by decide)
  have arrive : asks v .arrive := h .arrive (by decide)
  have jurisdiction : asks v .jurisdiction := h .jurisdiction (by decide)
  have afterThird : asks v .afterThird := h .afterThird (by decide)
  have succession : asks v .succession := h .succession (by decide)
  have different : asks v .different := h .different (by decide)
  have deadWitness : asks v .deadWitness := h .deadWitness (by decide)
  have hearAll : asks v .hearAll := h .hearAll (by decide)
  have answer : asks v .answer := h .answer (by decide)
  have emergence : asks v .emergence := h .emergence (by decide)
  have rule := duration v namesake sameChild childWord report bodily permanent ascentRecord honor installation afterThird succession
  have raising := Derive.p30 v deadWitness hearAll answer emergence
  obtain ⟨i,_,d⟩ := different
  have two : ∃ i j : v.a.I, i ≠ j :=
    ⟨i,v.a.first,fun e => d (congrArg v.a.gift e)⟩
  obtain ⟨l,w,n,hh,ww⟩ := Saving.pair living deadWitness everyone two
  have every (j) := jurisdiction _ (rule _ arrive) j
    ((everyone j).imp id (fun h => (raising.2 j h).2.2))
  exact ⟨every,w,l,n.symm,ww,hh,every w,every l⟩

/-- 不更替 -/
theorem small21 : deduces .t21 (route .t21) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have report : asks v .report := h .report (by decide)
  have bodily : asks v .bodily := h .bodily (by decide)
  have permanent : asks v .permanent := h .permanent (by decide)
  have ascentRecord : asks v .ascentRecord := h .ascentRecord (by decide)
  have honor : asks v .honor := h .honor (by decide)
  have installation : asks v .installation := h .installation (by decide)
  have afterThird : asks v .afterThird := h .afterThird (by decide)
  have succession : asks v .succession := h .succession (by decide)
  have rule := duration v namesake sameChild childWord report bodily permanent ascentRecord honor installation afterThird succession
  exact rule

/-- 圣灵称主 -/
theorem small22 : deduces .t22 (route .t22) := by
  intro v h
  have via : asks v .via := h .via (by decide)
  have selfBan : asks v .selfBan := h .selfBan (by decide)
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have inhabitedWorld : asks v .inhabitedWorld := h .inhabitedWorld (by decide)
  have formerGlory : asks v .formerGlory := h .formerGlory (by decide)
  have notOwnSender : asks v .notOwnSender := h .notOwnSender (by decide)
  have lordName : asks v .lordName := h .lordName (by decide)
  have sourceHelp : asks v .sourceHelp := h .sourceHelp (by decide)
  have sourceSpirit : asks v .sourceSpirit := h .sourceSpirit (by decide)
  have justOne : asks v .justOne := h .justOne (by decide)
  have sendHelp : asks v .sendHelp := h .sendHelp (by decide)
  have revere : Source.esteem v := h .revere (by decide)
  have allH := honorAll v via selfBan meet bare inhabitedWorld formerGlory revere
  have sent := Derive.p24 v sourceHelp sourceSpirit justOne sendHelp
  have sj : v.a.spirit ≠ v.a.jesus := by
    intro e
    have own : v.a.mission v.a.jesus v.a.jesus := e ▸ sent.2.2.1
    exact notOwnSender _ own
  have s := lordName _ (allH v.a.spirit)
  have j := lordName _ (allH v.a.jesus)
  refine ⟨lordName _ (allH _),s,sj,?_⟩
  rintro ⟨_,_,only⟩
  exact sj ((only _ s).trans (only _ j).symm)

/-- 赐生命 -/
theorem small23 : deduces .t23 (route .t23) := by
  intro v h
  have given : asks v .given := h .given (by decide)
  have report : asks v .report := h .report (by decide)
  have bodily : asks v .bodily := h .bodily (by decide)
  have resurrection : asks v .resurrection := h .resurrection (by decide)
  have guest : asks v .guest := h .guest (by decide)
  have renew : asks v .renew := h .renew (by decide)
  have penitent : asks v .penitent := h .penitent (by decide)
  obtain ⟨i,m,h⟩ := penitent
  obtain ⟨t,a,_,g⟩ := report
  have yes := resurrection t a (bodily _ _ g)
  exact ⟨⟨i,renew yes i (guest i (given i m h))⟩,renew yes⟩

/-- 保惠师与圣灵 -/
theorem small24 : deduces .t24 (route .t24) := by
  intro v h
  have sourceHelp : asks v .sourceHelp := h .sourceHelp (by decide)
  have sourceSpirit : asks v .sourceSpirit := h .sourceSpirit (by decide)
  have justOne : asks v .justOne := h .justOne (by decide)
  have sendHelp : asks v .sendHelp := h .sendHelp (by decide)
  exact Derive.p24 v sourceHelp sourceSpirit justOne sendHelp

/-- 敬拜与荣耀 -/
theorem small25 : deduces .t25 (route .t25) := by
  intro v h
  have via : asks v .via := h .via (by decide)
  have selfBan : asks v .selfBan := h .selfBan (by decide)
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have inhabitedWorld : asks v .inhabitedWorld := h .inhabitedWorld (by decide)
  have formerGlory : asks v .formerGlory := h .formerGlory (by decide)
  have revere : Source.esteem v := h .revere (by decide)
  have praise : asks v .praise := h .praise (by decide)
  have allH := honorAll v via selfBan meet bare inhabitedWorld formerGlory revere
  exact ⟨⟨allH _,praise _ (allH _)⟩,⟨allH _,praise _ (allH _)⟩,⟨allH _,praise _ (allH _)⟩⟩

/-- 言说和归属 -/
theorem small26 : deduces .t26 (route .t26) := by
  intro v h
  have sourceHelp : asks v .sourceHelp := h .sourceHelp (by decide)
  have sourceSpirit : asks v .sourceSpirit := h .sourceSpirit (by decide)
  have justOne : asks v .justOne := h .justOne (by decide)
  have utter : asks v .utter := h .utter (by decide)
  have inspire : asks v .inspire := h .inspire (by decide)
  have sourceText : asks v .sourceText := h .sourceText (by decide)
  have chainText : Transport.record v := h .chainText (by decide)
  have m := justOne _ _ sourceHelp sourceSpirit
  have inspired : v.a.moved v.a.spirit v.a.prophet := m ▸ inspire
  have firstWord := sourceText _ _ _ inspired utter
  exact ⟨utter,inspired,firstWord,Walk.transport (P := v.a.behind v.a.spirit)
    chainText firstWord (fun _ _ a e => e.2 _ a)⟩

end Basis.Focus
