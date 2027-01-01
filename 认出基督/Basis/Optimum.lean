import Basis.LowerA
import Basis.LowerB
import Basis.LowerC
import Basis.LowerD
import Basis.LowerE
import Basis.LowerF
import Basis.FocusOne
import Basis.FocusTwo
import Basis.FocusThree
import Basis.FocusFour

/-! Complete classification of the adequate lists for each single question
within the active 107. Repetitions are allowed. An irredundant *set* is
identified up to two inclusions. The cost theorem is for list length. -/
namespace Basis.Focus
open Canon.Free Plain
set_option maxRecDepth 4096
set_option maxHeartbeats 5200000

def listed (t : Item) (xs : List Key) :=
  xs = route t ∨ (t = .t06 ∧ xs = other6) ∨ (t = .t28 ∧ xs = second)

def contains (t : Item) (xs : List Key) :=
  route t ⊆ xs ∨ (t = .t06 ∧ other6 ⊆ xs) ∨ (t = .t28 ∧ second ⊆ xs)

theorem succeeds (t : Item) : deduces t (route t) := by
  cases t
  · exact small01
  · exact small02
  · exact small03
  · exact small04
  · exact small05
  · exact small06
  · exact small07
  · exact small08
  · exact small09
  · exact small10
  · exact small11
  · exact small12
  · exact small13
  · exact small14
  · exact small15
  · exact small16
  · exact small17
  · exact small18
  · exact small19
  · exact small20
  · exact small21
  · exact small22
  · exact small23
  · exact small24
  · exact small25
  · exact small26
  · exact small27
  · exact small28
  · exact small29
  · exact small30
  · exact small31

theorem test (t : Item) (xs : List Key) (p : xs ⊆ plan) :
    deduces t xs ↔ contains t xs := by
  constructor
  · intro h
    cases t
    · exact .inl (need01 xs h p)
    · exact .inl (need02 xs h p)
    · exact .inl (need03 xs h p)
    · exact .inl (need04 xs h p)
    · exact .inl (need05 xs h p)
    · exact (need06 xs h p).imp_right (fun z => .inl ⟨rfl,z⟩)
    · exact .inl (need07 xs h p)
    · exact .inl (need08 xs h p)
    · exact .inl (need09 xs h p)
    · exact .inl (need10 xs h p)
    · exact .inl (need11 xs h p)
    · exact .inl (need12 xs h p)
    · exact .inl (need13 xs h p)
    · exact .inl (need14 xs h p)
    · exact .inl (need15 xs h p)
    · exact .inl (need16 xs h p)
    · exact .inl (need17 xs h p)
    · exact .inl (need18 xs h p)
    · exact .inl (need19 xs h p)
    · exact .inl (need20 xs h p)
    · exact .inl (need21 xs h p)
    · exact .inl (need22 xs h p)
    · exact .inl (need23 xs h p)
    · exact .inl (need24 xs h p)
    · exact .inl (need25 xs h p)
    · exact .inl (need26 xs h p)
    · exact .inl (need27 xs h p)
    · exact (need28 xs h p).imp_right (fun z => .inr ⟨rfl,z⟩)
    · exact .inl (need29 xs h p)
    · exact .inl (need30 xs h p)
    · exact .inl (need31 xs h p)
  · rintro (a|⟨rfl,b⟩|⟨rfl,c⟩)
    · exact larger t (succeeds t) a
    · exact larger _ small06x b
    · exact larger _ small28x c

theorem inventory (t : Item) (xs : List Key) (h : listed t xs) :
    xs ⊆ plan ∧ xs.Nodup ∧ deduces t xs ∧ (route t).length ≤ xs.length := by
  have cv {ys : List Key} (a : ∀ i ∈ ys, active i = true) : ys ⊆ plan :=
    fun k m => (mem k).mpr (a _ m)
  rcases h with rfl|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact ⟨cv (valid t).2,(valid t).1,succeeds t,Nat.le_refl _⟩
  · exact ⟨cv costs.2.2.2.1,costs.1,small06x,by decide⟩
  · exact ⟨cv valid2.2.2,valid2.1,small28x,Nat.le_of_eq valid2.2.1.symm⟩

theorem all_routes (t : Item) (xs : List Key) (p : xs ⊆ plan) :
    deduces t xs ↔ ∃ ys, listed t ys ∧ ys ⊆ xs := by
  constructor
  · intro ok
    rcases (test t xs p).mp ok with d|⟨rfl,d⟩|⟨rfl,d⟩
    · exact ⟨_,.inl rfl,d⟩
    · exact ⟨_,.inr (.inl ⟨rfl,rfl⟩),d⟩
    · exact ⟨_,.inr (.inr ⟨rfl,rfl⟩),d⟩
  · rintro ⟨ys,u,g⟩
    exact larger _ (inventory _ _ u).2.2.1 g

theorem shortest (t : Item) (xs : List Key) (p : xs ⊆ plan) (h : deduces t xs) :
    (route t).length ≤ xs.length ∧
    (xs.length ≤ (route t).length → ∃ ys, listed t ys ∧ xs.Perm ys) := by
  obtain ⟨ys,y,m⟩ := (all_routes t xs p).mp h
  obtain ⟨_,n,_,low⟩ := inventory t ys y
  obtain ⟨le,eq⟩ := Canon.compare n m
  exact ⟨Nat.le_trans low le,fun a => ⟨ys,y,eq (Nat.le_trans a low)⟩⟩

theorem antichain (t : Item) (xs ys : List Key) (a : listed t xs)
    (b : listed t ys) (m : xs ⊆ ys) : xs = ys := by
  rcases a with rfl|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · rcases b with rfl|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · rfl
    · exact (costs.2.2.2.2.1 m).elim
    · exact ((by decide : ¬ route .t28 ⊆ second) m).elim
  · rcases b with rfl|⟨_,rfl⟩|⟨e,_⟩
    · exact (costs.2.2.2.2.2 m).elim
    · rfl
    · cases e
  · rcases b with rfl|⟨e,_⟩|⟨_,rfl⟩
    · exact ((by decide : ¬ second ⊆ route .t28) m).elim
    · cases e
    · rfl

def irredundant (t : Item) (xs : List Key) :=
  deduces t xs ∧ ∀ ys, ys ⊆ xs → deduces t ys → xs ⊆ ys

theorem minimal (t : Item) (xs : List Key) (p : xs ⊆ plan) :
    irredundant t xs ↔ ∃ ys, listed t ys ∧ xs ⊆ ys ∧ ys ⊆ xs := by
  constructor
  · rintro ⟨h,e⟩
    obtain ⟨ys,a,s⟩ := (all_routes t xs p).mp h
    exact ⟨ys,a,e ys s (inventory _ _ a).2.2.1,s⟩
  · rintro ⟨ys,a,i,j⟩
    refine ⟨larger _ (inventory _ _ a).2.2.1 j,?_⟩
    intro zs s h
    obtain ⟨ws,b,q⟩ := (all_routes t zs (List.Subset.trans s p)).mp h
    have r := antichain t ws ys b a (List.Subset.trans q (List.Subset.trans s i))
    subst ws
    exact List.Subset.trans i q

end Basis.Focus
