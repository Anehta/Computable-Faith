import Basis.Terms

namespace Basis.Derive
open Canon.Free Logos
set_option maxHeartbeats 700000

theorem forever (property : Nat → Prop) {first : Nat} (start : property first)
    (step : ∀ i, first ≤ i → property i → property (i+1)) :
    ∀ t, first ≤ t → property t := by
  intro t ge
  induction ge with
  | refl => exact start
  | step le ih => exact step _ le ih

/-- 第三日 -/
theorem p17 (v : Setting)
    (report : asks v .report)
    (bodily : asks v .bodily)
    (restDay : asks v .restDay)
    (resurrection : asks v .resurrection) :
    v.a.goal .t17 := by
  obtain ⟨n,dt,le,h⟩ := report
  have alive := bodily _ _ h
  have lower (j) (pos : v.a.died < j) (life : v.a.lives v.a.jesus j) :
      v.a.third ≤ j := by
    have ne : j ≠ v.a.died + 1 := fun k => restDay (k ▸ life)
    unfold Data.third
    omega
  have eq := Nat.le_antisymm le (lower n dt alive)
  have first : v.a.Earliest v.a.third :=
    ⟨eq ▸ dt,eq ▸ alive,lower⟩
  exact ⟨resurrection n dt alive,first,_,first,fun _ w =>
    Nat.le_antisymm (w.2.2 _ first.1 first.2.1) (first.2.2 _ w.1 w.2.1)⟩

/-- 死与不再死 -/
theorem p18 (v : Setting)
    (p05 : v.a.goal .t05)
    (p13 : v.a.goal .t13)
    (p15 : v.a.goal .t15)
    (p17 : v.a.goal .t17)
    (alreadyBorn : asks v .alreadyBorn)
    (divineLife : asks v .divineLife)
    (permanent : asks v .permanent) :
    v.a.goal .t18 := by
  have human : ¬v.a.lives v.a.jesus v.a.died := p05.1.symm ▸ p15.2.2.2.2.2
  have natures := p13.1.2.2.2
  have god := divineLife _ _ ((natures _ alreadyBorn).1 _ |>.mpr (.inl rfl))
  have dt := p17.2.1.1
  refine ⟨⟨god,human⟩,?_⟩
  intro t le
  have start := Nat.le_trans alreadyBorn (Nat.le_trans (Nat.le_of_lt dt) le)
  refine ⟨((natures _ start).1 _).mpr (.inr rfl),?_⟩
  exact forever (v.a.lives v.a.jesus) p17.2.1.2.1
    (fun j ge => permanent j (Nat.lt_of_lt_of_le dt ge)) t le

/-- 升天和再来 -/
theorem p19 (v : Setting)
    (p05 : v.a.goal .t05)
    (ascentRecord : asks v .ascentRecord)
    (honor : asks v .honor)
    (installation : asks v .installation)
    (returnPledge : asks v .returnPledge) :
    v.a.goal .t19 := by
  have up : v.a.ascends v.a.jesus v.a.ascent := p05.1.symm ▸ ascentRecord
  have seat := honor _ up
  exact ⟨up,seat,installation _ seat,returnPledge _ up⟩

/-- 不更替 -/
theorem p21 (v : Setting)
    (p18 : v.a.goal .t18)
    (p19 : v.a.goal .t19)
    (afterThird : asks v .afterThird)
    (succession : asks v .succession) :
    v.a.goal .t21 := by
  exact forever (fun t => v.a.throne t = some v.a.jesus) p19.2.2.1
    (fun t le q => succession _ t q
      (p18.2 _ (Nat.le.step (Nat.le_trans afterThird le))).2)

/-- 死者复起 -/
theorem p30 (v : Setting)
    (deadWitness : asks v .deadWitness)
    (hearAll : asks v .hearAll)
    (answer : asks v .answer)
    (emergence : asks v .emergence) :
    v.a.goal .t30 := by
  obtain ⟨i,de⟩ := deadWitness
  have out (x) (d : v.a.dead x) := answer x d (hearAll x d)
  exact ⟨⟨i,de,emergence i de (out i de)⟩,
    fun x d => ⟨hearAll x d,out x d,emergence x d (out x d)⟩⟩

/-- 审判范围 -/
theorem p20 (v : Setting)
    (p21 : v.a.goal .t21)
    (p30 : v.a.goal .t30)
    (living : asks v .living)
    (exclusive : asks v .exclusive)
    (everyone : asks v .everyone)
    (arrive : asks v .arrive)
    (jurisdiction : asks v .jurisdiction) :
    v.a.goal .t20 := by
  obtain ⟨d,dead,_⟩ := p30.1
  obtain ⟨l,live⟩ := living
  have all (i) := jurisdiction _ (p21 _ arrive) i
    ((everyone i).imp id (fun h => (p30.2 i h).2.2))
  exact ⟨all,d,l,fun eq => exclusive d dead (eq.symm ▸ live),dead,live,all d,all l⟩

/-- 同住与生命 -/
theorem p31 (v : Setting)
    (afterComing : asks v .afterComing)
    (received : asks v .received)
    (entry : asks v .entry)
    (noExile : asks v .noExile)
    (inhabit : asks v .inhabit)
    (noTears : asks v .noTears)
    (noDeath : asks v .noDeath) :
    v.a.goal .t31 := by
  have home (i) (h : v.a.welcomed i) : ∀ t, v.a.beginning ≤ t → v.a.home i t :=
    forever (v.a.home i) (entry i h) (noExile i)
  obtain ⟨i,yes⟩ := received
  refine ⟨afterComing,?_,i,fun n e => inhabit i n (home i yes n e)⟩
  intro j ok t ge
  have here := home j ok t ge
  exact ⟨inhabit j t here,here,noTears j t ge here,noDeath j t ge here⟩

end Basis.Derive
