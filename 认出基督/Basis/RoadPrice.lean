import Basis.JetCases
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400
open Canon.Existence

/- Minimal *positive* supporting lists, with the judgement part of
Q20 available. The shortest list also works without that datum. -/
def empowers (xs : List Test) :=
  ∀ w f, (reg w).a.goal .t20 → (∀ i ∈ xs, check w f i) → named w

theorem price (xs) : empowers xs ↔ ∃ r ∈ ways, r ⊆ xs :=
  (allOrders (· ∈ xs)).trans ((fee (· ∈ xs)).trans (by
    simp only [contains,List.subset_def]))

theorem separate : ∀ r ∈ ways, ∀ t ∈ ways, (∀ i ∈ t, i ∈ r) → r = t := by
  decide

theorem irreducible (r) (m : r ∈ ways) (i) (p : i ∈ r) :
    ¬empowers (r.erase i) := by
  intro h
  obtain ⟨t,b,a⟩ := (price _).mp h
  have e := separate r m t b (fun _ z => List.mem_of_mem_erase (a z))
  subst t
  exact (lengths.2.1 r m).1.not_mem_erase (a p)

theorem least (xs) (h : empowers xs) : 7 ≤ xs.length ∧
    (xs.length ≤ 7 → xs.Perm road0) := by
  obtain ⟨r,m,e⟩ := (price _).mp h
  obtain ⟨l,p⟩ := Canon.compare (lengths.2.1 r m).1 e
  obtain ⟨f,u⟩ := lengths.2.2 r m
  refine ⟨Nat.le_trans f l,fun a => ?_⟩
  have d := u (Nat.le_trans l a)
  rw [← d]
  exact p (Nat.le_trans a f)

theorem first (w f) (g : ∀ i ∈ road0, check w f i) : named w := by
  obtain ⟨e,b⟩ := pentecost w f (fun i a => g _ ((by decide : act ⊆ road0) a))
  exact g .title (by decide) _ ⟨_,g .gift (by decide) _ b,
    g .fireReading (by decide) _ b (Eq.mp (congrArg f.likeFire e) (g .likeness (by decide)))⟩

abbrev Case := (w : Inquiry) × File (C w)
def evidence (c : Case) := check c.1 c.2
def result (c : Case) := named c.1

theorem withoutJudgement :
    Canon.Enough (law evidence) (actual result) (includeA0 road0) ∧
    (includeA0 road0).length = 8 ∧
    ∀ xs, Canon.Enough (law evidence) (actual result) xs → 8 ≤ xs.length := by
  have g : Canon.Enough evidence result road0 := fun c => first c.1 c.2
  exact minimum g (fun _ h => (least _ (fun w f _ => h ⟨w,f⟩)).1)

end Basis.Jordan
