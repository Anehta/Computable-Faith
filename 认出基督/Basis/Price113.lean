import Basis.JointPrice
import Basis.Price107

namespace Basis.Price113
open Thrones Fusion Plain Canon.Existence
open JointPrice (Fee)
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

def asksFor (b : Bundle) : Fee → Prop
  | .old k => Plain.use b.v k
  | .label i => Thrones.read b.m i
  | .person => Join.align (test b)
  | .right => Join.reign (test b)

def core := plan.map Fee.old ++ edges.map Fee.label ++ [Fee.right]
def offered := keys.map Fee.old ++ edges.map Fee.label ++ [Fee.right,Fee.person]

theorem bill : core.length = 112 ∧ offered.length = 124 := by
  simp [core,offered,Plain.bill,counted,Thrones.bill.1]

theorem once : core.Nodup := by
  have n : (plan.map Fee.old).Nodup := by
    apply List.pairwise_map.mpr
    simpa [List.Nodup] using Plain.once
  rw [core,List.append_assoc]
  unfold List.Nodup
  rw [List.pairwise_append]
  refine ⟨n,(by decide),?_⟩
  intro i m j g
  obtain ⟨k,_,rfl⟩ := List.mem_map.mp m
  intro eq
  subst j
  simp at g

theorem available (i : Fee) : i ∈ offered := by
  cases i with
  | old k => simp [offered,everything]
  | label l => simp [offered,Thrones.bill.2.2.1 l]
  | _ => simp [offered]

theorem work (b : Bundle) (h : assumeAll b.v) (r : Join.reign (test b))
    (e : allows b.m edges) : goal b := by
  have full := ready _ h
  have history : Warrant.tenure b.v.a.throne b.v.a.jesus :=
    ⟨_,full .t21⟩
  have known := registry b.m (roll b) b.person history
    (fun t p g => by simp [roll,g]) e
  exact ⟨full,⟨known.1,h .lordName (by decide) _ (full .t25).2.1.1⟩,
    fun i _ => r _ _ (full .t21 _ (h .arrive (by decide))) ((full .t20).1 i)⟩

theorem solve : Canon.Enough asksFor goal core := by
  intro b h
  refine work b (fun i m => h (.old i) ?_) (h .right ?_) (fun i m => h (.label i) ?_)
  · simp [core,Plain.mem,m]
  · simp [core]
  · simp [core,m]

abbrev extension (v : Setting) : Bundle where
  v := v
  R := Unit
  m _ := ()
  X := Unit
  person _ := ()
  candidate := ()
  other _ _ := none
  authority _ _ := True
  reply _ := False

theorem key_price (xs : List Fee) (ok : Canon.Enough asksFor goal xs)
    (k : Key) (h : k ∈ plan) : Fee.old k ∈ xs := by
  obtain ⟨v,no,hv⟩ := negative k ((Plain.mem _).mp h)
  apply Classical.byContradiction
  intro missing
  apply no
  refine (ok (extension v) ?_).1
  intro i m
  cases i with
  | old j => exact hv j (fun e => missing (e ▸ m))
  | label i => cases i <;> rfl
  | person => rfl
  | right => exact fun _ _ _ _ => trivial

theorem already (v : Setting) (h : Ready v) (k : Key) : Plain.use v k := by
  by_cases a : Plain.active k = true
  · exact Plain.weaker v (fun i _ => Weaker.cheaper v i (fun j _ => h j)) k a
  have m : k ≠ .meet := by rintro rfl; exact a (by decide)
  have b : k ≠ .bare := by rintro rfl; exact a (by decide)
  have r : k ≠ .revere := by rintro rfl; exact a (by decide)
  have t : k ≠ .keepBody := by rintro rfl; exact a (by decide)
  simpa only [Plain.use,m,b,r,t,↓reduceIte] using Weaker.cheaper v k (fun j _ => h j)

theorem role_price (xs : List Fee) (ok : Canon.Enough asksFor goal xs)
    (i : Link) : Fee.label i ∈ xs := by
  apply Classical.byContradiction
  intro missing
  let s := edges.erase i
  have h : goal (scene s) := by
    apply ok
    intro j m
    cases j with
    | old k => exact already _ (background s).1 k
    | person => exact (background s).2.1
    | right => exact (background s).2.2
    | label l =>
      have ne : l ≠ i := fun e => missing (e ▸ m)
      exact allowed s l ((List.mem_erase_of_ne ne).mpr (Thrones.bill.2.2.1 l))
  exact Thrones.bill.2.1.not_mem_erase ((value s).mp h (Thrones.bill.2.2.1 i))

abbrev denied : Bundle := {scene edges with authority := fun _ _ => False}

theorem right_price (xs : List Fee) (ok : Canon.Enough asksFor goal xs) :
    Fee.right ∈ xs := by
  apply Classical.byContradiction
  intro missing
  have h : goal denied := by
    apply ok
    intro j m
    cases j with
    | old k => exact already _ (background edges).1 k
    | person => rfl
    | label i => exact allowed edges i (Thrones.bill.2.2.1 i)
    | right => exact (missing m).elim
  exact h.2.2 Variant.i1 (Or.inr rfl)

theorem exact (xs : List Fee) : Canon.Enough asksFor goal xs ↔ core ⊆ xs := by
  constructor
  · intro h i m
    cases i with
    | old k =>
      apply key_price xs h k
      simpa [core] using m
    | person => simp [core] at m
    | label i => exact role_price xs h i
    | right => exact right_price xs h
  · exact fun sub b h => solve b (fun i m => h i (sub m))

theorem optimum (ys : List Fee) (h : Canon.Enough asksFor goal ys) :
    112 ≤ ys.length ∧ (ys.length ≤ 112 → ys.Perm core) := by
  rw [← bill.1]
  exact Canon.compare once ((exact _).mp h)

theorem withExistence :
    Canon.Enough (law asksFor) (actual goal) (includeA0 core) ∧
    (includeA0 core).length = 113 ∧
    ∀ xs, Canon.Enough (law asksFor) (actual goal) xs → 113 ≤ xs.length := by
  have proof := minimum solve (fun xs h => Canon.compare once ((exact _).mp h) |>.1)
  rwa [bill.1] at proof

end Basis.Price113
