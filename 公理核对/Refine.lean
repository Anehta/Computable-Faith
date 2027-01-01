import Coming

/-!
One more redundant charge. The new argument rules out *any*
death from the date of the final encounter. Thus #112 carries it
forward to the beginning of the new creation, recovering #118.
No earlier step in the argument uses #118.
-/
namespace Basis.Inventory.ReturnCheck
open Canon.Free Canon.Existence JointWitness
open Hope Hope.History
open Waiting (Scene eleven pay goal)
set_option maxHeartbeats 18000000
set_option maxRecDepth 16000

def keep := Waiting.left.erase Key.noDeath

theorem mem (k) : k ∈ keep ↔ k ≠ .noDeath ∧ k ∈ Waiting.left :=
  List.Nodup.mem_erase_iff Waiting.oldCount.2.1

theorem omitted : keep.length = 98 ∧ keep.Nodup ∧
    Key.returnPledge ∉ keep ∧ Key.arrive ∉ keep ∧ Key.noDeath ∉ keep :=
  ⟨rfl,by decide,by decide,by decide,by decide⟩

abbrev neutral (v : Setting) : Setting := {v with a := {v.a with perishes := fun _ _ => False}}

/-- This temporary register is used only for fields independent of
mortality, never for today's observation or for a future event. -/
theorem before (v : Setting) (h : Role.accept v keep) :
    Role.accept (neutral v) Waiting.left := by
  intro k m
  by_cases d : k = .noDeath
  · subst k; exact fun _ _ _ _ _ => id
  have r := h k ((mem k).mpr ⟨d,m⟩)
  by_cases t : k = .meet
  · subst k
    intro q i
    apply (show Source.four v from r) q
    cases i with
    | actual j => exact @Source.Test.actual v.a j
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns v.a x y
    | offers x y => exact @Source.Test.offers v.a x y
  cases k <;> rename_i b <;> cases b <;> first | exact r | contradiction

theorem missingData (v : Setting) (x : Extra v.a) (h : Role.accept v keep)
    (f : ∀ i, Waiting.asks v x i) : missing v.a x := by
  refine ⟨f .purpose,?_⟩
  intro i m
  cases i with
  | entrusted => exact Waiting.recipient (neutral v) x (before v h)
  | gift => exact f .gift
  | faithful => exact f .faithful
  | death => exact f .death
  | life => exact f .life
  | home => exact f .home
  | meeting => exact f .meeting
  | pending => exact f .pending
  | _ => simp [further] at m

/-- A date with this property must be produced in the original record. -/
theorem opening (v : Setting) (x : Extra v.a) (h : Role.accept v keep)
    (f : ∀ i, Waiting.asks v x i) : (applyTo v.a x).opening v.a.coming := by
  have e : v.a.goal .t08 ∧ v.a.goal .t11 ∧ v.a.goal .t14 :=
    Waiting.early (neutral v) (before v h)
  have r : relevant v.a := ⟨(trinity _ x e.1).1,e.2⟩
  obtain ⟨t,q,_⟩ := (applyTo v.a x).beginning (connect _ _ r (missingData v x h f))
  rw [f .date t q]
  exact q

theorem universal (v : Setting) (x : Extra v.a) (h : Role.accept v keep)
    (f : ∀ i, Waiting.asks v x i) :
    ∀ i t, v.a.beginning ≤ t → ¬v.a.perishes i t := by
  obtain ⟨_,_,_,u⟩ := (opening v x h f).1
  have after : v.a.coming ≤ v.a.beginning := h .afterComing (by decide)
  intro i t a p
  exact (u t (Nat.le_trans after a)).2 ⟨i,p⟩

theorem restore118 (v : Setting) (x : Extra v.a) (h : Role.accept v keep)
    (f : ∀ i, Waiting.asks v x i) : Role.check v .noDeath :=
  fun i t _ a _ => universal v x h f i t a

def menu : List Waiting.Fee := (order keep).map Sum.inl ++ eleven.map Sum.inr

theorem subset : menu ⊆ Waiting.menu := by
  intro i m
  rcases List.mem_append.mp m with a|a
  · obtain ⟨k,u,rfl⟩ := List.mem_map.mp a
    refine List.mem_append.mpr (.inl (List.mem_map.mpr ⟨k,?_,rfl⟩))
    rcases List.mem_append.mp u with z|z
    · obtain ⟨j,p,rfl⟩ := List.mem_map.mp z
      exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,((mem j).mp p).2,rfl⟩))
    exact List.mem_append.mpr (.inr z)
  exact List.mem_append.mpr (.inr a)

theorem equivalent (s : Scene) :
    (∀ i ∈ menu, pay s i) ↔ (∀ i ∈ Waiting.menu, pay s i) := by
  refine ⟨?_,fun h i m => h i (subset m)⟩
  intro h
  have b (k) (m : k ∈ order keep) : read s.w k :=
    h (.inl k) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨k,m,rfl⟩)))
  have a : Role.accept (reg s.w) keep := fun k m => b (key k)
    (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨k,m,rfl⟩)))
  have f : ∀ i, Waiting.asks (reg s.w) s.x i := fun i => h (.inr i)
    (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨i,by cases i <;> decide,rfl⟩)))
  intro i m
  rcases List.mem_append.mp m with g|g
  · obtain ⟨k,q,rfl⟩ := List.mem_map.mp g
    rcases List.mem_append.mp q with z|z
    · obtain ⟨j,p,rfl⟩ := List.mem_map.mp z
      by_cases d : j = .noDeath
      · subst j; exact restore118 _ _ a f
      exact a j ((mem _).mpr ⟨d,p⟩)
    exact b k (List.mem_append.mpr (.inr z))
  exact h i (List.mem_append.mpr (.inr g))

theorem sufficient :
    Canon.Enough (law pay) (actual goal) (includeA0 menu) ∧
    (includeA0 menu).length = 122 :=
  ⟨(normal _ _ _).mpr (fun s h => Waiting.high s ((equivalent s).mp h)),rfl⟩

theorem realized : ∃ s, (∀ i ∈ menu, pay s i) ∧ goal s := by
  obtain ⟨s,h,g⟩ := Waiting.realized
  exact ⟨s,(equivalent s).mpr h,g⟩

end Basis.Inventory.ReturnCheck
