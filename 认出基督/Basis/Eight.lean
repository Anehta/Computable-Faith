import Basis.Weaker
import Basis.Minimum

namespace Basis.Weaker
open Cert
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

theorem inside (a b : Key) (m : b ∈ group a) :
    b = a ∨ (active b = false ∧ Saving.keep b = true) := by
  by_cases hmeet : a = .meet
  · subst a
    change b ∈ [Key.meet,Key.groundReal,Key.upGood,Key.informed,Key.resource] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl <;> decide
  by_cases hearlier : a = .earlier
  · subst a
    change b ∈ [Key.earlier,Key.parentMember] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl <;> decide
  by_cases hsupply : a = .supply
  · subst a
    change b ∈ [Key.supply,Key.down] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl <;> decide
  by_cases hfiniteAgent : a = .finiteAgent
  · subst a
    change b ∈ [Key.finiteAgent] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl <;> decide
  by_cases hchainText : a = .chainText
  · subst a
    change b ∈ [Key.chainText,Key.keepText] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl <;> decide
  by_cases hconnected : a = .connected
  · subst a
    change b ∈ [Key.connected,Key.continueMission] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl <;> decide
  simp [group,hmeet,hearlier,hsupply,hfiniteAgent,hchainText,hconnected] at m
  exact Or.inl m

theorem live {k : Key} (h : active k = true) : Saving.keep k = true := by
  simp only [active,decide_eq_true_eq] at h
  apply decide_eq_true
  constructor <;> intro e <;> subst k <;> exact h (by decide)

theorem weaker (v : Setting) (s : Saving.small v) : assumeAll v := by
  intro k h
  apply cheaper
  intro i m
  rcases inside k i m with e|e
  · exact s i (e.symm ▸ live h)
  · exact s i e.2

theorem negative (k : Key) (a : active k = true) :
    ∃ v, ¬ v.a.Full ∧ ∀ j, j ≠ k → use v j := by
  obtain ⟨t,v,r,no⟩ := Saving.indispensable k (live a)
  refine ⟨v,fun h => no (h t),?_⟩
  intro j ne
  apply cheaper
  intro i m
  apply remaining r i
  intro eq
  subst i
  rcases inside j k m with e|e
  · exact ne e.symm
  · exact Bool.noConfusion (a.symm.trans e.1)

def enough (xs : List Key) := ∀ v, accepts v xs → v.a.Full

theorem exact (xs : List Key) : enough xs ↔ plan ⊆ xs := by
  constructor
  · intro h k m
    obtain ⟨v,no,w⟩ := negative k ((mem _).mp m)
    apply Classical.byContradiction
    intro missing
    exact no (h v (fun j n => w j (fun e => missing (e ▸ n))))
  · exact fun inc v h => sufficient v (fun i m => h i (inc m))

theorem optimum : enough plan ∧ plan.length = 108 ∧
    ∀ xs, enough xs → 108 ≤ xs.length := by
  refine ⟨sufficient,count,?_⟩
  intro xs h
  rw [← count]
  exact Price.size nodup ((exact xs).mp h)

theorem witness : assumeAll Variant.good :=
  weaker _ (fun k _ => Test.witness False k)

end Basis.Weaker
