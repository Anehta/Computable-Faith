import Basis.AtlasWhole
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

open Rooted.Local (crowd scope noGlory alike missing6 missing27 fromShare fromGifts)
def plain := [Key.meet,.bare,.inhabitedWorld,.goodExample]
def esteem := plain ++ [.revere,.praise]
def court := [Key.namesake,Key.onlySon,Key.childWord,Key.supply,Key.sonAlone,Key.finiteAgent,Key.ascentRecord,Key.honor,Key.installation,Key.returnPledge,Key.living,Key.everyone,Key.jurisdiction,Key.deadWitness,Key.hearAll,Key.answer,Key.emergence]

def limited (r p : Bool) (t : Item) :=
  if r ∧ t = .t01 then plain else
  if r ∧ t = .t25 then esteem else
  if p ∧ t = .t20 then court else route t

theorem oneWorld (v) (i : v.a.W) (s : accept v plain) : v.a.goal .t01 := by
  have a : Source.four v := s .meet (by decide)
  have b : Source.basic v := s .bare (by decide)
  have real (w) : v.a.real w v.a.root := by
    obtain ⟨x,h⟩ := s .inhabitedWorld (by decide) w
    exact Source.collect v a b (.actual w) _ x h
  have bottom (x) : v.a.before v.a.root x := by
    obtain ⟨y,k,l,_⟩ := a _ (.actual i) x v.a.root (real i)
    have eq : y = v.a.root := b _ _ l
    exact eq ▸ k
  refine ⟨v.a.root,⟨bottom,real,?_,fun p => (b p _ (bottom _)).symm⟩,
    fun _ k => (k.2.2.2 v.a.father).symm⟩
  intro q positive
  obtain ⟨x,h⟩ := s .goodExample (by decide) q positive
  exact Source.collect v a b (.positive q positive) _ x h

theorem reverence (v) (w : v.a.W) (s : accept v esteem) : v.a.goal .t25 := by
  obtain ⟨x,h,_⟩ := oneWorld v w (smaller s (by decide))
  have both (p) (c : p = v.a.father ∨ p = v.a.jesus ∨ p = v.a.spirit) :
      v.a.worship p ∧ v.a.glory p := by
    have a : v.a.worship p := (s .revere (by decide)) p c ((h.2.2.2 p).symm ▸ h)
    exact ⟨a,(s .praise (by decide)) p c a⟩
  exact ⟨both _ (.inl rfl),both _ (.inr (.inl rfl)),both _ (.inr (.inr rfl))⟩

theorem several (v) (plural : crowd v) (s : accept v court) : v.a.goal .t20 := by
  have call := dead v (smaller s (by decide))
  have h := ascended v (smaller s (by decide))
  obtain ⟨d,z,_⟩ := call.1
  have living : asks v .living := s .living (by decide)
  have both : asks v .everyone := s .everyone (by decide)
  obtain ⟨i,j,n,a,b⟩ := Saving.pair living (show ∃ i, v.a.dead i from ⟨d,z⟩) both plural
  have who (t) := (s .jurisdiction (by decide)) _ h.2.2.1 h.2.2.2 t
    ((both t).imp id (fun g => (call.2 t g).2.2))
  exact ⟨who,j,i,n.symm,b,a,who j,who i⟩

theorem noGloryPass : apart noGlory .formerGlory :=
  convert _ (by decide) (by decide) _ Rooted.Local.noGloryPass
theorem alikePass : apart alike .different :=
  convert _ (by decide) (by decide) _ Rooted.Local.alikePass

end Basis.Screen.ByQuestion
