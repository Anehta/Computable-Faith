import Basis.ChoiceLocal

import Basis.AtlasCore

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

open Canon.Free Previous
abbrev Line := Sum Step Rule
def lines (v : Venue) : List Line := (history v).map Sum.inl ++ rules.map Sum.inr
def read (l : List Line) : Seal.Written := fun i => Sum.inl i ∈ l
def applyTo (l : List Line) : Selection := fun i => Sum.inr i ∈ l
variable (v : Venue) (l : List Line)
theorem core : ready v (read l) (applyTo l) ↔ lines v ⊆ l := by
  constructor
  · rintro ⟨a,b⟩ k m
    rcases List.mem_append.mp m with g|g
    · obtain ⟨i,e,rfl⟩ := List.mem_map.mp g; exact a i e
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp g; exact b i
  intro h
  exact ⟨fun i m => h (List.mem_append_left _ (List.mem_map.mpr ⟨i,m,rfl⟩)),
    fun i => h (List.mem_append_right _ (List.mem_map.mpr ⟨i,size.2.2 i,rfl⟩))⟩

theorem noAlias (i : Rule) :
    ¬∀ w f, background w → rulesHold v Seal.allR (miss i) w f →
      (named w ↔ dispute w v f i) := by
  intro g
  obtain ⟨w,f,a,b,c,h⟩ := twoAnswers v True i
  exact c ((g w f a b).mp (h.mpr trivial))

theorem zero (i) (m : i ∈ history v) (q : Prop) :
    ∃ w f, background w ∧ rulesHold v (Seal.exceptStep i) (fun _ => True) w f ∧
      ¬look w i ∧ (named w ↔ q) := by
  have n : ready v (Seal.exceptStep i) (fun _ => True) → q :=
    fun a => (a.1 i m rfl).elim
  exact ⟨_,_,lower _ _ _,observed v _ _ q n,fun a =>
    ((matching v _ _).2.2 i m).mp a rfl,(matching v _ _).1⟩

theorem count : (lines v).length = 13 ∧ (lines v).Nodup := by
  cases v <;> decide

theorem laws :
    (∀ w f, (Sight.info w).goal .t07 →
       rulesHold v (read l) (applyTo l) w f → named w) ↔ lines v ⊆ l := by
  rw [← core]
  constructor
  · intro u
    exact Classical.byContradiction fun n =>
      let t := (exact v (read l) (applyTo l) False).mpr n
      by
        obtain ⟨w,f,⟨_,a⟩,b,c⟩ := t
        exact c.mp (u w f (a.1.1 .t07) b)
  rintro ⟨a,b⟩ w f g ⟨p,q⟩
  exact fromAnswer _ _ _ g (fun i m => p i m (a i m)) (fun i => q i (b i))

abbrev honestForm (a : Setting) (z : a.a.W) : Voice (Replies.model a) where
  Signal := a.a.W
  point := z
  channel := id
  elsewhere _ _ := True
  facts _ _ := True
  free _ := True
  prefer _ := False

open Classical in
theorem safe (a : Setting) (z : a.a.W) :
    rulesHold v (read l) (applyTo l) (Replies.model a) (honestForm a z) := by
  refine ⟨fun i _ _ => (Replies.attach _).2.2.1 (.inr i),?_⟩
  intro k _
  cases k with
  | access => exact fun i j h => congrArg _ h
  | edit => exact fun _ => trivial
  | concern =>
    rintro _ ⟨_,_,⟨w,i⟩,_,b,_⟩
    apply b
    change (if w = z then trueOf (named (Replies.model a)) (Replies.model a).d i else True)
    split
    · cases i <;> exact trivial
    · trivial
  | choice => exact fun _ _ b => b

end Basis.Correction
