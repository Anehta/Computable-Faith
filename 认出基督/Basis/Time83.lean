import Basis.Price83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant
open Canon.Existence

def ordered (v : Setting) := fragment v ∧ v.a.ascent ≤ v.a.coming
def chronological := Key.arrive :: menu

abbrev premature : Setting := {good with a := {good.a with
  coming := 1
  appears := fun p _ => p = J } }

theorem early (j) (d : j ≠ Key.arrive) : check premature j := by
  have h := complete j
  by_cases b : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases b1 : j = .returnPledge
  · subst j; exact fun _ => rfl
  by_cases b2 : j = .afterComing
  · subst j; exact (by decide : (1:Nat) ≤ 10)
  by_cases b3 : j = .jurisdiction
  · subst j; exact fun _ _ e _ _ => .inl ⟨e,rfl⟩
  cases j <;> rename_i p <;> cases p <;> first | exact h | contradiction

theorem orderedPrice (xs) : Canon.Enough check ordered xs ↔ chronological ⊆ xs := by
  unfold chronological
  rw [List.cons_subset,← exact]
  constructor
  · intro h
    refine ⟨?_,fun v s => (h v s).1⟩
    apply Classical.byContradiction
    intro n
    exact absurd (h premature (fun j m => early j (by rintro rfl; exact n m))).2
      (by decide : ¬(6:Nat) ≤ 1)
  rintro ⟨a,b⟩ v s
  exact ⟨b v s,s _ a⟩

theorem inOrder : chronological.length = 84 ∧ chronological.Nodup ∧
    Canon.Enough check ordered chronological ∧
    ∀ xs, Canon.Enough check ordered xs → 84 ≤ xs.length ∧
      (xs.length ≤ 84 → xs.Perm chronological) := by
  have u : chronological.Nodup := List.nodup_cons.mpr ⟨by decide,size.2.1⟩
  have l : chronological.length = 84 := rfl
  exact ⟨l,u,(orderedPrice _).mpr (fun _ h => h),
    fun xs a => l ▸ Canon.compare u ((orderedPrice xs).mp a)⟩

theorem orderedWithExistence :
    Canon.Enough (law check) (actual ordered) (includeA0 chronological) ∧
    (includeA0 chronological).length = 85 ∧
    ∀ xs, Canon.Enough (law check) (actual ordered) xs → 85 ≤ xs.length := by
  have h := minimum inOrder.2.2.1 (fun xs a => (inOrder.2.2.2 xs a).1)
  rwa [inOrder.1] at h

theorem orderedBalance (v) : accept v chronological ↔ ordered v ∧ accept v extras := by
  have e : accept v chronological ↔ accept v menu ∧ v.a.ascent ≤ v.a.coming := by
    constructor
    · exact fun h => ⟨fun j m => h _ (List.mem_cons_of_mem _ m),h .arrive (by decide)⟩
    rintro ⟨h,g⟩ j m
    rcases List.mem_cons.mp m with rfl|a
    · exact g
    exact h j a
  rw [e,balance,ordered]
  exact ⟨fun x => ⟨⟨x.1.1,x.2⟩,x.1.2⟩,fun x => ⟨⟨x.1.1,x.2⟩,x.1.2⟩⟩

theorem orderedBefore (v) (h : DirectText.accept v DirectText.menu) : accept v chronological := by
  intro j m
  rcases List.mem_cons.mp m with rfl|a
  · exact h .arrive (by decide)
  exact before _ h j a

end Basis.Rooted
