import Canon.Construct

namespace Canon.Free.Construct
open Logos
open scoped Classical
variable (p : Sheet)

theorem eleven : (sample p).goal .t11 ↔ p .t11 := by
  refine ⟨?_,fun h => ⟨⟨false,h,trivial⟩,fun _ _ => ⟨trivial,trivial,rfl,trivial⟩⟩⟩
  rintro ⟨⟨_,h,_⟩,_⟩
  exact h

theorem twelve : (sample p).goal .t12 ↔ p .t12 :=
  ⟨fun h => h.2.1,fun h => ⟨rfl,h,trivial,rfl,rfl⟩⟩

theorem thirteen : (sample p).goal .t13 ↔ p .t13 := by
  refine ⟨fun h => h.2.1.2,fun h => ?_⟩
  have same : J = nameOf p := (identity p).mpr (Or.inr h)
  have yes : role p J := (child p).mpr (Or.inl (Or.inr h))
  refine ⟨⟨same.symm,yes,(by decide : true ≠ false),fun _ _ => ⟨?_,?_⟩⟩,
    ⟨rfl,h⟩,fun g => Bool.false_ne_true g.1⟩
  · rintro (_|_) <;> exact ⟨fun _ => by first | exact Or.inl rfl | exact Or.inr rfl,fun _ => trivial⟩
  · exact ⟨_,⟨rfl,trivial,trivial⟩,fun _ s => s.1⟩

theorem fourteen : (sample p).goal .t14 ↔ p .t14 :=
  ⟨fun h => h.2.2.1,fun h => ⟨fun _ => ⟨rfl,trivial⟩,fun _ k => (k 0).1,h,trivial⟩⟩

theorem fifteen : (sample p).goal .t15 ↔ p .t15 := by
  refine ⟨fun h => h.1.1.1,fun h => ?_⟩
  have good : (sample p).Story (nameOf p) :=
    ⟨⟨h,rfl⟩,⟨trivial,rfl⟩,⟨trivial,rfl⟩,trivial,rfl⟩
  refine ⟨good,⟨_,good,fun _ t => (Option.some.inj t.1.2).symm⟩,
    (by decide : (0 : Nat) < 2),(by decide : (1 : Nat) < 3),(by decide : (0 : Nat) < 3),?_⟩
  exact fun t => (Nat.lt_irrefl 0) ((t.resolve_left Bool.false_ne_true).1)

theorem sixteen : (sample p).goal .t16 ↔ p .t16 := by
  refine ⟨?_,fun h => ⟨_,rfl,rfl,h,trivial,rfl,⟨false,trivial⟩,fun _ _ => trivial⟩⟩
  rintro ⟨_,_,_,g,_⟩
  exact g

theorem seventeen : (sample p).goal .t17 ↔ p .t17 := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    have one : (sample p).lives J 1 :=
      Or.inr ⟨Nat.zero_lt_succ _,fun _ => no,fun bad => False.elim ((by decide : ¬ (2 : Nat) < 1) bad)⟩
    exact (by decide : ¬ (2 : Nat) ≤ 1) (h.2.1.2.2 1 (Nat.zero_lt_succ _) one)
  · intro h
    have first : (sample p).Earliest 2 := by
      refine ⟨(by decide : (0 : Nat) < 2),Or.inr ⟨Nat.zero_lt_succ _,
        fun e => False.elim ((by decide : (2 : Nat) ≠ 1) e),
        fun e => False.elim (Nat.lt_irrefl _ e)⟩,?_⟩
      intro t _ y
      obtain ⟨pos,ne,_⟩ := y.resolve_left Bool.false_ne_true
      have diff : t ≠ 1 := fun e => ne e h
      change 0 < t at pos
      omega
    exact ⟨trivial,first,2,first,fun _ earliest =>
      Nat.le_antisymm (earliest.2.2 _ first.1 first.2.1)
        (first.2.2 _ earliest.1 earliest.2.1)⟩

theorem eighteen : (sample p).goal .t18 ↔ p .t18 := by
  constructor
  · intro good
    have a := (good.2 3 (by decide : (2 : Nat) ≤ 3)).2
    exact (a.resolve_left Bool.false_ne_true).2.2 (by decide : (2 : Nat) < 3)
  · intro h
    refine ⟨⟨Or.inl rfl,fun g => Nat.lt_irrefl _ (g.resolve_left Bool.false_ne_true).1⟩,?_⟩
    intro t le
    change 2 ≤ t at le
    exact ⟨trivial,Or.inr ⟨by omega,fun e => False.elim (by omega),fun _ => h⟩⟩

theorem nineteen : (sample p).goal .t19 ↔ p .t19 := by
  refine ⟨fun h => h.1,fun h => ⟨h,trivial,?_,trivial⟩⟩
  exact if_pos (e := (none : Option (Option Bool))) (show (3 : Nat) = 3 ∨ p .t21 from Or.inl rfl)

theorem twenty : (sample p).goal .t20 ↔ p .t20 :=
  ⟨fun h => h.1 false,fun h => ⟨fun _ => h,false,true,Bool.false_ne_true,rfl,rfl,h,h⟩⟩

theorem twentyOne : (sample p).goal .t21 ↔ p .t21 := by
  constructor
  · intro h
    have e : (if (4 : Nat) = 3 ∨ p .t21 then some J else none) = some J :=
      h 4 (by decide : (3 : Nat) ≤ 4)
    split at e
    · rename_i a
      exact a.resolve_left (by decide)
    · contradiction
  · intro h t _
    exact if_pos (show t = 3 ∨ p .t21 from Or.inr h)

theorem twentyTwo : (sample p).goal .t22 ↔ p .t22 := by
  refine ⟨fun h => h.1,fun h => ⟨h,h,wind_ne p,?_⟩⟩
  rintro ⟨_,_,u⟩
  exact (by decide : F ≠ J) ((u F h).trans (u J h).symm)

theorem twentyThree : (sample p).goal .t23 ↔ p .t23 :=
  ⟨fun h => h.2 false trivial,fun h => ⟨⟨false,h⟩,fun _ _ => h⟩⟩

theorem twentyFour : (sample p).goal .t24 ↔ p .t24 :=
  ⟨fun h => h.2.1.2,fun h =>
    ⟨rfl,⟨rfl,h⟩,trivial,_,⟨⟨rfl,h⟩,trivial⟩,fun _ y => y.1.1⟩⟩

theorem twentyFive : (sample p).goal .t25 ↔ p .t25 :=
  ⟨fun h => h.1.1,fun h => ⟨⟨h,trivial⟩,⟨h,trivial⟩,h,trivial⟩⟩

theorem twentySix : (sample p).goal .t26 ↔ p .t26 :=
  ⟨fun h => h.1,fun h => ⟨h,trivial,trivial,trivial⟩⟩

theorem twentySeven : (sample p).goal .t27 ↔ p .t27 := by
  constructor
  · rintro ⟨_,i,j,_,_,_,_,d⟩
    change (if p .t27 then i else false) ≠ (if p .t27 then j else false) at d
    exact Classical.byContradiction (fun no => d (by rw [if_neg no,if_neg no]))
  · intro h
    refine ⟨⟨(),fun _ _ => rfl,fun b _ => by cases b; rfl⟩,
      false,true,Bool.false_ne_true,trivial,trivial,rfl,?_⟩
    change (if p .t27 then false else false) ≠ (if p .t27 then true else false)
    rw [if_pos h,if_pos h]
    exact Bool.false_ne_true

theorem twentyEight : (sample p).goal .t28 ↔ p .t28 :=
  ⟨fun h => (h.1 false trivial).1,fun h =>
    ⟨fun i _ => ⟨h,i,trivial,.stay⟩,fun _ => ⟨false,trivial,trivial,rfl⟩⟩⟩

theorem twentyNine : (sample p).goal .t29 ↔ p .t29 :=
  ⟨fun h => h.2.1 false trivial trivial,fun h =>
    ⟨⟨(),fun _ _ => rfl,fun k _ => by cases k; rfl⟩,fun _ _ _ => h,false,trivial,trivial,h⟩⟩

theorem thirty : (sample p).goal .t30 ↔ p .t30 :=
  ⟨fun h => (h.2 false rfl).2.2,fun h => ⟨⟨false,rfl,h⟩,fun _ _ => ⟨trivial,trivial,h⟩⟩⟩

theorem thirtyOne : (sample p).goal .t31 ↔ p .t31 := by
  refine ⟨?_,fun h => ⟨(by decide : (4 : Nat) ≤ 5),
    fun _ _ _ _ => ⟨h,trivial,id,id⟩,false,fun _ _ => h⟩⟩
  rintro ⟨_,_,x,h⟩
  exact h 5 (Nat.le_refl _)

theorem right (ok : Coherent p) : (sample p).goal = p := by
  funext t
  apply propext
  cases t with
  | t01 => exact first p
  | t02 => exact second p
  | t03 => exact third p
  | t04 => exact fourth p ok
  | t05 => exact five p ok
  | t06 => exact six p
  | t07 => exact seven p
  | t08 => exact eight p
  | t09 => exact nine p
  | t10 => exact ten p
  | t11 => exact eleven p
  | t12 => exact twelve p
  | t13 => exact thirteen p
  | t14 => exact fourteen p
  | t15 => exact fifteen p
  | t16 => exact sixteen p
  | t17 => exact seventeen p
  | t18 => exact eighteen p
  | t19 => exact nineteen p
  | t20 => exact twenty p
  | t21 => exact twentyOne p
  | t22 => exact twentyTwo p
  | t23 => exact twentyThree p
  | t24 => exact twentyFour p
  | t25 => exact twentyFive p
  | t26 => exact twentySix p
  | t27 => exact twentySeven p
  | t28 => exact twentyEight p
  | t29 => exact twentyNine p
  | t30 => exact thirty p
  | t31 => exact thirtyOne p

end Canon.Free.Construct
