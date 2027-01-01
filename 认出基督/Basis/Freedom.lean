import Basis.Joined88

/-!
What is left after subtracting the old questions from the new tests?
To check what these extra commitments alone settle, leave the data
they read fixed. Vary 22 other fields instead, one field for each
old question. No alteration of the questions or their meanings.
-/
namespace Basis.Freedom
open Canon.Free Variant CloseRead
set_option maxHeartbeats 8000000
set_option maxRecDepth 6300

variable (b : Bits)

abbrev stage : Setting := {model b False with
  a := {scene b False with
    before := (scene bright False).before
    positive := fun q => q 0 ∨ (b .t01 ≠ true ∧ q 1)
    human := (scene bright False).human
    divine := fun _ => b .t14
    apostolic := (scene bright False).apostolic
    setApart := fun i => i ≠ i2 ∧ b .t28 } }

theorem unchanged (k) (m : k ∈ extras) : check (stage b) k = check good k := by
  rw [CloseRead.items] at m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl

theorem ready : accept (stage b) extras := by
  intro k m
  rw [unchanged _ k m]
  exact Joined88.haveAll (.assumption k)

theorem fundamental : (stage b).a.goal .t01 ↔ b .t01 = true := by
  constructor
  · rintro ⟨x,h,_⟩
    have hx : x = 0 := (h.1 0).1
    apply Classical.byContradiction
    intro n
    have y : x = 1 := h.2.2.1 (fun z => z = 1) (.inr ⟨n,rfl⟩)
    exact (by decide : (0:Nat) ≠ 1) (hx.symm.trans y)
  · intro h
    exact ⟨0,⟨fun _ => ⟨rfl,.inr rfl⟩,fun _ => trivial,
      fun _ p => p.elim id (fun a => (a.1 h).elim),fun _ => rfl⟩,fun _ g => (g.1 0).1⟩

theorem agent : (stage b).a.goal .t14 ↔ b .t14 = true :=
  ⟨fun h => h.2.2.2,fun h =>
    ⟨(all_lit False .t14).1,(all_lit False .t14).2.1,(all_lit False .t14).2.2.1,h⟩⟩

theorem church : (stage b).a.goal .t28 ↔ b .t28 = true := by
  constructor
  · exact fun h => (h.1 i0 (by decide : i0 ≠ i2)).1.2
  · intro h
    have a := all_lit False .t28
    exact ⟨fun i m => ⟨⟨m,h⟩,(a.1 i m).2⟩,a.2⟩

theorem values (k) (m : k ∈ old) : (stage b).a.goal k ↔ b k = true := by
  simp only [old,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact fundamental b
  · exact s02 b False
  · exact s03 b False
  · exact s06 b False
  · exact s07 b False
  · exact s11 b False
  · exact s12 b False
  · exact s13 b False
  · exact agent b
  · exact s15 b False
  · exact s16 b False
  · exact s19 b False
  · exact s20 b False
  · exact s21 b False
  · exact s24 b False
  · exact s25 b False
  · exact s26 b False
  · exact s27 b False
  · exact church b
  · exact s29 b False
  · exact s30 b False
  · exact s31 b False

theorem freedom (p : Item → Prop) : ∃ v, accept v extras ∧
    ∀ k ∈ old, v.a.goal k ↔ p k := by
  classical
  exact ⟨_,ready (fun i => decide (p i)),
    fun k h => (values _ k h).trans (iff_of_eq decide_eq_true_eq)⟩

theorem extremes :
    (∃ v, accept v extras ∧ ∀ k ∈ old, ¬v.a.goal k) ∧ (∃ v, accept v menu) := by
  obtain ⟨v,h,e⟩ := freedom (fun _ => False)
  obtain ⟨u,g,_⟩ := realized
  exact ⟨⟨v,h,fun k m => (e _ m).mp⟩,u,g⟩

end Basis.Freedom
