import Basis.Terms

namespace Basis.Derive
open Canon.Free Logos
set_option maxHeartbeats 700000

theorem from_first (v : Setting) (earlier : asks v .earlier) (i : v.a.I) :
    Walk v.a.sends v.a.first i := by
  suffices ∀ n, ∀ j, v.depth j = n → Walk v.a.sends v.a.first j from this _ i rfl
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro j eq
    by_cases h : j = v.a.first
    · subst j
      exact .stay
    obtain ⟨z,st,less⟩ := earlier j h
    exact .step (ih _ (eq ▸ less) z rfl) st

theorem back (v : Setting) (earlier : asks v .earlier) (inward : asks v .parentMember)
    (i : v.a.I) (m : v.a.member i) : v.a.member v.a.first :=
  Walk.transport (P := fun x => v.a.member x → v.a.member v.a.first)
    (from_first v earlier i) id (fun x y h s my => h (inward x y s my)) m

/-- 同一位父 -/
theorem p02 (v : Setting)
    (earlier : asks v .earlier)
    (ourFather : asks v .ourFather)
    (sameAddress : asks v .sameAddress) :
    v.a.goal .t02 := by
  have addr (x) : v.a.address x = v.a.father :=
    Walk.transport (P := fun y => v.a.address y = v.a.father) (from_first v earlier x)
      ourFather (fun i j e h => (sameAddress i j h).symm.trans e)
  exact ⟨addr,_,addr,fun _ p => (p v.a.first).symm.trans ourFather⟩

/-- 一个身体 -/
theorem p27 (v : Setting)
    (earlier : asks v .earlier)
    (parentMember : asks v .parentMember)
    (keepBody : asks v .keepBody)
    (different : asks v .different) :
    v.a.goal .t27 := by
  obtain ⟨j,mj,ne⟩ := different
  have common (i) : v.a.member i → v.a.body i = v.a.body v.a.first := by
    apply Walk.transport (P := fun x => v.a.member x → v.a.body x = v.a.body v.a.first)
      (from_first v earlier i)
    · exact fun _ => rfl
    · intro x y induct step members
      exact (keepBody _ _ step members).symm.trans (induct (parentMember x y step members))
  have start := back v earlier parentMember j mj
  exact ⟨⟨_,common,fun _ other => (other _ start).symm⟩,j,v.a.first,
    fun eq => ne (congrArg v.a.gift eq),mj,start,common _ mj,ne⟩

/-- 传承与万族 -/
theorem p28 (v : Setting)
    (p27 : v.a.goal .t27)
    (earlier : asks v .earlier)
    (parentMember : asks v .parentMember)
    (apostle : asks v .apostle)
    (dedicated : asks v .dedicated)
    (carry : asks v .carry)
    (firstField : asks v .firstField)
    (connected : asks v .connected)
    (continueMission : asks v .continueMission) :
    v.a.goal .t28 := by
  obtain ⟨⟨body,same,_⟩,⟨m,_,_,member,_⟩⟩ := p27
  have first := back v earlier parentMember m member
  constructor
  · intro i mi
    have path := from_first v earlier i
    refine ⟨?_,_,apostle,path⟩
    apply Walk.transport (P := fun x => v.a.member x → v.a.setApart x) path
        (fun _ => dedicated) _ mi
    exact fun x y g step ymem => carry x y step ymem (g (parentMember x y step ymem))
  · intro x
    have entry : ∃ j, v.a.member j ∧ v.a.membersSent j x := by
      apply Walk.transport (P := fun t => ∃ i, v.a.member i ∧ v.a.membersSent i t) (connected x)
      · exact ⟨_,first,firstField⟩
      · rintro a b ⟨i,mi,here⟩ step
        exact continueMission i a b mi here step
    obtain ⟨i,mi,reach⟩ := entry
    exact ⟨i,mi,reach,(same i mi).trans (same _ first).symm⟩

/-- 一洗与赦免 -/
theorem p29 (v : Setting)
    (p27 : v.a.goal .t27)
    (oneRite : asks v .oneRite)
    (penitent : asks v .penitent)
    (forgive : asks v .forgive) :
    v.a.goal .t29 := by
  obtain ⟨body,members,_⟩ := p27.1
  obtain ⟨i,mi,turn⟩ := penitent
  have one (j) (mj : v.a.member j) := oneRite j i mj mi ((members j mj).trans (members i mi).symm)
  exact ⟨⟨_,one,fun _ h => (h i mi).symm⟩,forgive,i,mi,turn,forgive i mi turn⟩

/-- 言说和归属 -/
theorem p26 (v : Setting)
    (p24 : v.a.goal .t24)
    (utter : asks v .utter)
    (inspire : asks v .inspire)
    (sourceText : asks v .sourceText)
    (chainText : asks v .chainText)
    (keepText : asks v .keepText) :
    v.a.goal .t26 := by
  have moved : v.a.moved v.a.spirit v.a.prophet := p24.1 ▸ inspire
  have first := sourceText _ _ _ moved utter
  have last := Walk.transport (P := v.a.behind v.a.spirit) chainText first
    (fun _ _ src path => keepText _ _ _ path src)
  exact ⟨utter,moved,first,last⟩

end Basis.Derive
