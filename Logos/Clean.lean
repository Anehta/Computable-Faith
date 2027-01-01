import Logos.Contexts

/-!
A precise repair problem, with an optimality certificate. No retained
clause by itself settles any labelled goal in either direction. Identical
formulas after renaming may not be counted under two labels. These tests
do not detect shared sources, synonyms missed by the index, or a covert
historical assumption expressed in different language.
-/
namespace Logos.Clean
open Logic Joint Scope Support Dual Directory Basis Repair

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

def NoSingle (s : Select) :=
  ∀ t ∈ allStudies, ∀ side i, s i → ¬ Consequence t.entry side (exactly [i])

def Unique (s : Select) :=
  ∀ p ∈ allLaws, ∀ q ∈ allLaws, s p.1 → s q.1 → p.2 = q.2 → p.1 = q.1

def Valid (s : Select) := NoSingle s ∧ Unique s

def atom : Expr → Nat
  | .atom k => k
  | .neg e => atom e
  | .arrow x _ | .both x _ | .either x _ => atom x

theorem owns {m : Nat} {e : Expr} (within : inside m e = true) :
    m.testBit (atom e) = true := by
  induction e with
  | atom => exact within
  | neg e h => exact h within
  | both x y a b | either x y a b | arrow x y a b =>
    exact a ((Bool.and_eq_true _ _).mp within).1

theorem from_bank {p : Clause} (mem : p ∈ allLaws) :
    ∃ b ∈ blocks, p ∈ bank b ∧ b.scope.testBit (atom p.2) = true := by
  obtain ⟨e,he,pc⟩ := List.mem_flatMap.mp mem
  obtain ⟨b,hb,em⟩ := List.mem_flatMap.mp (passed.listing.mem_iff.mpr he)
  have bp : p ∈ bank b := List.mem_flatMap.mpr ⟨e,em,pc⟩
  have h := List.all_eq_true.mp passed.tests b hb
  exact ⟨b,hb,bp,owns (List.all_eq_true.mp ((Bool.and_eq_true _ _).mp h).1 p bp)⟩

def cleaned (b : Block) := (bank b).filter (fun p => decide (p.1 ∉ removed))

def noRepeat (b : Block) :=
  (cleaned b).all fun p => (cleaned b).all fun q => decide (p.2 = q.2 → p.1 = q.1)

theorem internal : blocks.all noRepeat = true := by decide

theorem no_duplicates : Unique main := by
  intro p hp q hq active first same
  obtain ⟨b,hb,inB,hit⟩ := from_bank hp
  obtain ⟨a,ha,inA,touch⟩ := from_bank hq
  rw [← same] at touch
  have eq : a = b := Classical.byContradiction fun ne =>
    Scope.disjoint passed.split hb ha ne hit touch
  subst a
  have pass := List.all_eq_true.mp internal _ hb
  have one : p ∈ cleaned b := List.mem_filter.mpr ⟨inB,decide_eq_true (show p.1 ∉ removed from active)⟩
  have two : q ∈ cleaned b := List.mem_filter.mpr ⟨inA,decide_eq_true (show q.1 ∉ removed from first)⟩
  exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp pass _ one) _ two) same

theorem repaired : Valid main :=
  ⟨fun _ ht side i => single_never_enough ht side i,no_duplicates⟩

theorem direct_must_go {s : Select} (ok : NoSingle s) {i : Label} (hi : i ∈ direct) :
    ¬ s i := by
  have mem : [i] ∈ allRows := by
    have all : [i] ∈ allRows.filter (fun r => decide (r.length ≤ 1)) := by
      rw [Repair.singles]
      simp only [direct,List.mem_cons,List.not_mem_nil,or_false] at hi
      rcases hi with rfl|rfl|rfl|rfl <;> decide
    exact (List.mem_filter.mp all).1
  obtain ⟨t,ht,hm⟩ := List.mem_flatMap.mp mem
  have h := ok t ht
  obtain ⟨b,hb,tb⟩ := List.mem_flatMap.mp ht
  intro take
  rcases List.mem_append.mp hm with left|right
  · exact h true i take ((every_choice hb tb true _).1.mpr ⟨[i],left,fun _ x => x⟩)
  · exact h false i take ((every_choice hb tb false _).1.mpr ⟨[i],right,fun _ x => x⟩)

theorem pairs {s : Select} (ok : Unique s) :
    (¬ s ("R04",1) ∨ ¬ s ("R05",1)) ∧ (¬ s ("R06",1) ∨ ¬ s ("R05",2)) := by
  constructor
  · by_cases h : s ("R04",1)
    · right; intro a
      have e : ("R04",1) = ("R05",1) :=
        ok allLaws[229] (List.getElem_mem _) allLaws[231] (List.getElem_mem _) h a rfl
      exact (by decide : ("R04",1) ≠ ("R05",1)) e
    · exact .inl h
  · by_cases h : s ("R06",1)
    · right; intro a
      have e : ("R06",1) = ("R05",2) :=
        ok allLaws[0] (List.getElem_mem _) allLaws[232] (List.getElem_mem _) h a rfl
      exact (by decide : ("R06",1) ≠ ("R05",2)) e
    · exact .inl h

theorem six {xs ys : Row} (nd : xs.Nodup) (sub : ∀ k ∈ xs, k ∈ ys) :
    xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons k ks ih =>
    obtain ⟨fresh,rest⟩ := List.nodup_cons.mp nd
    have used := sub _ (.head _)
    have less := ih (ys := ys.erase k) rest fun i hi =>
      (List.mem_erase_of_ne (show i ≠ k from fun eq => fresh (eq ▸ hi))).mpr
        (sub i (.tail _ hi))
    rw [List.length_erase_of_mem used] at less
    have := List.length_pos_of_mem used
    rw [List.length_cons];omega

theorem lower_bound (xs : Row) (ok : Valid (retain xs)) : 6 ≤ xs.length := by
  have all (i) (hi : i ∈ direct) : i ∈ xs :=
    Classical.byContradiction (direct_must_go ok.1 hi)
  have more (i j : Label) (hi : ¬ retain xs i) (hj : ¬ retain xs j)
      (nd : (i::j::direct).Nodup) : 6 ≤ xs.length := by
    apply six nd
    intro k mem
    rcases List.mem_cons.mp mem with rfl|m
    · exact Classical.byContradiction hi
    rcases List.mem_cons.mp m with rfl|m
    · exact Classical.byContradiction hj
    · exact all _ m
  obtain ⟨a,b⟩ := pairs ok.2
  rcases a with a|a <;> rcases b with b|b <;> exact more _ _ a b (by decide)

theorem optimum :
    Valid main ∧ removed.length = 6 ∧
    (∀ v, Accepts main allLaws v ↔ Accepts raw allLaws v) ∧
    ∀ xs, Valid (retain xs) → 6 ≤ xs.length :=
  ⟨repaired,rfl,equivalent,lower_bound⟩

end Logos.Clean
