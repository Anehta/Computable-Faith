import Basis.Sincerity
import Basis.RefundCost

/-! Reverse the 82 charges. Information about the source document is
held fixed. Independently chosen world-data are still free. -/
namespace Basis.Passion
open Canon.Free Short Previous
open Inverse (mark)
set_option maxHeartbeats 6200000
set_option maxRecDepth 4096

def keepExtra := retained.filter (fun k => decide (mark k = .extra))
def debt := Check.indexing :: keepExtra.map Check.retained
theorem more (k) :
    k ∈ keepExtra ↔ k ∈ menu ∧ k ∉ sceneKeys ∧ mark k = .extra := by
  simp [keepExtra,mem,and_assoc]

theorem sum : keepExtra.length = 33 ∧ debt.length = 34 ∧ debt ⊆ bill := by
  refine ⟨rfl,rfl,?_⟩
  intro k m
  rcases List.mem_cons.mp m with rfl|t
  · exact List.mem_append.mpr (.inl (by decide))
  obtain ⟨x,y,rfl⟩ := List.mem_map.mp t
  exact List.mem_append.mpr (.inr (List.mem_map.mpr
    ⟨_,((List.mem_filter.mp y).1),rfl⟩))

variable (v : Setting)
theorem interruption (f : fragment (page v accepted)) : death v := by
  have a : v.a.jesus = v.a.word := (fifth f).1
  change ¬v.a.lives v.a.jesus v.a.died
  rw [a]
  exact (f .t15 (by decide)).2.2.2.2.2

theorem bring (d : clock v) (n : death v) (f : fragment v) :
    fragment (page v accepted) := by
  have s := scene v d n
  have h05 : (page v accepted).a.goal .t05 := fifth (v := v) f
  have h15 := Derive.p15 (page v accepted) h05 (s .governor (by decide))
    (s .crucifixion (by decide)) (s .death (by decide)) (s .grave (by decide))
    (s .prisoner (by decide)) (s .toCross (by decide)) (s .toDeath (by decide))
    (s .toBurial (by decide)) (s .sameVictim (by decide)) (s .later (by decide))
    (s .deathIndex (by decide)) (s .trulyDead (by decide))
  have h16 : (page v accepted).a.goal .t16 := by
    obtain ⟨p,e,_,_,_,_,a,b⟩ := f .t16 (by decide)
    subst p
    exact ⟨_,rfl,h15.1.2.2.1.2,(aim v _).mpr rfl,h15.1.2.2.2.1,h15.1.2.2.2.2,a,b⟩
  intro i m
  cases i with
  | t15 => exact h15
  | t16 => exact h16
  | _ => exact f _ m

theorem balance (w : Setting × Reading) :
    (∀ j ∈ bill, paid w j) ↔ goal w ∧ ∀ j ∈ debt, paid w j := by
  constructor
  · exact fun h => ⟨select w h,fun j m => h j (sum.2.2 m)⟩
  · obtain ⟨u,c⟩ := w
    rintro ⟨f,e⟩
    have same := rightReading u c f
    subst c
    have d : clock u := e .indexing (List.mem_cons_self _ _)
    have n := interruption u f
    have p : allows (page u accepted) menu := by
      refine (Refund.balance _).mpr ⟨f,?_⟩
      intro i a m
      by_cases r : i ∈ sceneKeys
      · exact scene _ d n i r
      · apply (unchanged _ _ r).mpr
        have l := (more _).mpr ⟨m,r,a⟩
        exact e (.retained i) (List.mem_cons_of_mem _
          (List.mem_map.mpr ⟨i,l,rfl⟩)) r
    intro i l
    rcases List.mem_append.mp l with m|m
    · simp only [five,List.mem_cons,List.not_mem_nil,or_false] at m
      rcases m with rfl|rfl|rfl|rfl|rfl <;> first | rfl | exact d | exact n
    obtain ⟨k,y,rfl⟩ := List.mem_map.mp m
    exact fun z => (unchanged _ _ z).mp (p _ ((mem _).mp y).1)

def gap (j : Check) := ∃ w, goal w ∧ ¬paid w j ∧ ∀ i ∈ bill, i ≠ j → paid w i

theorem extras (k) (m : k ∈ keepExtra) : gap (.retained k) := by
  obtain ⟨a,b,z⟩ := (more k).mp m
  obtain ⟨u,f,no,rest⟩ := Refund.extra_loss a z
  have h : allows u sceneKeys := fun i p =>
    rest _ (counts.2.2.2 p) (fun y => b (y ▸ p))
  obtain ⟨d,n,_⟩ := forward _ h
  refine ⟨(u,accepted),bring u d n f,fun e => no ((old_pass u h k).mpr (e b)),?_⟩
  intro j l ne
  rcases List.mem_append.mp l with t|t
  · simp only [five,List.mem_cons,List.not_mem_nil,or_false] at t
    rcases t with rfl|rfl|rfl|rfl|rfl <;> first | rfl | exact d | exact n
  obtain ⟨i,y,rfl⟩ := List.mem_map.mp t
  exact fun _ => (old_pass _ h _).mp
    (rest _ ((mem _).mp y).1 (fun e => ne (congrArg Check.retained e)))

end Basis.Passion
