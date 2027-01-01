import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


/- Suppose that a situation exists, and at least two individuals are
under discussion. These assumptions are *not* inferred from the outer
option used to count A0. Each may be switched on separately. -/
def crowd (v : Setting) := ∃ i j : v.a.I, i ≠ j
def scope (r p : Bool) (v : Setting) :=
    (r = true → Nonempty v.a.W) ∧ (p = true → crowd v)

theorem fromShare (v) (h : check v .formerGlory) : Nonempty v.a.W := by
  obtain ⟨w,_⟩ := (show share v from h)
  exact ⟨w⟩

theorem fromGifts (v) (h : check v .different) : crowd v := by
  obtain ⟨i,_,e⟩ := (show asks v .different from h)
  exact ⟨i,v.a.first,fun z => e (congrArg v.a.gift z)⟩

def plain := [Key.meet,.bare,.inhabitedWorld,.goodExample]
def esteem := plain ++ [.revere,.praise]
def court := [Key.namesake,.childWord,.ascentRecord,.honor,.installation,.returnPledge,
  .living,.everyone,.jurisdiction,.deadWitness,.hearAll,.answer,.emergence]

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

abbrev noGlory : Setting := {good with a := {good.a with prior := fun _ => False} }
abbrev alike : Setting := {good with a := {good.a with gift := fun _ => false} }


theorem noGloryPass : apart noGlory .formerGlory := by
  intro j m d
  have h := complete j
  by_cases eq_meet : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)


theorem alikePass : apart alike .different := by
  intro j m d
  have h := complete j
  by_cases eq_meet : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem missing6 : ¬noGlory.a.goal .t06 := by
  rintro ⟨_,⟨_,g,_⟩,_⟩
  exact g

theorem missing27 : ¬alike.a.goal .t27 := by
  rintro ⟨_,_,_,_,_,_,_,d⟩
  exact d rfl

end Basis.Rooted.Local
