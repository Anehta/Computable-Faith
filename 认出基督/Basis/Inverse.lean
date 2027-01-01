import Basis.NinetyFour
import Basis.Review

namespace Basis.Inverse
open Logos Canon.Free Plain Previous
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

def back (k : Key) := ∀ v : Setting, fragment v → use v k

theorem from_meet : back .meet :=
  fun v h => Source.restrict v (Common.back (h .t01 (by decide)) (h .t03 (by decide)))

theorem from_supply : back .supply :=
  fun _ h _ => ⟨_,fun _ _ => (h .t14 (by decide)).1 _⟩

theorem from_finiteAgent : back .finiteAgent := by
  intro v h
  apply Classical.byContradiction
  intro no
  have universal : v.a.Universal none :=
    fun n => Classical.byContradiction (fun miss => no ⟨n,miss⟩)
  have eq := (h .t14 (by decide)).2.1 _ universal
  cases eq

theorem from_keepBody : back .keepBody := by
  intro v h i j _ a b
  obtain ⟨_,g,_⟩ := (h .t27 (by decide)).1
  exact (g _ a).trans (g _ b).symm

theorem from_inhabitedWorld : back .inhabitedWorld := by
  intro v h
  obtain ⟨u,g,_⟩ := h .t01 (by decide)
  exact fun w => ⟨u,g.2.1 w⟩

theorem from_goodExample : back .goodExample := by
  intro v h
  obtain ⟨u,g,_⟩ := h .t01 (by decide)
  exact fun p a => ⟨u,g.2.2.1 p a⟩

theorem from_ourFather : back .ourFather := by
  intro v h
  exact (h .t02 (by decide)).1 _

theorem from_sameAddress : back .sameAddress := by
  intro v h
  exact fun x y _ => ((h .t02 (by decide)).1 x).trans ((h .t02 (by decide)).1 y).symm

theorem from_separate : back .separate := by
  intro v h
  intro x y ne
  refine ⟨v.a.root,fun e => ne ?_⟩
  exact Eq.mp (Information.constant_on_fibers ((h .t03 (by decide)).1 (x = ·)) e) rfl

theorem from_onlySon : back .onlySon := by
  intro v h
  have f := (fifth h)
  exact fun _ _ a b => (f.2.2 _ a).trans (f.2.2 _ b).symm

theorem from_formerGlory : back .formerGlory := by
  intro v h
  have f := (fifth h)
  obtain ⟨w,g,_,_,q⟩ := (h .t06 (by decide)).2.1
  exact ⟨w,g,f.1 ▸ q⟩

theorem from_icon : back .icon := by
  intro v h
  have f := (fifth h)
  intro p b x y e
  have a := f.2.2 _ b
  subst p
  have eq : x = y :=
    Eq.mp (Information.constant_on_fibers (h .t07 (by decide) (x = ·)) e) rfl
  exact congrArg (v.a.see _) eq

theorem from_lifeGoal : back .lifeGoal := by
  intro v h
  have f := (fifth h)
  exact fun i g => f.1 ▸ ((h .t11 (by decide)).2 i g).2.1

theorem from_childWord : back .childWord := by
  intro v h
  exact (h .t12 (by decide)).2.2.2.2

theorem from_ever : back .ever := by
  intro v h
  exact (h .t13 (by decide)).2.1

theorem from_begins : back .begins := by
  intro v h
  exact (h .t13 (by decide)).2.2

theorem from_assumes : back .assumes := by
  intro v h
  have f := (fifth h)
  intro t q
  exact f.1 ▸ (((h .t13 (by decide)).1.2.2.2 t q).1 v.a.humanity).mpr (.inr rfl)

theorem from_governor : back .governor := by
  intro v h
  exact (h .t15 (by decide)).1.1.1

theorem from_crucifixion : back .crucifixion := by
  intro v h
  exact (h .t15 (by decide)).1.2.1.1

theorem from_death : back .death := by
  intro v h
  exact (h .t15 (by decide)).1.2.2.1.1

theorem from_grave : back .grave := by
  intro v h
  exact (h .t15 (by decide)).1.2.2.2.1

theorem from_prisoner : back .prisoner := by
  intro v h
  have f := (fifth h)
  exact ((h .t15 (by decide)).1.1.2).trans (congrArg some f.1.symm)

theorem from_atoning : back .atoning := by
  intro v h
  obtain ⟨_,_,_,forAll,_⟩ := h .t16 (by decide)
  exact forAll

theorem from_benefit : back .benefit := by
  intro v h
  intro p i who _ inc _
  obtain ⟨q,_,named,_,_,_,_,heals⟩ := h .t16 (by decide)
  have e := Option.some.inj (named.symm.trans who)
  exact e ▸ heals i inc

theorem from_ascentRecord : back .ascentRecord := by
  intro v h
  have f := (fifth h)
  change v.a.ascends v.a.word v.a.ascent
  exact f.1 ▸ (h .t19 (by decide)).1

theorem from_living : back .living := by
  intro v h
  obtain ⟨_,x,_,_,a,_⟩ := (h .t20 (by decide)).2
  exact ⟨x,a⟩

theorem from_sourceHelp : back .sourceHelp := by
  intro v h
  change v.a.origin v.a.father v.a.helper
  exact (h .t24 (by decide)).1.symm ▸ (h .t24 (by decide)).2.1

theorem from_sourceSpirit : back .sourceSpirit := by
  intro v h
  exact (h .t24 (by decide)).2.1

theorem from_sendHelp : back .sendHelp := by
  intro v h
  change v.a.mission v.a.jesus v.a.helper
  exact (h .t24 (by decide)).1.symm ▸ (h .t24 (by decide)).2.2.1

theorem from_utter : back .utter := by
  intro v h
  exact (h .t26 (by decide)).1

theorem from_inspire : back .inspire := by
  intro v h
  change v.a.moved v.a.helper v.a.prophet
  exact (h .t24 (by decide)).1.symm ▸ (h .t26 (by decide)).2.1

theorem from_different : back .different := by
  intro v h
  obtain ⟨i,j,_,a,b,_,g⟩ := (h .t27 (by decide)).2
  by_cases k : v.a.gift i = v.a.gift v.a.first
  · exact ⟨j,b,fun l => g (k.trans l.symm)⟩
  · exact ⟨i,a,k⟩

theorem from_carry : back .carry := by
  intro v h
  exact fun _ _ _ m _ => ((h .t28 (by decide)).1 _ m).1

theorem from_oneRite : back .oneRite := by
  intro v h
  obtain ⟨_,same,_⟩ := (h .t29 (by decide)).1
  exact fun i j a b _ => (same i a).trans (same j b).symm

theorem from_penitent : back .penitent := by
  intro v h
  obtain ⟨i,m,t,_⟩ := (h .t29 (by decide)).2.2
  exact ⟨i,m,t⟩

theorem from_forgive : back .forgive := by
  intro v h
  exact (h .t29 (by decide)).2.1

theorem from_deadWitness : back .deadWitness := by
  intro v h
  obtain ⟨i,m,_⟩ := (h .t30 (by decide)).1
  exact ⟨i,m⟩

theorem from_hearAll : back .hearAll := by
  intro v h
  exact fun i d => ((h .t30 (by decide)).2 i d).1

theorem from_answer : back .answer := by
  intro v h
  exact fun i d _ => ((h .t30 (by decide)).2 i d).2.1

theorem from_emergence : back .emergence := by
  intro v h
  exact fun i d _ => ((h .t30 (by decide)).2 i d).2.2

theorem from_afterComing : back .afterComing := by
  intro v h
  exact (h .t31 (by decide)).1

theorem from_entry : back .entry := by
  intro v h
  exact fun i m => ((h .t31 (by decide)).2.1 i m _ (Nat.le_refl _)).2.1

end Basis.Inverse
