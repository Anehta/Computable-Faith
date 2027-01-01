import Basis.Terms

namespace Basis.Derive
open Canon.Free Logos
set_option maxHeartbeats 700000

/-- 一位二性 -/
theorem p13 (v : Setting)
    (p05 : v.a.goal .t05)
    (ever : asks v .ever)
    (begins : asks v .begins)
    (divineBearer : asks v .divineBearer)
    (assumes : asks v .assumes)
    (twoKinds : asks v .twoKinds) :
    v.a.goal .t13 := by
  have ne : v.a.deity ≠ v.a.humanity := fun eq => begins (eq ▸ ever)
  have word : v.a.word = v.a.jesus := p05.1.symm
  refine ⟨⟨word,p05.2.1,ne,?_⟩,ever,begins⟩
  intro t ge
  have god := divineBearer _ p05.2.1 t
  have man : v.a.bears v.a.jesus v.a.humanity t := word ▸ assumes t ge
  refine ⟨fun n => ⟨twoKinds _ n t,?_⟩,_,⟨word.symm,god,man⟩,fun _ h => h.1.trans word⟩
  rintro (rfl|rfl)
  · exact god
  · exact man

/-- 中保 -/
theorem p14 (v : Setting)
    (p05 : v.a.goal .t05)
    (p13 : v.a.goal .t13)
    (supply : asks v .supply)
    (down : asks v .down)
    (license : asks v .license)
    (embodied : asks v .embodied)
    (sonAlone : asks v .sonAlone)
    (finiteAgent : asks v .finiteAgent)
    (divinity : asks v .divinity) :
    v.a.goal .t14 := by
  obtain ⟨n,fail⟩ := finiteAgent
  have settles (x) (r : v.a.Repairs x n) : x = some v.a.jesus ∧ v.a.human x := by
    have h := license x (down x 0 n (Nat.zero_le _) r).1
    cases x with
    | none => exact (fail r.2).elim
    | some p =>
      obtain ⟨t,b⟩ := embodied p h
      exact ⟨congrArg some (p05.2.2 p (sonAlone p t b)),h⟩
  have unlimited (m) : v.a.Repairs (some v.a.jesus) m := by
    obtain ⟨x,r⟩ := supply (n+m)
    have eq := (settles x (down _ n _ (by omega) r)).1
    exact eq ▸ down x m _ (by omega) r
  have god := ((p13.1.2.2.2 _ (Nat.le_refl _)).1 v.a.deity).mpr (.inl rfl)
  exact ⟨unlimited,fun x h => (settles x (h n)).1,
    (settles _ (unlimited n)).2,divinity _ _ god⟩

/-- 使人得生命 -/
theorem p11 (v : Setting)
    (p05 : v.a.goal .t05)
    (p14 : v.a.goal .t14)
    (p29 : v.a.goal .t29)
    (given : asks v .given)
    (lifeGoal : asks v .lifeGoal)
    (raiseGoal : asks v .raiseGoal) :
    v.a.goal .t11 := by
  obtain ⟨i,m,t,_⟩ := p29.2.2
  have enrolled := given i m t
  have goal (j) (h : v.a.people j) : v.a.goalLife v.a.jesus j :=
    p05.1.symm ▸ lifeGoal j h
  exact ⟨⟨i,enrolled,goal _ enrolled⟩,
    fun j p => ⟨raiseGoal _ _ p (goal _ p),goal _ p,p14.1 _⟩⟩

/-- 受难与埋葬 -/
theorem p15 (v : Setting)
    (p05 : v.a.goal .t05)
    (governor : asks v .governor)
    (crucifixion : asks v .crucifixion)
    (death : asks v .death)
    (grave : asks v .grave)
    (prisoner : asks v .prisoner)
    (toCross : asks v .toCross)
    (toDeath : asks v .toDeath)
    (toBurial : asks v .toBurial)
    (sameVictim : asks v .sameVictim)
    (later : asks v .later)
    (deathIndex : asks v .deathIndex)
    (trulyDead : asks v .trulyDead) :
    v.a.goal .t15 := by
  have victim : v.a.who v.a.order = some v.a.word :=
    prisoner.trans (congrArg some p05.1)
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
theorem p16 (v : Setting)
    (p05 : v.a.goal .t05)
    (p11 : v.a.goal .t11)
    (p14 : v.a.goal .t14)
    (p15 : v.a.goal .t15)
    (atoning : asks v .atoning)
    (covered : asks v .covered)
    (benefit : asks v .benefit) :
    v.a.goal .t16 := by
  obtain ⟨i,g,_⟩ := p11.1
  have pair := p15.1.2.2
  have heal (x) (h : v.a.included x) : v.a.heals v.a.word x :=
    benefit _ x pair.1.2 atoning h (p05.1 ▸ p14.1 (v.a.need x))
  exact ⟨_,rfl,pair.1.2,atoning,pair.2.1,pair.2.2,⟨i,heal i (covered i g)⟩,heal⟩

/-- 敬拜与荣耀 -/
theorem p25 (v : Setting)
    (p05 : v.a.goal .t05)
    (p10 : v.a.goal .t10)
    (jointWork : asks v .jointWork)
    (selfBan : asks v .selfBan)
    (revere : asks v .revere)
    (praise : asks v .praise) :
    v.a.goal .t25 := by
  have all : ∀ p x, v.a.made x → v.a.through p x := by
    intro p x m
    exact jointWork p x m (p05.1 ▸ p10 x m)
  have honors (p) : v.a.worship p ∧ v.a.glory p := by
    have free : ¬v.a.made (v.a.essence p) := fun h => selfBan _ h (all _ _ h)
    have w := revere p free (all p)
    exact ⟨w,praise p w⟩
  exact ⟨honors _,honors _,honors _⟩

/-- 圣灵称主 -/
theorem p22 (v : Setting)
    (p08 : v.a.goal .t08)
    (p24 : v.a.goal .t24)
    (p25 : v.a.goal .t25)
    (lordName : asks v .lordName) :
    v.a.goal .t22 := by
  have js : v.a.spirit ≠ v.a.jesus := Ne.symm p08.1.2.2
  have s := lordName _ p25.2.2.1
  have j := lordName _ p25.2.1.1
  refine ⟨p24.1.symm ▸ s,s,js,?_⟩
  rintro ⟨_,_,only⟩
  exact js ((only _ s).trans (only _ j).symm)

/-- 赐生命 -/
theorem p23 (v : Setting)
    (p11 : v.a.goal .t11)
    (p17 : v.a.goal .t17)
    (guest : asks v .guest)
    (renew : asks v .renew) :
    v.a.goal .t23 := by
  obtain ⟨i,yes,_⟩ := p11.1
  exact ⟨⟨i,renew p17.1 i (guest i yes)⟩,renew p17.1⟩

end Basis.Derive
