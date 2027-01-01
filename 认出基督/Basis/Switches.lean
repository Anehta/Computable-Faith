import Basis.Variant

namespace Basis.Variant
open Logos Canon.Free
set_option maxHeartbeats 600000
variable (b : Bits) (k : Prop)

theorem s01 : (scene b k).goal .t01 ↔ b .t01 = true := by
  constructor
  · rintro ⟨x,h,_⟩
    have l : x = 0 ∧ ((0 : Nat) ≠ 0 ∨ b .t01 = true) := h.1 0
    exact l.2.resolve_left (fun g => g rfl)
  · intro t
    exact ⟨0,⟨fun _ => ⟨rfl,.inr t⟩,fun _ => trivial,fun _ => id,fun _ => rfl⟩,
      fun _ h => (h.1 0).1⟩

theorem s02 : (scene b k).goal .t02 ↔ b .t02 = true := by
  constructor
  · intro h
    have m := h.1 i1
    simpa [scene,i0,i1,F,J] using m
  · intro t
    have eq : ∀ i, (scene b k).address i = F := fun _ => by simp [scene,t]
    exact ⟨eq,_,eq,fun _ h => (h i0).symm.trans (eq i0)⟩

theorem s03 : (scene b k).goal .t03 ↔ b .t03 = true := by
  constructor
  · exact fun h => (signal _).mp h.1
  · intro t
    refine ⟨(signal _).mpr t,?_⟩
    rintro e i g ⟨x,_,ok⟩
    exact ⟨x,.inl rfl,ok⟩

theorem s06 : (scene b k).goal .t06 ↔ b .t06 = true := by
  constructor
  · rintro ⟨_,⟨_,h,_⟩,_⟩
    exact h.2
  · intro t
    exact ⟨fun _ => trivial,⟨false,⟨rfl,t⟩,trivial,trivial,rfl,rfl,rfl⟩,J,rfl,fun _ => id⟩

theorem s07 : (scene b k).goal .t07 ↔ b .t07 = true := signal _

theorem s11 : (scene b k).goal .t11 ↔ b .t11 = true := by
  constructor
  · exact fun h => (h.2 i0 rfl).1.2.2
  · intro t
    exact ⟨⟨i0,rfl,rfl,rfl⟩,fun _ hi =>
      ⟨⟨rfl,hi,t⟩,⟨rfl,hi⟩,.inl rfl,.inl (by decide : some J ≠ none)⟩⟩

theorem s12 : (scene b k).goal .t12 ↔ b .t12 = true :=
  ⟨fun h => h.2.2.1.2,fun t => ⟨rfl,⟨rfl,rfl⟩,⟨rfl,t⟩,rfl,rfl⟩⟩

theorem s13 : (scene b k).goal .t13 ↔ b .t13 = true := by
  constructor
  · exact fun h => h.2.1.2
  · intro t
    refine ⟨⟨rfl,rfl,(by decide : true ≠ false),?_⟩,⟨rfl,t⟩,fun z => Bool.false_ne_true z.1⟩
    intro n le
    refine ⟨?_,J,⟨rfl,.inl rfl,.inr ⟨rfl,le⟩⟩,fun _ y => y.1⟩
    intro q
    change Bool at q
    cases q
    · exact ⟨fun _ => .inr rfl,fun _ => .inr ⟨rfl,le⟩⟩
    · exact ⟨fun _ => .inl rfl,fun _ => .inl rfl⟩

theorem s14 : (scene b k).goal .t14 ↔ b .t14 = true := by
  constructor
  · rintro ⟨_,_,h,_⟩
    exact (h.resolve_right (by decide : some J ≠ none)).2
  · intro t
    have ne := (by decide : some J ≠ none)
    refine ⟨fun _ => ⟨.inl rfl,.inl ne⟩,?_,.inl ⟨rfl,t⟩,ne⟩
    intro p h
    rcases h 2 with ⟨a|a,g⟩
    · exact a
    · exact ((g.resolve_right (by decide : ¬ (2 : Nat) < 2)) a).elim

theorem s15 : (scene b k).goal .t15 ↔ b .t15 = true := by
  constructor
  · exact fun h => h.1.1.1.2
  · intro t
    have j : (scene b k).Story J :=
      ⟨⟨⟨rfl,t⟩,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩
    exact ⟨j,⟨J,j,fun _ h => (Option.some.inj h.1.2).symm⟩,
      (by decide : 1 < 3),(by decide : 2 < 4),(by decide : 1 < 4),
      fun h => (h.resolve_left Bool.false_ne_true).2.2.1 rfl⟩

theorem s16 : (scene b k).goal .t16 ↔ b .t16 = true := by
  constructor
  · rintro ⟨_,_,_,h,_⟩
    exact h.2
  · exact fun t => ⟨J,rfl,rfl,⟨rfl,t⟩,rfl,rfl,⟨i0,rfl,rfl⟩,fun _ h => ⟨rfl,h⟩⟩

theorem s19 : (scene b k).goal .t19 ↔ b .t19 = true :=
  ⟨fun h => h.2.2.2.2.2,fun t => ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,rfl,rfl,rfl,t⟩⟩

theorem s20 : (scene b k).goal .t20 ↔ b .t20 = true := by
  constructor
  · intro h
    rcases h.1 i0 with ok|no
    · exact ok.2
    · exact False.elim ((by decide : J ≠ F) no.1)
  · intro t
    have u : ∀ i, (scene b k).judges J i := fun _ => .inl ⟨rfl,t⟩
    exact ⟨u,i1,i0,(by decide : i1 ≠ i0),rfl,(by decide : i0 ≠ i1),u _,u _⟩

theorem s21 : (scene b k).goal .t21 ↔ b .t21 = true := by
  constructor
  · intro h
    have e := h 7 (by decide : 6 ≤ 7)
    simpa [scene] using e
  · intro t n ge
    change 6 ≤ n at ge
    simp [scene,t,ge]

theorem s24 : (scene b k).goal .t24 ↔ b .t24 = true :=
  ⟨fun h => h.2.1.2.2,fun t =>
    ⟨rfl,⟨rfl,rfl,t⟩,⟨rfl,rfl⟩,S,⟨⟨rfl,rfl,t⟩,rfl,rfl⟩,fun _ g => g.2.2⟩⟩

theorem s25 : (scene b k).goal .t25 ↔ b .t25 = true :=
  ⟨fun h => h.2.2.2.resolve_left (fun n => n rfl),fun t =>
    ⟨⟨trivial,.inr t⟩,⟨trivial,.inr t⟩,trivial,.inr t⟩⟩

theorem s26 : (scene b k).goal .t26 ↔ b .t26 = true :=
  ⟨fun h => h.2.1.2.2,fun t => ⟨⟨rfl,rfl⟩,⟨rfl,rfl,t⟩,
   ⟨rfl,(by decide : 1 ≤ 1),(by decide : 1 ≤ 3)⟩,rfl,(by decide : 1 ≤ 3),(by decide : 3 ≤ 3)⟩⟩

end Basis.Variant
