import Basis.RepliesCost

/-! Count missing checks, not people, books or probabilities.
A common cause can take out multiple checks in a single stroke. -/
namespace Basis.Replies
open Samples
set_option maxHeartbeats 8800000
set_option maxRecDepth 7600

def shared := [Step.uptake,.honest,.discerning]
def localSteps (v) := (writing ++ later).map (Step.atPlace v)
def good (p : Pattern) (v) := ∀ i ∈ localSteps v, p (.inr i)
def general (p : Pattern) := ∀ i ∈ shared, p (.inr i)

theorem whole (p : Pattern) (v) :
    (∀ i ∈ self v, p i) ↔ general p ∧ good p v := by
  simp only [self,List.forall_mem_map,route,List.forall_mem_append,history,reading,
    List.forall_mem_cons,List.forall_mem_nil,localSteps,List.map_append,general,good,shared]
  exact ⟨fun ⟨⟨⟨a,b⟩,c⟩,d⟩ => ⟨⟨a,d⟩,b,c⟩,fun ⟨⟨a,d⟩,b,c⟩ => ⟨⟨⟨a,b⟩,c⟩,d⟩⟩

theorem pathways (p : Pattern) :
    sufficient p ↔ direct p ∨ (general p ∧ (good p .well ∨ good p .court)) := by
  have a : direct p ↔ (∀ i ∈ child, p i) := by
    simp only [child,List.forall_mem_map]
    exact ⟨fun s k _ => s k,fun s k => s k (Bethlehem.shape.2.2.2.2 _)⟩
  rw [membership,←a]
  simp only [whole]
  apply or_congr Iff.rfl
  constructor
  · rintro ⟨v,b,c⟩
    exact ⟨b,by cases v with
      | well => exact .inl c
      | court => exact .inr c⟩
  rintro ⟨b,c|c⟩
  · exact ⟨.well,b,c⟩
  exact ⟨.court,b,c⟩

def fault (p : Pattern) := (∃ k, ¬p (.inl k)) ∧
  ((∃ k ∈ shared, ¬p (.inr k)) ∨
   ((∃ i ∈ localSteps .well, ¬p (.inr i)) ∧ (∃ j ∈ localSteps .court, ¬p (.inr j))))

theorem exactFault (p) : ¬sufficient p ↔ fault p := by
  have deMorgan (u v : Prop) : (¬(u ∧ v)) ↔ (¬u ∨ ¬v) := by
    by_cases h : u <;> simp [h]
  simp only [pathways,fault,direct,left,general,good,not_or,deMorgan,
    Classical.not_imp,Classical.not_forall]
  all_goals simp only [exists_prop]

theorem fewer (p : Pattern) (one : ∀ i j, ¬p i → ¬p j → i = j) : sufficient p := by
  apply Classical.byContradiction
  intro h
  rcases (exactFault _).mp h with ⟨⟨i,a⟩,⟨j,_,b⟩|⟨⟨j,_,b⟩,_⟩⟩ <;>
    exact Sum.noConfusion (one _ _ a b)

def loses (k : Bethlehem.Test) (s : Step) : Pattern := fun i => i ≠ .inl k ∧ i ≠ .inr s
def twoLaws (k s) := ∀ w, full w → observe w = loses k s → named w

theorem two (k s) : twoLaws k s ↔ s ∉ shared := by
  have f : ¬sufficient (loses k s) ↔ s ∈ shared := by
    rw [exactFault]
    constructor
    · rintro ⟨_,⟨j,a,b⟩|⟨⟨i,x,c⟩,⟨j,y,d⟩⟩⟩
      · have e : j = s := Classical.byContradiction fun n => b ⟨by simp,fun t => n (Sum.inr.inj t)⟩
        exact e ▸ a
      have c1 : i = s := Classical.byContradiction fun n => c ⟨by simp,fun t => n (Sum.inr.inj t)⟩
      have d1 : j = s := Classical.byContradiction fun n => d ⟨by simp,fun t => n (Sum.inr.inj t)⟩
      obtain ⟨_,_,e⟩ := List.mem_map.mp x
      obtain ⟨_,_,g⟩ := List.mem_map.mp y
      exact Step.noConfusion (e.trans (c1.trans (d1.symm.trans g.symm))) (by intros; contradiction)
    intro t
    exact ⟨⟨k,fun h => h.1 rfl⟩,.inl ⟨s,t,fun h => h.2 rfl⟩⟩
  constructor
  · intro h v
    obtain ⟨_,_,_,_,_,_,a,_,e,_,n⟩ := fixed _ (f.mpr v)
    exact n (h _ a e)
  intro h w _ e
  exact positive _ (e.symm ▸ (Classical.byContradiction fun n => h (f.mp n) : sufficient (loses k s)))

theorem correlated (k i j) :
    ∃ w, full w ∧ (∀ d, observe w d ↔ d ≠ .inl k ∧ d ≠ .inr (.atPlace .well i) ∧
        d ≠ .inr (.atPlace .court j)) ∧ ¬named w := by
  let p : Pattern := fun d => d ≠ .inl k ∧ d ≠ .inr (.atPlace .well i) ∧ d ≠ .inr (.atPlace .court j)
  have f : fault p := ⟨⟨k,fun h => h.1 rfl⟩,.inr
    ⟨⟨_,List.mem_map.mpr ⟨i,by cases i <;> decide,rfl⟩,fun h => h.2.1 rfl⟩,
     ⟨_,List.mem_map.mpr ⟨j,by cases j <;> decide,rfl⟩,fun h => h.2.2 rfl⟩⟩⟩
  obtain ⟨w,g,e,n⟩ := (exact p False).mpr ((exactFault p).mpr f)
  exact ⟨w,g,fun d => Iff.of_eq (congrFun e d),n.mp⟩

theorem numbers :
    Bethlehem.direct.length * shared.length = 36 ∧
    Bethlehem.direct.length * (localSteps .well).length * (localSteps .court).length = 768 ∧
    2^pool.length = 2147483648 ∧
    (2:Nat)^page.length = 524288 := by decide

end Basis.Replies
