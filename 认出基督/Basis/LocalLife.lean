import Basis.LocalMenu
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


theorem treatment (v) (s : accept v medical) : v.a.Universal (some v.a.jesus) ∧
    (∀ x, v.a.Universal x → x = some v.a.jesus) := by
  have son := fifth v (smaller s (by decide))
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
  exact ⟨able,fun x t => identify x (t 0) (t m)⟩

theorem eleventh : tests .t11 := by
  intro v s
  have son := fifth v (smaller s (by decide))
  obtain ⟨i,g⟩ := (show ∃ i, v.a.people i from (s .given (by decide)))
  have a (j) (m : v.a.people j) : v.a.goalLife v.a.jesus j := son.1.symm ▸ (s .lifeGoal (by decide)) _ m
  exact ⟨⟨i,g,a i g⟩,fun j m => ⟨(s .raiseGoal (by decide)) _ _ son.2.1 m (a _ m),a j m,(treatment v (smaller s (by decide))).1 _⟩⟩

theorem source : tests .t24 := by
  intro v s
  have p : v.a.origin v.a.father v.a.helper := (s .sourceHelp (by decide))
  have m : v.a.mission v.a.jesus v.a.helper := (s .sendHelp (by decide))
  have i : v.a.helper = v.a.spirit := (s .sourceSpirit (by decide)) _ p m
  exact ⟨i,i ▸ p,i ▸ m,_,⟨i ▸ p,i ▸ m⟩,fun _ g => (s .sourceSpirit (by decide)) _ g.1 g.2⟩

theorem twelfth : tests .t12 := by
  intro v s
  have origin : v.a.source v.a.delivered = v.a.helper := (s .agency (by decide))
  exact ⟨(s .mother (by decide)),(s .virgin (by decide)),(s .early (by decide)),origin.trans (source v (smaller s (by decide))).1,(s .childWord (by decide))⟩

theorem thirteenth : tests .t13 := by
  intro v s
  obtain ⟨eq,born⟩ := knows v (smaller s (by decide))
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

theorem fourteenth : tests .t14 := by
  intro v s
  obtain ⟨e,b⟩ := knows v (smaller s (by decide))
  obtain ⟨u,t⟩ := treatment v (smaller s (by decide))
  have a : v.a.bears v.a.jesus v.a.humanity v.a.start :=
    e.symm ▸ (s .assumes (by decide)) _ (Nat.le_refl _)
  have g : v.a.bears v.a.jesus v.a.deity v.a.start :=
    (s .divineBearer (by decide)) _ b _ (Nat.le_refl _)
  exact ⟨u,t,(s .license (by decide)) _ a,(s .divinity (by decide)) _ _ b g⟩

theorem fifteenth : tests .t15 := by
  intro v s
  have eq := names v (smaller s (by decide))
  have prisoner : v.a.who v.a.order = some v.a.jesus := (s .prisoner (by decide))
  have victim : v.a.who v.a.order = some v.a.word := prisoner.trans (congrArg some eq)
  obtain ⟨f1,f2,f3⟩ := (DirectText.atomize v (R := fun x y => v.a.who x = v.a.who y)).mp (s .sameVictim (by decide))
  obtain ⟨t1,t2,t3⟩ := (DirectText.atomize v (R := fun x y => v.a.tick x < v.a.tick y)).mp (s .later (by decide))
  have x := f1.symm.trans victim
  have y := f2.symm.trans x
  have z := f3.symm.trans y
  have story : v.a.Story v.a.word :=
    ⟨⟨(s .governor (by decide)),victim⟩,⟨(s .crucifixion (by decide)),x⟩,⟨(s .death (by decide)),y⟩,⟨(s .grave (by decide)),z⟩⟩
  have first := Nat.lt_trans t1 t2
  exact ⟨story,⟨_,story,fun _ h => Option.some.inj (h.1.2.symm.trans victim)⟩,
    first,Nat.lt_trans t2 t3,Nat.lt_trans first t3,(s .trulyDead (by decide)) _ (s .death (by decide)) y⟩

theorem sixteenth : tests .t16 := by
  intro v s
  have e := names v (smaller s (by decide))
  have a : v.a.who v.a.order = some v.a.jesus := s .prisoner (by decide)
  obtain ⟨f,g,h⟩ := (DirectText.atomize v (R := fun x y => v.a.who x = v.a.who y)).mp
    (s .sameVictim (by decide))
  have z : v.a.who v.a.expiry = some v.a.word :=
    g.symm.trans (f.symm.trans (a.trans (congrArg some e)))
  have u := (treatment v (smaller s (by decide))).1
  obtain ⟨i,q⟩ := (show somePatient v from s .covered (by decide))
  have k (j) (m : v.a.included j) : v.a.heals v.a.word j :=
    (s .benefit (by decide)) _ j z (s .atoning (by decide)) m (e ▸ u (v.a.need j))
  exact ⟨_,rfl,z,(s .atoning (by decide)),s .grave (by decide),h.symm.trans z,⟨i,k i q⟩,k⟩

end Basis.Rooted.Local
