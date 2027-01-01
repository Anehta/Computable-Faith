import Sparse144
/-! A necessary and sufficient condition for each of the eight goals
relative to the retained 122. The last test addresses the earlier
question of a single person being both welcomed and met. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Detail
open Variant
open Trials (n01 n10)
open Sparse (yes0 yes1)
variable {q : Topic} {xs : List Rule}

theorem missingCase (h : implies q xs) (i : Rule) (m : Model)
    (p : ∀ j, j ≠ add i → pay m j) (n : ¬answer m.s m.r q) : i ∈ xs := by
  apply Classical.byContradiction
  intro g
  apply n
  apply (normal _ _ _).mp h m
  apply (parts _ _).mpr
  exact ⟨fun j _ => p (old j) (by simp [old,add]),
    fun j t => p (add j) (fun e => g ((Sum.inr.inj e) ▸ t))⟩

theorem primary (h : implies q xs) (i : Rule) (d : Trials.lost i = q) : i ∈ xs := by
  subst q
  obtain ⟨m,p,n⟩ := Trials.eachNecessary i
  exact missingCase h i m p n

theorem familyLower (h : implies .family xs) : needs .family ⊆ xs := by
  have a := (Sparse.take _ h) i1 (.inr yes1)
  have u := a.1.1.resolve_left (fun n => n10 n.1)
  simp only [needs,kin,List.append_subset,List.cons_subset]
  exact ⟨⟨u.1.2,primary h _ rfl,u.2,List.nil_subset _⟩,a.1.2,a.2.2,List.nil_subset _⟩

theorem judgementLower (h : implies .judgement xs) : needs .judgement ⊆ xs := by
  have a := (Sparse.take _ h) i1 (.inr yes1)
  have u := a.1.1.resolve_left (fun n => n10 n.1)
  have g : Rule.indwelling ∈ xs := by
    let z := some Rule.indwelling
    apply missingCase h _ (Trials.exampleAt z)
    · rintro (j|j) d
      · exact Trials.good _ j
      exact Trials.survives _ j (fun e => d (congrArg add (Option.some.inj e).symm))
    intro t
    have b := (t i0 (.inl ⟨rfl,rfl⟩)).1.1
    exact (b.resolve_right (fun e =>
      (by decide : ¬Trials.chosen (some .indwelling) i0) e.1.1)).2 rfl
  simp only [needs,kin,List.append_subset,List.cons_subset]
  exact ⟨⟨u.1.2,g,u.2,List.nil_subset _⟩,a.1.2,primary h _ rfl,List.nil_subset _⟩

theorem lower (h : implies q xs) : needs q ⊆ xs := by
  have t := Sparse.take _ h
  cases q with
  | credentials | meeting =>
    intro i m
    apply primary h i
    all_goals cases i <;> first | rfl | exact ((by decide : ¬_ ) m).elim
  | renewal =>
    have v : bodies ⊆ xs := Sparse.fromBody _ (t i0 yes0).1 (t i1 yes1).1
    exact List.append_subset.mpr ⟨v,List.cons_subset.mpr
      ⟨primary h _ rfl,List.nil_subset _⟩⟩
  | lasting => exact Sparse.fromClothed xs (t i0 yes0 10 (by decide)) (t i1 yes1 10 (by decide))
  | family => exact familyLower h
  | judgement => exact judgementLower h
  | service => exact Sparse.fromActs xs (t i0 yes0 10 (by decide)) (t i1 yes1 10 (by decide))
  | charity =>
    have a := t i0 i1 n01 yes0 yes1 10 (by decide)
    exact List.append_subset.mpr ⟨Sparse.fromActs _ a.1.1 a.2.1,List.cons_subset.mpr
      ⟨a.1.2.2,List.nil_subset _⟩⟩

theorem precise (q xs) : implies q xs ↔ needs q ⊆ xs :=
  ⟨lower,enough q xs⟩

theorem minimumFor (q xs) (h : implies q xs) :
    (needs q).length ≤ xs.length ∧
      (xs.length ≤ (needs q).length → xs.Perm (needs q)) :=
  Canon.compare (by cases q <;> decide) (lower h)

def same (xs : List Rule) :=
  sufficient (fun m => Scope.Witness.same m.s) (includeA0 (withOld xs))

theorem requiresMeeting (i : Rule) (d : i ∈ meetOnly) (h : same xs) : i ∈ xs := by
  apply Classical.byContradiction
  intro n
  let z := some i
  have p : satisfies (Trials.exampleAt z) (withOld xs) := by
    apply (parts _ _).mpr
    refine ⟨fun j _ => Trials.good _ j,fun j m => Trials.survives _ _ ?_⟩
    exact fun e => n ((Option.some.inj e).symm ▸ m)
  obtain ⟨j,u,v⟩ := (normal _ _ _).mp h _ p
  have l : ¬Trials.two z := by
    cases i <;> first | decide | exact ((by decide : ¬_) d).elim
  have e : j = i1 := u.resolve_right (fun t => l t.2)
  have bad : ¬Trials.common z := by
    cases i <;> first | decide | exact ((by decide : ¬_) d).elim
  exact n10 (e.symm.trans (v.2.resolve_right bad))

theorem four (xs) : same xs ↔ meetOnly ⊆ xs := by
  constructor
  · exact fun h i m => requiresMeeting i m h
  intro h
  apply (normal _ _ _).mpr
  intro m t
  obtain ⟨p,v⟩ := (parts _ _).mp t
  have u := priorData (Scope.high true _ p)
  obtain ⟨i,g⟩ := u.approved
  have d := restrict v h
  exact ⟨i,g,d .face (by decide) _ _ (callAt _ _ u (restrict d (by decide)) i g)⟩

theorem fourMinimum : meetOnly.length = 4 ∧ same meetOnly ∧
    ∀ xs, same xs → 4 ≤ xs.length ∧ (xs.length ≤ 4 → xs.Perm meetOnly) :=
  ⟨rfl,(four _).mpr (List.Subset.refl _),fun xs h =>
   Canon.compare (by decide : meetOnly.Nodup) ((four _).mp h)⟩

end Detail
end Basis.Inventory.Edition
