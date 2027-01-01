import Basis.Pieces

namespace Basis.Focus
open Canon.Free Logos
set_option maxHeartbeats 3600000

/-- 共同根据 -/
theorem small01 : deduces .t01 (route .t01) := by
  intro v h
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have inhabitedWorld : asks v .inhabitedWorld := h .inhabitedWorld (by decide)
  have goodExample : asks v .goodExample := h .goodExample (by decide)
  have formerGlory : asks v .formerGlory := h .formerGlory (by decide)
  exact Source.root v meet bare inhabitedWorld formerGlory goodExample

/-- 同一位父 -/
theorem small02 : deduces .t02 (route .t02) := by
  intro v h
  have earlier : Transport.parent v := h .earlier (by decide)
  have ourFather : asks v .ourFather := h .ourFather (by decide)
  have sameAddress : asks v .sameAddress := h .sameAddress (by decide)
  exact Transport.prayer v earlier ourFather sameAddress

/-- 分辨与机会 -/
theorem small03 : deduces .t03 (route .t03) := by
  intro v h
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have separate : asks v .separate := h .separate (by decide)
  exact Source.capacity v meet bare separate

/-- 可见与不可见 -/
theorem small04 : deduces .t04 (route .t04) := by
  intro v h
  have via : asks v .via := h .via (by decide)
  have selfBan : asks v .selfBan := h .selfBan (by decide)
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have inhabitedWorld : asks v .inhabitedWorld := h .inhabitedWorld (by decide)
  have seen : asks v .seen := h .seen (by decide)
  have unseen : asks v .unseen := h .unseen (by decide)
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have formerGlory : asks v .formerGlory := h .formerGlory (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have eq := identity v namesake sameChild childWord
  have (x) (m : v.a.made x) : v.a.through v.a.jesus x := eq.symm ▸ via x m
  have g := ground v meet bare inhabitedWorld formerGlory
  obtain ⟨s,a,b⟩ := seen
  obtain ⟨t,c,d⟩ := unseen
  refine ⟨fun x m => ⟨g.1 _,?_⟩,⟨s,a,b,this s b⟩,⟨t,c,d,this t d⟩⟩
  intro h
  have own := (g.2 v.a.word).trans h
  exact selfBan _ (own.symm ▸ m) (own.symm ▸ via x m)

/-- 道与耶稣 -/
theorem small05 : deduces .t05 (route .t05) := by
  intro v h
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have onlySon : asks v .onlySon := h .onlySon (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have son := uniqueSon v childWord sameChild namesake (Saving.born assumes sonAlone) onlySon
  exact son

/-- 先在和荣耀 -/
theorem small06 : deduces .t06 (route .t06) := by
  intro v h
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have inhabitedWorld : asks v .inhabitedWorld := h .inhabitedWorld (by decide)
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have onlySon : asks v .onlySon := h .onlySon (by decide)
  have formerGlory : asks v .formerGlory := h .formerGlory (by decide)
  have presence : asks v .presence := h .presence (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have son := uniqueSon v childWord sameChild namesake (Saving.born assumes sonAlone) onlySon
  have here (w p) : v.a.present w p := by
    obtain ⟨z,h⟩ := inhabitedWorld w
    exact presence w p (Source.collect _ meet bare (.actual w) _ _ h)
  obtain ⟨w,prior,h⟩ := formerGlory
  refine ⟨fun u => here u _,⟨w,prior,here _ _,here _ _,?_⟩,_,son.2⟩
  exact son.1.symm ▸ h

/-- 像与分辨 -/
theorem small07 : deduces .t07 (route .t07) := by
  intro v h
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have separate : asks v .separate := h .separate (by decide)
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have icon : asks v .icon := h .icon (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have eq := identity v namesake sameChild childWord
  have born : v.a.begotten v.a.jesus := eq.symm ▸ (show v.a.begotten v.a.word from Saving.born assumes sonAlone)
  intro q
  apply (Information.identifiable_iff _ _ False).mpr
  intro x y same
  apply congrArg q
  apply Classical.byContradiction
  intro d
  obtain ⟨z,neq⟩ := separate x y d
  exact Source.collect _ meet bare (.discerns x y) v.a.jesus z neq (icon _ born _ _ same)

/-- 三位同体 -/
theorem small08 : deduces .t08 (route .t08) := by
  intro v h
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have inhabitedWorld : asks v .inhabitedWorld := h .inhabitedWorld (by decide)
  have goodExample : asks v .goodExample := h .goodExample (by decide)
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have onlySon : asks v .onlySon := h .onlySon (by decide)
  have formerGlory : asks v .formerGlory := h .formerGlory (by decide)
  have notBorn : asks v .notBorn := h .notBorn (by decide)
  have notOwnSource : asks v .notOwnSource := h .notOwnSource (by decide)
  have notOwnSender : asks v .notOwnSender := h .notOwnSender (by decide)
  have relations : asks v .relations := h .relations (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have sourceHelp : asks v .sourceHelp := h .sourceHelp (by decide)
  have sourceSpirit : asks v .sourceSpirit := h .sourceSpirit (by decide)
  have justOne : asks v .justOne := h .justOne (by decide)
  have sendHelp : asks v .sendHelp := h .sendHelp (by decide)
  have son := uniqueSon v childWord sameChild namesake (Saving.born assumes sonAlone) onlySon
  have one := Source.root v meet bare inhabitedWorld formerGlory goodExample
  have spirit := Derive.p24 v sourceHelp sourceSpirit justOne sendHelp
  exact Derive.p08 v one son spirit notBorn notOwnSource notOwnSender relations justOne

/-- 受生非受造 -/
theorem small09 : deduces .t09 (route .t09) := by
  intro v h
  have via : asks v .via := h .via (by decide)
  have selfBan : asks v .selfBan := h .selfBan (by decide)
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have assumes : asks v .assumes := h .assumes (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have eq := identity v namesake sameChild childWord
  have born : v.a.begotten v.a.jesus := eq.symm ▸ (show v.a.begotten v.a.word from Saving.born assumes sonAlone)
  refine ⟨born,?_⟩
  rw [eq]
  exact fun m => selfBan _ m (via _ m)

/-- 藉他而有 -/
theorem small10 : deduces .t10 (route .t10) := by
  intro v h
  have via : asks v .via := h .via (by decide)
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have eq := identity v namesake sameChild childWord
  exact fun x m => eq.symm ▸ via x m

end Basis.Focus
