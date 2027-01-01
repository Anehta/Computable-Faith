import Canon.Trade

/-! The two budgets are not added. The lower envelope uses no exchange,
a text route to the event, or both text routes. Using text only to settle
creation (at the same charge of two) never improves a budget. -/
namespace Canon.Exchange
open Menu Menu.Paths
open Logos Dual Scripture

def Fits (p : Bool) (n words lines : Nat) :=
  ∃ (xs : Selection) (y : Dual.Row), keep Repair.removed y = true ∧
    Paired xs y ∧ Clean p xs ∧ direct xs ≤ n ∧ xs.length ≤ words ∧ y.length ≤ lines

theorem reduction (p : Bool) (n words lines : Nat) :
    Fits p n words lines ↔ 24 ≤ n ∧ ∃ r u,
      cost p n r u ≤ words ∧ textPrice r u ≤ lines := by
  constructor
  · rintro ⟨xs,y,clean,ok,safe,cap,short,small⟩
    obtain ⟨commonIn,goal⟩ := (factor _ _ clean).mp ok
    obtain ⟨lo,sz⟩ := lowerBound p _ _ xs goal safe
    exact ⟨Nat.le_trans lo cap,rises y,unmade y,
      Nat.le_trans (Canon.Exchange.decreasing p _ _ cap) (Nat.le_trans sz short),
      Nat.le_trans (leastText commonIn) small⟩
  · rintro ⟨cap,r,u,sz,t⟩
    obtain ⟨xs,safe,dir,eq,sup⟩ := upperBound p n r u cap
    obtain ⟨clean,len,rval,uval⟩ := valid r u
    refine ⟨xs,text r u,clean,(factor _ _ clean).mpr ⟨?_,?_⟩,safe,dir,
      Nat.le_trans (Nat.le_of_eq eq) sz,Nat.le_trans (Nat.le_of_eq len) t⟩
    · exact fun _ h => List.mem_append_left _ h
    · rw [rval,uval]
      exact sup

def guard (p : Bool) (n w t : Nat) :=
  24 ≤ n ∧ ((525 ≤ t ∧ cost p n false false ≤ w) ∨
    (527 ≤ t ∧ cost p n true false ≤ w) ∨ (529 ≤ t ∧ cost p n true true ≤ w))

theorem frontier (p : Bool) (n words lines : Nat) :
    Fits p n words lines ↔ guard p n words lines := by
  rw [reduction,guard]
  have swap : cost p n true false ≤ cost p n false true := by
    cases p <;> simp only [cost,show false.toNat = 0 by rfl,show true.toNat = 1 by rfl,
      Bool.false_eq_true,if_false,if_true] <;> (repeat' split) <;> omega
  constructor
  · rintro ⟨k,(_|_),(_|_),sz,t⟩
    · exact ⟨k,Or.inl ⟨t,sz⟩⟩
    · exact ⟨k,Or.inr (Or.inl ⟨t,Nat.le_trans swap sz⟩)⟩
    · exact ⟨k,Or.inr (Or.inl ⟨t,sz⟩)⟩
    · exact ⟨k,Or.inr (Or.inr ⟨t,sz⟩)⟩
  · rintro ⟨k,⟨a,b⟩|⟨a,b⟩|⟨a,b⟩⟩
    · exact ⟨k,false,false,b,a⟩
    · exact ⟨k,true,false,b,a⟩
    · exact ⟨k,true,true,b,a⟩

theorem fewestDirect (p : Bool) (w t : Nat) :
    Fits p 24 w t ↔ (525 ≤ t ∧ 38 ≤ w) ∨ (527 ≤ t ∧ 35 ≤ w) ∨ (529 ≤ t ∧ 34 ≤ w) := by
  rw [frontier,guard]
  cases p <;> exact and_iff_right (Nat.le_refl 24)

theorem protectBoth (w t : Nat) :
    Fits true 31 w t ↔ (525 ≤ t ∧ 35 ≤ w) ∨ (527 ≤ t ∧ 32 ≤ w) := by
  rw [frontier]
  change (24 ≤ 31 ∧ ((525 ≤ t ∧ 35 ≤ w) ∨ (527 ≤ t ∧ 32 ≤ w) ∨
    (529 ≤ t ∧ 32 ≤ w))) ↔ _
  omega

end Canon.Exchange
