import Basis.OfficeTotal

namespace Basis.Screen
open Canon.Free Previous Logos Variant
open Sonship (ten offer)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

variable (v : Setting)
theorem identifiedOnly (g : v.a.goal .t05) : identified v := by
  exact fun p e => (g.2.2 p e).trans g.1

/- Costs when the order of events is retained, and when a finite
number of persons is independently known from question 08. -/
theorem timedCost :
    (∀ i ∈ timed, pay v i) ↔ Rooted.ordered v ∧ limit v := by
  constructor
  · intro h
    have a : base v := by
      intro i m
      have g := h i (List.mem_cons_of_mem _ m)
      rw [pay,if_neg (noDate i m)] at g
      exact g m
    exact ⟨optimum.2.2.1 v h,((balance v).mp a).2⟩
  exact fun t i _ => includes v ((balance v).mpr ⟨t.1.1,t.2⟩) t.1.2 i

theorem eight (h : v.a.goal .t08) (f : fragment v) :
    base v ↔ Rooted.accept v ten :=
  ⟨fun a => ((balance v).mp a).2.1,
   fun g => prior _ ((Sonship.tenWhenEight v f h).mpr g)⟩

theorem stillFree (b) : limit (Rooted.Local.vary b) :=
  ⟨Rooted.Local.smaller (Rooted.Local.stillFree b).1 Sonship.index.2.1,
    0,fun _ z => Option.some.inj (((z 0 (Nat.le_refl _)).1).resolve_right (by simp))⟩

theorem empty (a : Item → Prop) :
    ∃ w, limit (Replies.reg w) ∧ Rooted.Local.bonus w ∧
      ∀ i ∈ old, (Replies.reg w).a.goal i ↔ a i := by
  classical
  let b := fun i => decide (a i)
  obtain ⟨_,p,g,j,_⟩ := Replies.attach (Rooted.Local.vary b)
  exact ⟨_,stillFree b,⟨Rooted.Local.stillFree b,p,j,g,_,Jordan.anything (Rooted.Local.vary b)⟩,
    fun i m => (Rooted.Local.unchanged b i m).trans (iff_of_eq decide_eq_true_eq)⟩

theorem priceBack (xs) (m : xs ⊆ menu) :
    (∀ v, fragment v → accept v xs → base v) ↔ extras ⊆ xs :=
  ⟨fun h => (bill xs m).mp (fun v a _ => h v a),
    fun h v f u => (balance v).mpr ⟨f,(extraCost v).mpr (fun _ k => u _ (h k))⟩⟩

theorem testimony (z : Replies.Venue) :
    Replies.Combine.price pay fragment menu z 94 ∧
    Replies.Combine.price pay Rooted.ordered timed z 95 := by
  have h := includes JointWitness.base
    (original _ (fun k _ => Rooted.anchor k)) (by decide : (6:Nat) ≤ 9)
  exact ⟨Replies.Combine.amount _ _ h _ _ optimum.1 (fun _ a => (optimum.2.1 _ a).1),
    Replies.Combine.amount _ _ h _ _ optimum.2.2.1 (fun _ a => (optimum.2.2.2 _ a).1)⟩

/- The ten older extras and the screen do not generate a new answer
to any one of the original questions, even with the name settled. -/
theorem alone (t) (m : t ∈ old) :
    ∃ w, limit (Replies.reg w) ∧ Replies.named w ∧ ¬(Replies.reg w).a.goal t := by
  obtain ⟨w,l,b,h⟩ := empty (fun _ => False)
  exact ⟨w,l,b.2.2.1,(h _ m).mp⟩

end Basis.Screen
