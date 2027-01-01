import Canon.TextCost

/-! For each of the four possible contributions from the text, find the
exact minimum number of 53-menu clauses, at any cap on direct admissions. -/
namespace Canon.Exchange
open Menu Menu.Paths

def cost (p : Bool) (n : Nat) (r u : Bool) :=
  if n ≤ 24 then (if r then 35 else 38) - u.toNat
  else if p then (if n = 25 then 36 else 35) - 3 * r.toNat
  else if n = 25 then (if r then 32 else 33) - u.toNat
  else if n = 26 then 31 - r.toNat
  else if n = 27 then 30 - r.toNat else 29

def route (p : Bool) (n : Nat) (r u : Bool) :=
  if n ≤ 24 then (if u then 67 else 81)
  else if p then (if n = 25 then 53 else 52)
  else if n = 25 then
    (if r then (if u then 61 else 75) else (if u then 59 else 73))
  else if n = 26 then (if r then 47 else 45)
  else if r then 46 else if n = 27 then 43 else 42

def reduced (r u : Bool) (xs : Selection) :=
  xs.filter fun i => decide (i ∉ help r u)
def shortest (p : Bool) (n : Nat) (r u : Bool) :=
  reduced r u catalog[route p n r u]!

set_option maxRecDepth 8192
set_option maxHeartbeats 18000000
set_option synthInstance.maxSize 4096

theorem decreasing {n k : Nat} (p r u : Bool) (le : n ≤ k) :
    cost p k r u ≤ cost p n r u := by
  cases p <;> cases r <;> cases u <;> simp only [cost,show false.toNat = 0 by rfl,show true.toNat = 1 by rfl,
    Bool.false_eq_true,if_false,if_true] <;> (repeat' split) <;> omega

def enoughCost (p r u : Bool) (xs : Selection) :=
  24 ≤ direct xs ∧ (Clean p xs → cost p (direct xs) r u ≤ xs.length)

theorem checkCosts (p r u : Bool) :
    ∀ row ∈ routes, enoughCost p r u (reduced r u (outside ++ row)) := by
  cases p <;> cases r <;> cases u <;> unfold enoughCost <;> decide

theorem lowerBound (p r u : Bool) (xs : Selection) (ok : Supply xs r u) (safe : Clean p xs) :
    24 ≤ direct xs ∧ cost p (direct xs) r u ≤ xs.length := by
  obtain ⟨row,mem,inc⟩ := (complete _).mp ((supply _ _ _).mp ok)
  have sub : reduced r u row ⊆ xs := by
    intro i hi
    obtain ⟨m,ne⟩ := List.mem_filter.mp hi
    exact (List.mem_append.mp (inc m)).resolve_left (of_decide_eq_true ne)
  obtain ⟨dir,le⟩ := dominates sub (List.Pairwise.filter _ (nodup mem))
  obtain ⟨k,m,rfl⟩ := List.mem_map.mp mem
  obtain ⟨min24,b⟩ := checkCosts p r u k m
  have allowed : Clean p (reduced r u (outside ++ k)) := fun h =>
    ⟨fun a => (safe h).1 (sub a),fun a => (safe h).2 (sub a)⟩
  exact ⟨Nat.le_trans min24 dir,Nat.le_trans (Canon.Exchange.decreasing p r u dir)
    (Nat.le_trans (b allowed) le)⟩

def Ready (p : Bool) (n : Nat) (r u : Bool) :=
  let xs := shortest p n r u
  Clean p xs ∧ direct xs ≤ n ∧ xs.length = cost p n r u ∧
    catalog[route p n r u]! ∈ catalog

theorem checkChoice (p r u : Bool) :
    ∀ n ∈ [24,25,26,27,28], Ready p n r u := by
  cases p <;> cases r <;> cases u <;> unfold Ready <;> decide

theorem upperBound (p : Bool) (n : Nat) (r u : Bool) (cap : 24 ≤ n) :
    ∃ xs, Clean p xs ∧ direct xs ≤ n ∧ xs.length = cost p n r u ∧ Supply xs r u := by
  let k := min n 28
  have mk : k ∈ [24,25,26,27,28] := by simp [k];omega
  have eq : cost p k r u = cost p n r u := by
    by_cases small : n ≤ 28
    · rw [show k = n by unfold k;omega]
    · unfold cost k
      repeat' split <;> try rfl
      all_goals omega
  obtain ⟨safe,dir,sz,mem⟩ := checkChoice p r u k mk
  refine ⟨shortest p k r u,safe,Nat.le_trans dir (Nat.min_le_left _ _),sz.trans eq,
    (supply _ _ _).mpr ((complete _).mpr ⟨_,mem,?_⟩)⟩
  intro i m
  by_cases h : i ∈ help r u
  · exact List.mem_append_left _ h
  · exact List.mem_append_right _ (List.mem_filter.mpr ⟨m,decide_eq_true h⟩)

end Canon.Exchange
