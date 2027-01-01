import Ordering144
import TwoRoutes144
/-! The register stays fixed. These comparison lemmas quantify over
alternative sublists of the pre-existing catalogue and the new 22. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

attribute [local instance] memToken memTicket memOpt

namespace Alternatives
open Scope (k b c f Ticket route)
open Floor
def need (strict : Bool) := if strict then full else counted
def valid (strict d : Bool) := strict = true → d = false
def changeDate (d : Bool) (i : Ticket) : Ticket :=
  if i = f .past ∧ d = true then k .arrive else i
def previous (a r d) := (route true a r).map (changeDate d)
def form (a r d) := includeA0 (plan (previous a r d))

theorem ordinary (a r) : previous a r false = route true a r := by
  have h : changeDate false = id := by funext i; simp [changeDate]
  simp [previous,h]

theorem fixedForm : ledger = form false false false := by
  have h : Scope.swap false false = id := by funext i; simp [Scope.swap]
  simp [ledger,fixed,form,ordinary,Scope.route,h]

theorem size (a r d) : (form a r d).length = 144 := by
  simp only [form,includeA0,List.length_cons,plan,List.length_append,
    List.length_map,previous,Scope.route]
  rfl

theorem newSubset {xs} (h : Canon.Enough pay counted xs) :
    additions.map add ⊆ xs := by
  intro i m
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp m
  exact Trials.mandatory h j

theorem lower {xs} (u) (h : Canon.Enough pay (need u) xs) :
    ∃ a r d, valid u d ∧ plan (previous a r d) ⊆ xs := by
  have g : Canon.Enough pay counted xs := by
    cases u
    · exact h
    exact fun m t => project (h m t)
  have take (a r d) (p : valid u d) (m : previous a r d ⊆ prev xs) :
      ∃ a r d, valid u d ∧ plan (previous a r d) ⊆ xs := by
    refine ⟨a,r,d,p,List.append_subset.mpr ⟨?_,newSubset g⟩⟩
    intro i v
    obtain ⟨j,t,rfl⟩ := List.mem_map.mp v
    exact members.mp (m t)
  cases u
  · have s := floorOld g
    obtain ⟨a,r,t⟩ := findPlan (upgrade s)
    obtain ⟨d,q⟩ : ∃ d, changeDate d (f .past) ∈ prev xs := by
      rcases Floor.order s with l|l
      · exact ⟨true,by rw [changeDate,if_pos ⟨rfl,rfl⟩]; exact l⟩
      exact ⟨false,by simpa [changeDate] using l⟩
    apply take a r d (fun e => (Bool.false_ne_true e).elim)
    intro i m
    obtain ⟨j,v,rfl⟩ := List.mem_map.mp m
    by_cases y : j = f .past
    · exact y.symm ▸ q
    rw [changeDate,if_neg (fun e => y e.1)]
    exact (List.mem_cons.mp (t v)).resolve_left y
  obtain ⟨a,r,t⟩ := findPlan (original h)
  exact take a r false (fun _ => rfl) (by rw [ordinary]; exact t)

theorem oldAdequate (a r) : Canon.Enough pay full (plan (previous a r false)) := by
  rw [ordinary]
  intro m h
  obtain ⟨p,q⟩ := (split _ _).mp h
  have t := Scope.anyRoute true a r _ p
  obtain ⟨u,v,_⟩ := Scope.evidence true a r _ p
  exact ⟨t,Deductions.all _ _ (priorData t) ⟨v .david,u .everyone (by decide)⟩ q⟩

theorem countedAdequate (a r d) : Canon.Enough pay counted (plan (previous a r d)) := by
  intro m h
  obtain ⟨p,q⟩ := (split _ _).mp h
  apply Sequence.build m a r _ _ q
  · intro i t n
    have g := p _ (List.mem_map.mpr ⟨i,t,rfl⟩)
    rwa [changeDate,if_neg (fun e => n e.1)] at g
  have u : f .past ∈ route true a r := by
    exact List.mem_map.mpr ⟨f .past,by decide,by simp [Scope.swap,f,k]⟩
  have e := p _ (List.mem_map.mpr ⟨_,u,rfl⟩)
  cases d
  · exact .inl (by simpa [changeDate] using e)
  · exact .inr (by simpa [changeDate] using e)

theorem adequate (u a r d) (v : valid u d) : sufficient (need u) (form a r d) := by
  apply (normal _ _ _).mpr
  cases u
  · exact countedAdequate _ _ _
  obtain rfl := v rfl
  exact oldAdequate _ _

theorem classification (u xs) : sufficient (need u) xs ↔
    ∃ a r d, valid u d ∧ form a r d ⊆ xs := by
  constructor
  · intro h
    obtain ⟨n,p⟩ := (price _ _ _).mp h
    obtain ⟨a,r,d,y,v⟩ := lower _ p
    refine ⟨a,r,d,y,List.cons_subset.mpr ⟨n,?_⟩⟩
    intro i m
    obtain ⟨j,t,rfl⟩ := List.mem_map.mp m
    obtain ⟨l,g,e⟩ := List.mem_filterMap.mp (v t)
    exact (show l = some j from e) ▸ g
  rintro ⟨a,r,d,v,q⟩ w t
  exact adequate u a r d v w (fun _ m => t _ (q m))

theorem distinct (a r d) : (form a r d).Nodup :=
  Minimum.noRepetition ((normal _ _ _).mpr (countedAdequate a r d)) (size _ _ _)

theorem shortest (u xs) : sufficient (need u) xs ∧ xs.length ≤ 144 ↔
    ∃ a r d, valid u d ∧ xs.Perm (form a r d) := by
  rw [classification]
  constructor
  · rintro ⟨⟨a,r,d,v,t⟩,g⟩
    exact ⟨a,r,d,v,(Canon.compare (distinct a r d) t).2 (by rw [size];exact g)⟩
  rintro ⟨a,r,d,v,t⟩
  exact ⟨⟨a,r,d,v,fun _ h => t.mem_iff.mpr h⟩,Nat.le_of_eq (t.length_eq.trans (size _ _ _))⟩

theorem seen (a r d j) : some (old j) ∈ form a r d ↔ j ∈ previous a r d := by
  simp [form,includeA0,plan,old,add]

theorem tags (a r d) :
    (some (old (k .sonAlone)) ∈ form a r d ↔ a = true) ∧
    (some (old (k .returnPledge)) ∈ form a r d ↔ r = true) ∧
    (some (old (k .arrive)) ∈ form a r d ↔ d = true) := by
  rw [seen,seen,seen]
  cases a <;> cases r <;> cases d <;> decide

theorem separate (a r d a' r' d') (h : (form a r d).Perm (form a' r' d')) :
    a = a' ∧ r = r' ∧ d = d' := by
  have t := tags a r d
  have v := tags a' r' d'
  have x := t.1.symm.trans (h.mem_iff.trans v.1)
  have y := t.2.1.symm.trans (h.mem_iff.trans v.2.1)
  have z := t.2.2.symm.trans (h.mem_iff.trans v.2.2)
  have eq (p q : Bool) (u : p = true ↔ q = true) : p = q := by
    cases p <;> cases q <;> simp_all
  exact ⟨eq _ _ x,eq _ _ y,eq _ _ z⟩

theorem catalogue : (includeA0 (plan Scope.catalogue)).length = 164 ∧
    (includeA0 (plan Scope.catalogue)).Nodup ∧
    ∀ i, i ∈ includeA0 (plan Scope.catalogue) := by
  refine ⟨rfl,List.nodup_cons.mpr ⟨by simp,?_⟩,?_⟩
  · apply List.Pairwise.map (R := (· ≠ ·)) _ (fun _ _ h v => h (Option.some.inj v))
    unfold plan
    rw [List.pairwise_append]
    refine ⟨List.Pairwise.map (R := (· ≠ ·)) _
        (fun _ _ h v => h (Sum.inl.inj v)) Scope.options.2.1,
      List.Pairwise.map (R := (· ≠ ·)) _ (fun _ _ h v => h (Sum.inr.inj v)) sizes.2.1,?_⟩
    intro i m j n
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp m
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp n
    simp [old,add]
  intro i
  cases i with
  | none => exact List.mem_cons_self _ _
  | some i =>
    refine List.mem_cons_of_mem _ (List.mem_map.mpr ⟨i,List.mem_append.mpr ?_,rfl⟩)
    cases i with
    | inl j => exact .inl (List.mem_map.mpr ⟨j,Scope.options.2.2 j,rfl⟩)
    | inr j => exact .inr (List.mem_map.mpr ⟨j,listed j,rfl⟩)

end Alternatives
end Basis.Inventory.Edition
