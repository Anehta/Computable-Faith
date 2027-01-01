import Canon.EightyFive

/-! Keep both gains. When at most 22 old articles are used directly,
include the five tests in place of no. 08 and still allow a prescribed
number of recognition guarantees to be set aside. -/
namespace Canon.Persons
open Free (Data Item)
open Menu (Choice)
open Life (Account)
open Sovereignty (Scene Clause read desired allKeys)
open Logos
open Sovereignty (keys remaining kept unpack Cell cells multiply)
open Menu.Paths (Selection catalog)
set_option maxRecDepth 12288
set_option maxHeartbeats 24000000
set_option synthInstance.maxSize 4096

open Menu.Paths (Clean direct)
open Links (Pack size)
open Sovereignty (Policy legalAgain Way charge Doctrine Robust ResilientBudget lossCost)

def listFor (b : Policy) (x : Selection) (r : Pack) := keys ⟨b,x,r⟩
def Survives (b : Policy) (x : Selection) (r : Pack) (l : List Mark) (k : Nat) :=
  ∀ u : List Way, u.length ≤ k → Solution (listFor b x (Sovereignty.remove r u)) l

def Budget22 (b : Policy) (g : Bool) (k w : Nat) :=
  ∃ x r l, Sovereignty.legal r ∧ Survives b x r l k ∧ Clean g x ∧
    direct x ≤ 22 ∧ x.length + size r + charge b + l.length + 1 ≤ w

variable {b : Policy} {x : Selection} {r : Pack} {l : List Mark} {k : Nat}

theorem contains (b : Policy) (x : Selection) (r : Pack) (t : Item) :
    item t ∈ listFor b x r ↔ Choice.item t ∈ x :=
  Sovereignty.picked ⟨b,x,r⟩ (item t)

theorem transfer (ok : Sovereignty.legal r) :
    Solution (listFor b x r) l ↔ Doctrine b (.item .t08 :: x) r ∧
      (.item .t08 ∈ x ∨ (four ⊆ l ∧ (Mark.sender ∈ l ∨ .item .t22 ∈ x))) := by
  have valid : listFor b x r ⊆ allKeys :=
    (Sovereignty.inMenu ⟨b,x,r⟩).mpr ok
  rw [criterion _ _ valid,test,contains,contains,← Sovereignty.flat ⟨b,.item .t08 :: x,r⟩]
  rfl

theorem together (ok : Sovereignty.legal r) :
    Survives b x r l k ↔ Robust b (.item .t08 :: x) r k ∧
      (.item .t08 ∈ x ∨ (four ⊆ l ∧ (Mark.sender ∈ l ∨ .item .t22 ∈ x))) := by
  constructor
  · intro h
    exact ⟨fun u low => ((transfer (legalAgain ok u)).mp (h u low)).1,
      ((transfer (legalAgain ok [])).mp (h [] (Nat.zero_le _))).2⟩
  exact fun h u e => (transfer (legalAgain ok u)).mpr ⟨h.1 u e,h.2⟩

theorem move8 (sub : x ⊆ Choice.item .t08 :: (x.filter fun c => decide (c ≠ .item .t08)))
    (r : Pack) (b : Policy) (k : Nat) (h : Robust b x r k) :
    Robust b (.item .t08 :: (x.filter fun c => decide (c ≠ .item .t08))) r k :=
  fun u small m old => h u small m (fun t mem => old t (sub mem))

theorem needFive (ok : Sovereignty.legal r) (low : direct x ≤ 22) (h : Survives b x r l k) :
    5 ≤ l.length := by
  obtain ⟨d,t⟩ := (together ok).mp h
  have base := d [] (Nat.zero_le _)
  rw [Sovereignty.sameWhenNone] at base
  have absent8 : Choice.item .t08 ∉ x := by
    intro m
    have goal : Doctrine b x r := fun w accept =>
      base w (fun c hc => (List.mem_cons.mp hc).elim
        (fun eq => accept c (eq.symm ▸ m)) (accept c))
    have budget : Sovereignty.Budget b false 22 (x.length + size r + charge b) :=
      ⟨x,r,ok,goal,fun e => (Bool.false_ne_true e).elim,low,Nat.le_refl _⟩
    have z := ((Sovereignty.formula _ _ _ _).mp budget).1
    have top : Sovereignty.saved b ≤ 1 := by unfold Sovereignty.saved; cases b.share || b.inherent <;> decide
    omega
  have absent22 : Choice.item .t22 ∉ x := by
    intro m
    have older := ((Sovereignty.criterion _ _ _ ok).mp base).1
    have fixed : Enough Menu.law Menu.Full (.item .t08 :: x) := by
      intro w use
      exact older w (fun t ht => (List.mem_cons.mp ht).elim
        (fun e => use _ (List.mem_cons_of_mem _ (e.symm ▸ m))) (use t))
    have a := (Menu.Paths.lower (protect := false) fixed (fun e => (Bool.false_ne_true e).elim)).1
    have eq : direct (.item .t08 :: x) = direct x + 1 := rfl
    omega
  obtain ⟨inc,step⟩ := t.resolve_left absent8
  have s := step.resolve_right absent22
  have all : five ⊆ l := by simp [five,four,List.cons_subset] at inc ⊢;exact ⟨inc.1,inc.2.1,s,inc.2.2⟩
  exact (Canon.compare inventory.1 all).1

theorem cut {x : Selection} (m : Choice.item .t08 ∈ x) :
    let y := x.filter fun c => decide (c ≠ .item .t08)
    x ⊆ .item .t08 :: y ∧ y ⊆ x ∧ y.length+1 ≤ x.length ∧ direct y + 1 ≤ direct x := by
  let f := fun c : Choice => decide (c ≠ .item .t08)
  have small (ys : Selection) :
      (ys.filter f).length ≤ ys.length ∧ direct (ys.filter f) ≤ direct ys :=
    ⟨List.length_filter_le _ _,(List.filter_sublist ys (p:=f)).filter Menu.Paths.isArticle |>.length_le⟩
  refine ⟨?_,fun _ e => (List.mem_filter.mp e).1,?_⟩
  · intro c hc
    by_cases e : c = .item .t08
    · exact List.mem_cons.mpr (Or.inl e)
    exact List.mem_cons_of_mem _ (List.mem_filter.mpr ⟨hc,decide_eq_true e⟩)
  obtain ⟨u,v,rfl⟩ := List.append_of_mem m
  have a := small u
  have c := small v
  change ((u ++ Choice.item .t08 :: v).filter f).length + 1 ≤ _ ∧
    direct ((u ++ Choice.item .t08 :: v).filter f) + 1 ≤ _
  have j : (Choice.item .t08 :: v).filter f = v.filter f := by simp [f]
  simp only [direct,List.filter_append,j,List.length_append,List.length_cons] at *
  rw [show List.filter Menu.Paths.isArticle (Choice.item .t08 :: v) =
    Choice.item .t08 :: v.filter Menu.Paths.isArticle by rfl,List.length_cons]
  omega

theorem exchange (b : Policy) (g : Bool) (k w : Nat) :
    Budget22 b g k (w+5) ↔ ResilientBudget b k g 23 w := by
  constructor
  · rintro ⟨x,r,l,ok,done,p,d,c⟩
    have n := needFive ok d done
    have direct8 : direct (.item .t08 :: x) = direct x + 1 := rfl
    refine ⟨.item .t08 :: x,r,ok,((together ok).mp done).1,?_,by omega,?_⟩
    · intro e
      simpa using p e
    rw [List.length_cons];omega
  rintro ⟨x,r,ok,h,p,d,c⟩
  have a := h [] (Nat.zero_le _)
  rw [Sovereignty.sameWhenNone] at a
  have taken := Menu.main ((Sovereignty.criterion _ _ _ ok).mp a).1 .t08 (by decide)
  have m := (List.mem_cons.mp taken).resolve_left (by decide)
  obtain ⟨u,s,j,q⟩ := cut m
  refine ⟨x.filter fun c => decide (c ≠ .item .t08),r,five,ok,
    (together ok).mpr ⟨move8 u r b k h,Or.inr ⟨by decide,Or.inl (by decide)⟩⟩,
    fun e => ⟨fun a => (p e).1 (s a),fun a => (p e).2 (s a)⟩,by omega,?_⟩
  rw [inventory.2.1];omega

theorem reserve (k w : Nat) :
    (Budget22 Sovereignty.common true k w ↔ k < 4 ∧ 48 + lossCost k ≤ w) ∧
    (Budget22 Sovereignty.natural true k w ↔ k < 4 ∧ 46 + lossCost k ≤ w) := by
  by_cases h : 5 ≤ w
  · obtain ⟨u,rfl⟩ := show ∃ v, w = v+5 from ⟨w-5,by omega⟩
    rw [exchange,exchange,Sovereignty.holdWeak,Sovereignty.holdStrong]
    omega
  have tiny (b : Policy) : ¬ Budget22 b true k w := by
    rintro ⟨_,_,_,ok,yes,_,d,c⟩
    have j := needFive ok d yes
    omega
  exact ⟨⟨fun p => (tiny _ p).elim,fun e => by omega⟩,
    ⟨fun p => (tiny _ p).elim,fun e => by omega⟩⟩

end Canon.Persons
