import Basis.Spectrum

namespace Basis.Spectrum
open Variant Canon.Free Logos
variable (b : Bits)
set_option maxHeartbeats 1300000

theorem bit12 : (showRow b).goal .t12 ↔ yes b .t12 :=
  ⟨fun h => h.2.2.1.2,fun t => ⟨rfl,⟨rfl,rfl⟩,⟨rfl,t⟩,rfl,rfl⟩⟩

theorem bit13 : (showRow b).goal .t13 ↔ yes b .t13 := by
  constructor
  · exact fun h => h.2.1.2
  · intro t
    have a : bound b := .inr t
    have e : word b = J := if_pos a
    refine ⟨⟨e,.inl ⟨rfl,.inl a⟩,(by decide : true ≠ false),?_⟩,
      ⟨rfl,t⟩,fun z => Bool.false_ne_true z.1⟩
    intro n le
    refine ⟨?_,J,⟨e.symm,.inl rfl,.inr ⟨rfl,le⟩⟩,fun _ y => y.1.trans e⟩
    intro q
    change Bool at q
    cases q
    · exact ⟨fun _ => .inr rfl,fun _ => .inr ⟨rfl,le⟩⟩
    · exact ⟨fun _ => .inl rfl,fun _ => .inl rfl⟩

theorem bit15 : (showRow b).goal .t15 ↔ yes b .t15 := by
  constructor
  · exact fun h => h.1.1.1.2
  · intro t
    have j : (showRow b).Story (word b) :=
      ⟨⟨⟨rfl,t⟩,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩
    exact ⟨j,⟨_,j,fun _ h => (Option.some.inj h.1.2).symm⟩,
      (by decide : 1 < 3),(by decide : 2 < 4),(by decide : 1 < 4),
      (by decide : ¬ 5 ≤ (3:Nat))⟩

theorem bit16 : (showRow b).goal .t16 ↔ yes b .t16 := by
  constructor
  · rintro ⟨_,_,_,h,_⟩
    exact h.2
  · exact fun t => ⟨_,rfl,rfl,⟨rfl,t⟩,rfl,rfl,⟨i0,trivial⟩,fun _ _ => trivial⟩

theorem bit17 : (showRow b).goal .t17 ↔ yes b .t17 := by
  have first : (showRow b).Earliest 5 := ⟨(by decide : 3 < (5:Nat)),Nat.le_refl 5,fun _ _ h => h⟩
  exact ⟨And.left,fun h => ⟨h,first,5,first,fun _ a =>
    Nat.le_antisymm (a.2.2 _ first.1 first.2.1) (first.2.2 _ a.1 a.2.1)⟩⟩

theorem bit18 : (showRow b).goal .t18 ↔ yes b .t18 := by
  constructor
  · exact fun h => h.1.1
  · intro t
    refine ⟨⟨t,(by decide : ¬ 5 ≤ (3:Nat))⟩,?_⟩
    intro j le
    exact ⟨.inr ⟨rfl,Nat.le_trans (by decide : 1 ≤ (5:Nat)) le⟩,le⟩

theorem bit22 : (showRow b).goal .t22 ↔ yes b .t22 := by
  have ne : third b ≠ J := by
    unfold third
    split
    · exact (by decide : S ≠ J)
    · exact (by decide : F ≠ J)
  refine ⟨And.left,fun t => ⟨t,t,ne,?_⟩⟩
  rintro ⟨_,_,u⟩
  exact (by decide : F ≠ J) ((u F t).trans (u J t).symm)

theorem bit23 : (showRow b).goal .t23 ↔ yes b .t23 :=
  ⟨fun h => h.1.elim (fun _ t => t),fun t => ⟨⟨i0,t⟩,fun _ _ => t⟩⟩

theorem bit24 : (showRow b).goal .t24 ↔ yes b .t24 :=
  ⟨fun h => h.2.1.2,fun t => ⟨rfl,⟨rfl,t⟩,rfl,_,⟨⟨rfl,t⟩,rfl⟩,fun _ h => h.2⟩⟩

theorem bit25 : (showRow b).goal .t25 ↔ yes b .t25 :=
  ⟨fun h => h.1.2,fun t => ⟨⟨trivial,t⟩,⟨trivial,t⟩,trivial,t⟩⟩

theorem bit26 : (showRow b).goal .t26 ↔ yes b .t26 :=
  ⟨fun h => h.2.1,fun t => ⟨⟨rfl,rfl⟩,t,trivial,trivial⟩⟩

theorem realize (ok : law b) (t) : (showRow b).goal t ↔ yes b t := by
  cases t with
  | t01 => exact bit01 b
  | t02 => exact s02 b False
  | t03 => exact s03 b False
  | t04 => exact bit04 b ok
  | t05 => exact bit05 b
  | t06 => exact bit06 b ok
  | t07 => exact s07 b False
  | t08 => exact bit08 b
  | t09 => exact bit09 b
  | t10 => exact bit10 b
  | t11 => exact s11 b False
  | t12 => exact bit12 b
  | t13 => exact bit13 b
  | t14 => exact s14 b False
  | t15 => exact bit15 b
  | t16 => exact bit16 b
  | t17 => exact bit17 b
  | t18 => exact bit18 b
  | t19 => exact s19 b False
  | t20 => exact s20 b False
  | t21 => exact s21 b False
  | t22 => exact bit22 b
  | t23 => exact bit23 b
  | t24 => exact bit24 b
  | t25 => exact bit25 b
  | t26 => exact bit26 b
  | t27 => exact s27 b False
  | t28 => exact s28 b False
  | t29 => exact s29 b False
  | t30 => exact s30 b False
  | t31 => exact s31 b False

/-- Complete representation, also for predicates of rows expressed
using arbitrary logic, not only for a list of positive requirements. -/
theorem image (p : Item → Prop) : (∃ a : Data, a.goal = p) ↔ compatible p := by
  classical
  constructor
  · rintro ⟨a,rfl⟩
    exact necessary a
  · intro g
    let code : Bits := fun i => decide (p i)
    have l : yes code = p := by
      funext i
      simp [code,yes]
    have paid : law code := Eq.mpr (congrArg compatible l) g
    exact ⟨showRow code,(funext (fun i => propext (realize _ paid i))).trans l⟩

theorem criterion (property : (Item → Prop) → Prop) :
    (∀ a : Data, property a.goal) ↔ (∀ p, compatible p → property p) := by
  constructor
  · intro h p ok
    obtain ⟨a,rfl⟩ := (image _).mpr ok
    exact h a
  · exact fun u a => u _ (necessary a)

end Basis.Spectrum
