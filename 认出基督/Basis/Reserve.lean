import Basis.ReverseSon

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

/- Enlarge the type of potential divine persons to Nat, as in manySons.
The old 22 formulas do not contain the "at most three" assertion.
All the examples below use exactly the same names and narration. -/
abbrev offer (r : Option Nat → Nat → Prop) : Setting := {Focus.manySons with
  a := {Focus.manySons.a with
      begotten := fun p => p = 1
      authorized := r
      able := fun _ _ => True
      human := fun _ => True
      heals := fun _ _ => True
      bears := fun _ _ _ => True } }

variable (r : Option Nat → Nat → Prop)
theorem repair (x n) : (offer r).a.Repairs x n ↔ r x n :=
  ⟨And.left,fun h => ⟨h,trivial⟩⟩

theorem equal (a : ∀ n, r (some 1) n) (c : ∀ x, (∀ n, r x n) → x = some 1) :
    fragment (offer r) := by
  have goodOld := Rooted.all good (fun k _ => Rooted.complete k)
  have use (n) := (repair r (some 1) n).mpr (a n)
  intro i m
  rcases List.mem_cons.mp m with e|m
  · subst i
    exact ⟨0,⟨fun _ => ⟨rfl,.inr rfl⟩,fun _ => trivial,fun _ h => h,fun _ => rfl⟩,
      fun _ h => (h.2.2.2 0).symm⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨fun _ => rfl,0,fun _ => rfl,fun _ p => (p i0).symm⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact goodOld .t03 (by decide)
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨fun _ => trivial,⟨false,⟨rfl,rfl⟩,trivial,trivial,trivial⟩,1,rfl,fun _ g => g⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact fun p => ⟨p,fun _ => rfl⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨⟨i0,rfl,trivial⟩,fun j _ => ⟨trivial,trivial,use _⟩⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨rfl,⟨rfl,rfl⟩,⟨rfl,rfl⟩,rfl,rfl⟩
  rcases List.mem_cons.mp m with e|m
  · subst i
    refine ⟨⟨rfl,rfl,Ne.symm Bool.false_ne_true,fun _ _ => ⟨?_,1,⟨rfl,trivial,trivial⟩,fun _ h => h.1⟩⟩,
      ⟨rfl,rfl⟩,fun h => Bool.false_ne_true h.1⟩
    intro n; cases n
    · exact ⟨fun _ => .inr rfl,fun _ => trivial⟩
    · exact ⟨fun _ => .inl rfl,fun _ => trivial⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨use,fun x p => c x (fun n => (p n).1),trivial,trivial⟩
  rcases List.mem_cons.mp m with e|m
  · subst i
    have q : (offer r).a.Story 1 := ⟨⟨⟨rfl,rfl⟩,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩
    exact ⟨q,⟨1,q,fun _ h => Option.some.inj h.1.2.symm⟩,(by decide : 1 < (3:Nat)),(by decide : 2 < (4:Nat)),(by decide : 1 < (4:Nat)),
      fun p => (by decide : ¬5 ≤ (3:Nat)) (p.resolve_left Bool.false_ne_true)⟩
  rcases List.mem_cons.mp m with e|m
  · subst i
    exact ⟨1,rfl,rfl,⟨rfl,rfl⟩,rfl,rfl,⟨i0,trivial⟩,fun _ _ => trivial⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨rfl,rfl,rfl,trivial⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨fun _ => trivial,i1,i0,(by decide : i1 ≠ i0),rfl,(by decide : i0 ≠ i1),trivial,trivial⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact fun _ _ => rfl
  rcases List.mem_cons.mp m with e|m
  · subst i
    exact ⟨rfl,⟨rfl,rfl⟩,⟨rfl,rfl⟩,2,⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩,fun _ g => g.1.2⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨⟨trivial,trivial⟩,⟨trivial,trivial⟩,trivial,trivial⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact ⟨⟨rfl,rfl⟩,rfl,trivial,trivial⟩
  rcases List.mem_cons.mp m with e|m
  · subst i; exact goodOld .t27 (by decide)
  rcases List.mem_cons.mp m with e|m
  · subst i; exact goodOld .t28 (by decide)
  rcases List.mem_cons.mp m with e|m
  · subst i; exact goodOld .t29 (by decide)
  rcases List.mem_cons.mp m with e|m
  · subst i; exact goodOld .t30 (by decide)
  rcases List.mem_cons.mp m with e|m
  · subst i; exact goodOld .t31 (by decide)
  cases m

theorem paidTen : Rooted.accept (offer r) ten := by
  intro k m
  have h := Rooted.complete k
  by_cases bare : k = .bare
  · subst k; exact fun _ _ a => a.1
  by_cases rep : k = .report
  · subst k; exact fun _ => .inr (by decide : 5 ≤ (6 : Nat))
  by_cases per : k = .permanent
  · subst k; exact fun _ _ h => .inr (Nat.le.step (h.resolve_left Bool.false_ne_true))
  by_cases ch : k = .chainText
  · subst k
    change Transport.record Focus.manySons
    exact .step (.step .stay ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩)
      ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩
  cases k <;> rename_i l <;> cases l <;> first | exact h | contradiction | exact absurd m (by decide)

end Basis.Sonship
