import Basis.Switches

namespace Basis.Variant
open Logos Canon.Free
set_option maxHeartbeats 700000
variable (b : Bits) (k : Prop)

theorem s27 : (scene b k).goal .t27 ↔ b .t27 = true := by
  constructor
  · rintro ⟨_,i,j,_,_,_,_,diff⟩
    cases t : b .t27 with
    | true => rfl
    | false => simp [scene,t] at diff
  · intro t
    have m : (scene b k).CommonBody false := by
      intro i h
      change i ≠ i2 at h
      exact decide_eq_false h
    refine ⟨⟨_,m,fun _ h => (h i0 (by decide : i0 ≠ i2)).symm.trans
      (m i0 (by decide : i0 ≠ i2))⟩,i0,i1,(by decide : i0 ≠ i1),
      (by decide : i0 ≠ i2),(by decide : i1 ≠ i2),rfl,?_⟩
    simp [scene,i0,i1,t]

theorem s28 : (scene b k).goal .t28 ↔ b .t28 = true := by
  constructor
  · intro h
    obtain ⟨_,⟨_,s⟩,_⟩ := (h.1 i0 (by decide : i0 ≠ i2)).2
    exact s
  · intro t
    constructor
    · intro i member
      refine ⟨member,i0,⟨rfl,t⟩,?_⟩
      by_cases f : i = i0
      · subst i
        exact .stay
      exact .step .stay ⟨rfl,f⟩
    · intro x
      change Bool at x
      cases x
      · exact ⟨i0,(by decide : i0 ≠ i2),.inl ⟨rfl,rfl⟩,rfl⟩
      · exact ⟨i1,(by decide : i1 ≠ i2),.inr ⟨rfl,rfl⟩,rfl⟩

theorem s29 : (scene b k).goal .t29 ↔ b .t29 = true := by
  constructor
  · rintro ⟨_,_,_,_,_,_,y⟩
    exact y
  · intro t
    refine ⟨⟨false,fun i m => decide_eq_false m,fun _ h =>
      (h i0 (by decide : i0 ≠ i2)).symm⟩,fun _ _ a => ⟨a,t⟩,i0,(by decide : i0 ≠ i2),rfl,rfl,t⟩

theorem s30 : (scene b k).goal .t30 ↔ b .t30 = true := by
  constructor
  · exact fun h => (h.2 i1 rfl).2.2.2
  · exact fun t => ⟨⟨i1,rfl,rfl,t⟩,fun _ h => ⟨h,h,h,t⟩⟩

theorem s31 : (scene b k).goal .t31 ↔ b .t31 = true := by
  constructor
  · intro h
    have no := (h.2.1 i0 rfl 10 (by decide : 10 ≤ 10)).2.2.1
    exact Classical.byContradiction (fun n => no ⟨rfl,Or.inr n⟩)
  · intro t
    refine ⟨(by decide : 9 ≤ 10),?_,i0,fun _ _ => .inl rfl⟩
    intro i eq n ge
    exact ⟨.inl eq,⟨eq,ge⟩,fun tears => Nat.not_lt_of_le ge (tears.2.resolve_right (fun nt => nt t)),fun m => Nat.not_lt_of_le ge m.2⟩

theorem independent (i : Item) (m : i ∈ old) :
    (scene b k).goal i ↔ b i = true := by
  cases i with
  | t01 => exact s01 _ _
  | t02 => exact s02 _ _
  | t03 => exact s03 _ _
  | t06 => exact s06 _ _
  | t07 => exact s07 _ _
  | t11 => exact s11 _ _
  | t12 => exact s12 _ _
  | t13 => exact s13 _ _
  | t14 => exact s14 _ _
  | t15 => exact s15 _ _
  | t16 => exact s16 _ _
  | t19 => exact s19 _ _
  | t20 => exact s20 _ _
  | t21 => exact s21 _ _
  | t24 => exact s24 _ _
  | t25 => exact s25 _ _
  | t26 => exact s26 _ _
  | t27 => exact s27 _ _
  | t28 => exact s28 _ _
  | t29 => exact s29 _ _
  | t30 => exact s30 _ _
  | t31 => exact s31 _ _
  | _ => contradiction

theorem stationary (i : Item) (m : i ∈ rest) : (scene b k).goal i := by
  cases i with
  | t04 =>
    exact ⟨fun _ z => ⟨⟨rfl,.inl z⟩,Ne.symm z⟩,
    ⟨1,rfl,(by decide : (1 : Nat) ≠ 0),(by decide : (1 : Nat) ≠ 0)⟩,
    ⟨2,(by decide : (2 : Nat) ≠ 1),(by decide : (2 : Nat) ≠ 0),(by decide : (2 : Nat) ≠ 0)⟩⟩
  | t05 => exact ⟨rfl,rfl,fun _ => id⟩
  | t08 =>
    refine ⟨⟨(by decide : F ≠ J),(by decide : F ≠ S),(by decide : J ≠ S)⟩,?_,
      fun _ => rfl,fun _ => trivial,fun _ => id⟩
    rintro (_|(_|_))
    · exact Or.inl rfl
    · exact Or.inr (.inl rfl)
    · exact Or.inr (.inr rfl)
  | t09 => exact ⟨rfl,fun n => n rfl⟩
  | t10 => exact fun _ => id
  | t17 =>
    have first : (scene b k).Earliest 5 := by
      refine ⟨(by decide : 3 < 5),.inr ⟨rfl,(by decide : 1 ≤ 5),
        (by decide : 5 ≠ 3),(by decide : 5 ≠ 4)⟩,?_⟩
      intro j gt lived
      have w : j ≠ 4 := (lived.resolve_left Bool.false_ne_true).2.2.2
      change 3 < j at gt
      omega
    exact ⟨trivial,first,5,first,fun _ h => Nat.le_antisymm (h.2.2 _ first.1 first.2.1)
      (first.2.2 _ h.1 h.2.1)⟩
  | t18 =>
    refine ⟨⟨.inl rfl,fun h => (h.resolve_left Bool.false_ne_true).2.2.1 rfl⟩,?_⟩
    intro j ge
    change 5 ≤ j at ge
    exact ⟨.inr ⟨rfl,by omega⟩,.inr ⟨rfl,by omega,by omega,by omega⟩⟩
  | t22 =>
    refine ⟨trivial,trivial,(by decide : S ≠ J),?_⟩
    rintro ⟨_,_,u⟩
    exact (by decide : F ≠ J) ((u F trivial).trans (u J trivial).symm)
  | t23 => exact ⟨⟨i0,rfl,rfl,rfl⟩,fun _ h => ⟨rfl,rfl,h.2⟩⟩
  | _ => contradiction

theorem cube (i : Item) : (scene b k).goal i ↔ i ∉ old ∨ b i = true := by
  by_cases m : i ∈ old
  · rw [independent _ _ _ m]
    exact ⟨.inr,fun h => h.resolve_left (fun n => n m)⟩
  have r : i ∈ rest := Classical.byContradiction (fun h => m ((split_list.2.2.2.2 _).mpr h))
  exact ⟨fun _ => .inl m,fun _ => stationary b k i r⟩

theorem cut (i : Item) (m : i ∈ old) (j : Item) :
    (scene (darken i) k).goal j ↔ j ≠ i := by
  rw [cube]
  simp only [darken,decide_eq_true_eq]
  exact ⟨fun h e => by subst j; exact (h.resolve_left (fun n => n m)) rfl,.inr⟩

theorem all_lit : (scene bright k).Full :=
  fun i => (cube _ _ i).mpr (.inr rfl)

theorem combinations : 2 ^ old.length = (4194304 : Nat) := by decide

end Basis.Variant
