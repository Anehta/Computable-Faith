import Routes
/-! Reinsert A0 for the complete classification.  A common model
witnesses the consistency of every subset of the catalogue. -/
namespace Basis.Inventory.Scope
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene Add pay)
open Hope Hope.History
set_option maxHeartbeats 26000000
set_option maxRecDepth 18000

def form (p a r : Bool) := includeA0 (route p a r)
def enoughWithA0 (p : Bool) := Canon.Enough (law pay) (actual (purpose p))

theorem fullClass (p xs) : enoughWithA0 p xs ↔ ∃ a r, form p a r ⊆ xs := by
  rw [enoughWithA0,Canon.Existence.price]
  constructor
  · rintro ⟨nil,g⟩
    obtain ⟨a,r,s⟩ := (classify p _).mp g
    refine ⟨a,r,?_⟩
    intro i h
    rcases List.mem_cons.mp h with h|h
    · exact h ▸ nil
    obtain ⟨j,t,rfl⟩ := List.mem_map.mp h
    obtain ⟨u,v,e⟩ := List.mem_filterMap.mp (s t)
    exact (show u = some j from e) ▸ v
  · rintro ⟨a,r,s⟩
    refine ⟨s (List.mem_cons_self _ _), (classify p _).mpr ⟨a,r,?_⟩⟩
    intro i m
    exact List.mem_filterMap.mpr ⟨some i,s (List.mem_cons_of_mem _
      (List.mem_map.mpr ⟨i,m,rfl⟩)),rfl⟩

theorem clean (p a r) : (form p a r).Nodup := by
  refine List.nodup_cons.mpr ⟨by simp,?_⟩
  exact List.Pairwise.map (R := (· ≠ ·)) _ (fun _ _ h v => h (Option.some.inj v)) (onceEach p a r)

theorem exactForm (p xs) :
    enoughWithA0 p xs ∧ xs.length ≤ count p ↔ ∃ a r, xs.Perm (form p a r) := by
  constructor
  · rintro ⟨s,n⟩
    obtain ⟨a,r,t⟩ := (fullClass p xs).mp s
    exact ⟨a,r,(Canon.compare (clean p a r) t).2 (by rw [form,totalSize]; exact n)⟩
  · rintro ⟨a,r,g⟩
    exact ⟨(fullClass p xs).mpr ⟨a,r,fun _ u => g.mem_iff.mpr u⟩,
      Nat.le_of_eq (g.length_eq.trans (totalSize p a r))⟩

private def byEquality {α : Type} [DecidableEq α] (x : α) (ys : List α) :
    Decidable (x ∈ ys) := inferInstance

local instance memChoice (x : Ticket) (ys : List Ticket) :
    Decidable (x ∈ ys) := byEquality x ys

theorem switches (p a r) :
    (some (k .sonAlone) ∈ form p a r ↔ a = true) ∧
    (some (k .returnPledge) ∈ form p a r ↔ r = true) := by
  simp only [form,includeA0,List.mem_cons,List.mem_map,reduceCtorEq,false_or, Option.some.injEq,exists_eq_right]
  cases p <;> cases a <;> cases r <;> constructor <;> simp only [Bool.false_eq_true,iff_false,iff_true] <;> decide

theorem distinctForms (p a r a' r') (h : (form p a r).Perm (form p a' r')) :
    a = a' ∧ r = r' := by
  have u := (switches p a r).1.symm.trans (h.mem_iff.trans (switches p a' r').1)
  have v := (switches p a r).2.symm.trans (h.mem_iff.trans (switches p a' r').2)
  constructor
  · cases a <;> cases a' <;> simp_all
  · cases r <;> cases r' <;> simp_all

theorem simultaneous : ∃ s : Scene, ∀ i, pay s i := by
  let z := b .david
  have construct (v : Setting) (x : Extra v.a) (q : occupied v)
      (h : ∀ j, Role.check v j) (d : ∀ j, Waiting.asks v x j) :
      ∃ s : Scene, ∀ i, pay s i := by
    obtain ⟨w,e,_,o⟩ := occupant v q
    subst v
    refine ⟨⟨CompleteWork.add w,x⟩,?_⟩
    intro i
    rcases i with ((j|j)|j)|j
    · exact h j
    · exact (CompleteWork.preserved _ j).mpr (o j)
    · exact CompleteWork.other w j
    · exact d j
  apply construct (Cases.v z) (Cases.x z) (Cases.seat z)
  · exact fun j => Cases.earlier z j (by simp [z,b,bonus,k,key]) (fun _ => by simp [z,b,f])
  · exact fun j => Cases.later z j (by simp [z,b,f])

theorem everyPlanHasAModel :
    ∃ w : Frame Scene, (∀ i, law pay w i) ∧ ∀ p, actual (purpose p) w := by
  obtain ⟨s,h⟩ := simultaneous
  refine ⟨point s,?_,?_⟩
  · rintro (_|i)
    · exact ⟨()⟩
    exact fun _ => h i
  exact fun p => ⟨⟨()⟩,high p s (fun i _ => h i)⟩

def unused : List Key :=
  [.jointWork,.groundReal,.upGood,.informed,.resource,.sameChild,.down,.toCross,
   .toDeath,.toBurial,.deathIndex,.exclusive,.justOne,.keepText,.parentMember,.continueMission]

theorem originalText (v : Setting) (j) (m : j ∈ unused) :
    Role.check v j ↔ Basis.asks v j := by
  simp only [unused,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl

end Basis.Inventory.Scope
