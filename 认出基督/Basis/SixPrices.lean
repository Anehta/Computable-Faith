import Basis.Answer84
namespace Basis.DirectText
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200
open Variant

/-- Undoing the 84-question revision costs six original statements. -/
def discarded := [Key.toCross,Key.toDeath,Key.toBurial,Key.sameVictim,Key.later,Key.deathIndex]

theorem disc : discarded.length = 6 ∧ discarded.Nodup ∧ discarded ⊆ CloseRead.menu := by
  refine ⟨rfl,by decide,?_⟩
  intro k m
  simp only [discarded,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem undo (v) :
    CloseRead.accept v CloseRead.menu ↔ accept v menu ∧ CloseRead.accept v discarded := by
  constructor
  · exact fun h => ⟨before _ h,fun i g => h _ (disc.2.2 g)⟩
  rintro ⟨a,b⟩
  apply (CloseRead.balance _).mpr
  refine ⟨all _ a,?_⟩
  intro i h
  by_cases m : i ∈ discarded
  · exact b i m
  have d : i ∉ omitKeys := by
    simp only [discarded,omitKeys,List.mem_cons,List.not_mem_nil,or_false,not_or] at m ⊢
    exact ⟨m.1,m.2.1,m.2.2.1,m.2.2.2.2.2⟩
  have u : i ∉ replaced := by
    simp only [replaced,List.mem_cons,List.not_mem_nil,or_false]
    rintro (rfl|rfl|rfl)
    · exact m (by decide)
    · exact m (by decide)
    · exact absurd h (by rw [CloseRead.items]; decide)
  rw [← unchanged _ _ u]
  exact a i ((mem _).mpr ⟨((CloseRead.contains _).mp h).1,d⟩)

def plus (k : Key) := if k = .deathIndex then 1 else 0
def links (k : Key) (x y : Nat) :=
  (1 ≤ x ∧ y = x+1 ∧ y ≤ 4 ∧
    (x = 1 → k ≠ .toCross) ∧ (x = 2 → k ≠ .toDeath) ∧ (x = 3 → k ≠ .toBurial)) ∨
  (k = .sameVictim ∧ x = 4 ∧ y = 5) ∨ (k = .later ∧ x = 1 ∧ y = 1)
abbrev variant (k : Key) : Setting := {good with
  hand := links k
  a := {scene bright False with tick := fun x => x + plus k}}

theorem noneOfSix (k) (m : k ∈ discarded) :
    ¬CloseRead.check (variant k) k := by
  simp only [discarded,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl
  · change ¬links .toCross 1 2
    unfold links; decide
  · change ¬links .toDeath 2 3
    unfold links; decide
  · change ¬links .toBurial 3 4
    unfold links; decide
  · intro h
    have b : some J = none := h 4 5 (.inr (.inl ⟨rfl,rfl,rfl⟩))
    contradiction
  · intro h
    have b : (1:Nat) < 1 := h 1 1 (.inr (.inr ⟨rfl,rfl,rfl⟩))
    exact Nat.lt_irrefl _ b
  · exact (by decide : (4:Nat) ≠ 3)

theorem otherSix (k) (j) (p : j ≠ k) : CloseRead.check (variant k) j := by
  have b : CloseRead.check good j := Joined88.haveAll (.assumption j)
  by_cases i0 : j = .toCross
  · subst j
    change links k 1 2
    exact .inl ⟨by decide,rfl,by decide,fun _ => Ne.symm p,by simp,by simp⟩
  by_cases i1 : j = .toDeath
  · subst j
    change links k 2 3
    exact .inl ⟨by decide,rfl,by decide,by simp,fun _ => Ne.symm p,by simp⟩
  by_cases i2 : j = .toBurial
  · subst j
    change links k 3 4
    exact .inl ⟨by decide,rfl,by decide,by simp,by simp,fun _ => Ne.symm p⟩
  by_cases i3 : j = .deathIndex
  · subst j
    change 3 + plus k = 3
    simp [plus,Ne.symm p]
  by_cases i4 : j = .trulyDead
  · subst j
    intro q _ _ g
    change false = true ∨ (q = J ∧ 1 ≤ 3 + plus k ∧ 3 + plus k ≠ 3 ∧ 3 + plus k ≠ 4) at g
    rcases g with g|⟨_,_,n,m⟩
    · contradiction
    unfold plus at n m
    split at n
    · rename_i e; exact m (by rw [if_pos e])
    · exact n rfl
  by_cases i5 : j = .sameVictim
  · subst j
    intro x y a
    rcases a with ⟨a,t,z,_⟩|⟨e,_,_⟩|⟨_,rfl,rfl⟩
    · exact b x y ⟨a,t,z⟩
    · exact (p e.symm).elim
    · rfl
  by_cases i6 : j = .later
  · subst j
    change ∀ x y : Nat, links k x y → x + plus k < y + plus k
    intro x y a
    rcases a with ⟨_,t,_⟩|⟨_,rfl,rfl⟩|⟨e,_,_⟩
    · omega
    · omega
    · exact (p e.symm).elim
  by_cases i7 : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from b) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  cases j <;> rename_i u <;> cases u <;> first | exact b | contradiction

end Basis.DirectText
