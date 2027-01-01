import Basis.Reduce

/-!
Read the implication in reverse. These conditions are already entailed
by the target statements, even with all the other inputs withheld.
-/
namespace Basis.Audit
open Logos Canon.Free
set_option maxHeartbeats 1200000
set_option maxRecDepth 4096

def Direct (k : Key) := ∀ v : Setting, v.a.Full → asks v k

theorem from_via : Direct .via := by
  intro v h
  have f := h .t05
  intro x m
  exact f.1 ▸ h .t10 x m

theorem from_selfBan : Direct .selfBan := by
  intro v h
  intro p m
  obtain ⟨u,g,_⟩ := h .t01
  have e := (g.2.2.2 p).trans (g.2.2.2 v.a.jesus).symm
  exact ((h .t09).2 (e ▸ m)).elim

theorem from_meet : Direct .meet := by
  intro v h
  obtain ⟨u,g,_⟩ := h .t01
  exact fun x y => ⟨u,g.1 x,g.1 y⟩

theorem from_inhabitedWorld : Direct .inhabitedWorld := by
  intro v h
  obtain ⟨u,g,_⟩ := h .t01
  exact fun w => ⟨u,g.2.1 w⟩

theorem from_goodExample : Direct .goodExample := by
  intro v h
  obtain ⟨u,g,_⟩ := h .t01
  exact fun p a => ⟨u,g.2.2.1 p a⟩

theorem from_ourFather : Direct .ourFather := by
  intro v h
  exact (h .t02).1 _

theorem from_sameAddress : Direct .sameAddress := by
  intro v h
  exact fun x y _ => ((h .t02).1 x).trans ((h .t02).1 y).symm

theorem from_separate : Direct .separate := by
  intro v h
  intro x y ne
  refine ⟨v.a.root,fun e => ne ?_⟩
  exact Eq.mp (Information.constant_on_fibers ((h .t03).1 (x = ·)) e) rfl

theorem from_seen : Direct .seen := by
  intro v h
  obtain ⟨u,g,m,_⟩ := (h .t04).2.1
  exact ⟨u,g,m⟩

theorem from_unseen : Direct .unseen := by
  intro v h
  obtain ⟨u,g,m,_⟩ := (h .t04).2.2
  exact ⟨u,g,m⟩

theorem from_son : Direct .son := by
  intro v h
  have f := h .t05
  change v.a.begotten v.a.word
  exact f.1 ▸ f.2.1

theorem from_onlySon : Direct .onlySon := by
  intro v h
  have f := h .t05
  exact fun _ _ a b => (f.2.2 _ a).trans (f.2.2 _ b).symm

theorem from_formerGlory : Direct .formerGlory := by
  intro v h
  have f := h .t05
  obtain ⟨w,g,_,_,q⟩ := (h .t06).2.1
  exact ⟨w,g,f.1 ▸ q⟩

theorem from_icon : Direct .icon := by
  intro v h
  have f := h .t05
  intro p b x y e
  have a := f.2.2 _ b
  subst p
  have eq : x = y :=
    Eq.mp (Information.constant_on_fibers (h .t07 (x = ·)) e) rfl
  exact congrArg (v.a.see _) eq

theorem from_notBorn : Direct .notBorn := by
  intro v h
  have f := h .t05
  exact fun g => (h .t08).1.1 (f.2.2 _ g)

theorem from_relations : Direct .relations := by
  intro v h
  have f := h .t05
  intro p ne n
  rcases (h .t08).2.1 p with a|a|a
  · exact (ne a).elim
  · exact (n (a.symm ▸ f.2.1)).elim
  · exact a.symm ▸ (h .t24).2.1

theorem from_lifeGoal : Direct .lifeGoal := by
  intro v h
  have f := h .t05
  exact fun i g => f.1 ▸ ((h .t11).2 i g).2.1

theorem from_childWord : Direct .childWord := by
  intro v h
  exact (h .t12).2.2.2.2

theorem from_ever : Direct .ever := by
  intro v h
  exact (h .t13).2.1

theorem from_begins : Direct .begins := by
  intro v h
  exact (h .t13).2.2

theorem from_assumes : Direct .assumes := by
  intro v h
  have f := h .t05
  intro t q
  exact f.1 ▸ (((h .t13).1.2.2.2 t q).1 v.a.humanity).mpr (.inr rfl)

theorem from_supply : Direct .supply := by
  intro v h
  exact fun n => ⟨_,(h .t14).1 n⟩

theorem from_governor : Direct .governor := by
  intro v h
  exact (h .t15).1.1.1

theorem from_crucifixion : Direct .crucifixion := by
  intro v h
  exact (h .t15).1.2.1.1

theorem from_death : Direct .death := by
  intro v h
  exact (h .t15).1.2.2.1.1

theorem from_grave : Direct .grave := by
  intro v h
  exact (h .t15).1.2.2.2.1

theorem from_prisoner : Direct .prisoner := by
  intro v h
  have f := h .t05
  exact ((h .t15).1.1.2).trans (congrArg some f.1.symm)

theorem from_atoning : Direct .atoning := by
  intro v h
  obtain ⟨_,_,_,forAll,_⟩ := h .t16
  exact forAll

theorem from_benefit : Direct .benefit := by
  intro v h
  intro p i who _ inc _
  obtain ⟨q,_,named,_,_,_,_,heals⟩ := h .t16
  have e := Option.some.inj (named.symm.trans who)
  exact e ▸ heals i inc

theorem from_restDay : Direct .restDay := by
  intro v h
  intro alive
  have le := (h .t17).2.1.2.2 _ (Nat.lt_succ_self _) alive
  unfold Data.third at le
  omega

theorem from_resurrection : Direct .resurrection := by
  intro v h
  exact fun _ _ _ => (h .t17).1

theorem from_permanent : Direct .permanent := by
  intro v h
  intro t after live
  have later := (h .t17).2.1.2.2 _ after live
  exact ((h .t18).2 _ (Nat.le.step later)).2

theorem from_ascentRecord : Direct .ascentRecord := by
  intro v h
  have f := h .t05
  change v.a.ascends v.a.word v.a.ascent
  exact f.1 ▸ (h .t19).1

theorem from_living : Direct .living := by
  intro v h
  obtain ⟨_,x,_,_,a,_⟩ := (h .t20).2
  exact ⟨x,a⟩

theorem from_renew : Direct .renew := by
  intro v h
  exact fun _ => (h .t23).2

theorem from_sourceHelp : Direct .sourceHelp := by
  intro v h
  change v.a.origin v.a.father v.a.helper
  exact (h .t24).1.symm ▸ (h .t24).2.1

theorem from_sourceSpirit : Direct .sourceSpirit := by
  intro v h
  exact (h .t24).2.1

theorem from_sendHelp : Direct .sendHelp := by
  intro v h
  change v.a.mission v.a.jesus v.a.helper
  exact (h .t24).1.symm ▸ (h .t24).2.2.1

theorem from_revere : Direct .revere := by
  intro v h
  intro p _ _
  rcases (h .t08).2.1 p with e|e|e <;> subst p
  · exact (h .t25).1.1
  · exact (h .t25).2.1.1
  · exact (h .t25).2.2.1

theorem from_praise : Direct .praise := by
  intro v h
  intro p _
  rcases (h .t08).2.1 p with e|e|e <;> subst p
  · exact (h .t25).1.2
  · exact (h .t25).2.1.2
  · exact (h .t25).2.2.2

theorem from_utter : Direct .utter := by
  intro v h
  exact (h .t26).1

theorem from_inspire : Direct .inspire := by
  intro v h
  change v.a.moved v.a.helper v.a.prophet
  exact (h .t24).1.symm ▸ (h .t26).2.1

theorem from_different : Direct .different := by
  intro v h
  obtain ⟨i,j,_,a,b,_,g⟩ := (h .t27).2
  by_cases k : v.a.gift i = v.a.gift v.a.first
  · exact ⟨j,b,fun l => g (k.trans l.symm)⟩
  · exact ⟨i,a,k⟩

theorem from_carry : Direct .carry := by
  intro v h
  exact fun _ _ _ m _ => ((h .t28).1 _ m).1

theorem from_continueMission : Direct .continueMission := by
  intro v h
  intro _ _ y _ _ _
  obtain ⟨i,m,k,_⟩ := (h .t28).2 y
  exact ⟨i,m,k⟩

theorem from_oneRite : Direct .oneRite := by
  intro v h
  obtain ⟨_,same,_⟩ := (h .t29).1
  exact fun i j a b _ => (same i a).trans (same j b).symm

theorem from_penitent : Direct .penitent := by
  intro v h
  obtain ⟨i,m,t,_⟩ := (h .t29).2.2
  exact ⟨i,m,t⟩

theorem from_forgive : Direct .forgive := by
  intro v h
  exact (h .t29).2.1

theorem from_deadWitness : Direct .deadWitness := by
  intro v h
  obtain ⟨i,m,_⟩ := (h .t30).1
  exact ⟨i,m⟩

theorem from_hearAll : Direct .hearAll := by
  intro v h
  exact fun i d => ((h .t30).2 i d).1

theorem from_answer : Direct .answer := by
  intro v h
  exact fun i d _ => ((h .t30).2 i d).2.1

theorem from_emergence : Direct .emergence := by
  intro v h
  exact fun i d _ => ((h .t30).2 i d).2.2

theorem from_afterComing : Direct .afterComing := by
  intro v h
  exact (h .t31).1

theorem from_entry : Direct .entry := by
  intro v h
  exact fun i m => ((h .t31).2.1 i m _ (Nat.le_refl _)).2.1

end Basis.Audit
