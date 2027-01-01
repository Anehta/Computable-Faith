import Canon.Stock

/-! A second objective. Preserve the truth conditions of the actual 605
formulas, and hence every statement about the assignment, not only the
265 answers. A proposed list of failed clauses is checked inside its old
disjoint block. The theorem exports the counterexample to the entire bank. -/
namespace Canon.Bank
open Logos Logic Scope Support Basis Dual

def Faithful (s : Select) :=
  ∀ v, Accepts s allLaws v ↔ Accepts Repair.raw allLaws v

def Hits (s : Select) (f : Family) := ∀ r ∈ f, ∃ i ∈ r, s i
def witness (b : Block) (d : Cut) :=
  d.toggled.all b.scope.testBit &&
  decide (((bank b).filter fun p => !p.2.test (change d)).map Prod.fst = d.drop) &&
  !d.drop.isEmpty

theorem cut {b : Block} {d : Cut} (hb : b ∈ blocks) (ok : witness b d = true) :
    d.drop ⊆ allLaws.map Prod.fst ∧ ∀ s, Faithful s → ∃ i ∈ d.drop, s i := by
  simp only [witness,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at ok
  obtain ⟨⟨inside,eq⟩,ne⟩ := ok
  constructor
  · intro i hi
    rw [← eq] at hi
    obtain ⟨p,mp,rfl⟩ := List.mem_map.mp hi
    obtain ⟨e,me,cl⟩ := List.mem_flatMap.mp (List.mem_filter.mp mp).1
    have full := ordered.mem_iff.mp (List.mem_flatMap.mpr ⟨b,hb,me⟩)
    exact List.mem_map_of_mem _ (List.mem_flatMap.mpr ⟨e,full,cl⟩)
  · intro s keep
    apply Classical.byContradiction
    intro no
    have localOk : Accepts s (bank b) (interpret (change d)) := by
      intro p mem live
      apply (p.2.corresponds _ _ (fun _ => Iff.rfl)).mp
      cases h : p.2.test (change d) with
      | true => rfl
      | false =>
        exact False.elim (no ⟨_,eq ▸ List.mem_map_of_mem _ (List.mem_filter.mpr
          ⟨mem,by simp [h]⟩),live⟩)
    have all := (projected passed _ _).mp
      ((keep _).mp (extend_model passed hb inside s localOk)) b hb
    have someKey : ∃ i, i ∈ d.drop := by
      cases e : d.drop with
      | nil => rw [e] at ne; contradiction
      | cons i l => exact ⟨i,List.mem_cons_self _ _⟩
    obtain ⟨i,hi⟩ := someKey
    rw [← eq] at hi
    obtain ⟨p,mp,rfl⟩ := List.mem_map.mp hi
    obtain ⟨mem,bad⟩ := List.mem_filter.mp mp
    have good := (p.2.corresponds _ _ (fun _ => Iff.rfl)).mpr (all p mem trivial)
    simp [good] at bad

abbrev Checks := List (List Cut)

def checkedPairs (cs : Checks) :=
  (blocks.zip cs).all fun z => z.2.all (witness z.1)
def objections (cs : Checks) := (blocks.zip cs).flatMap fun z => z.2.map Cut.drop
def single (rs : Family) := (rs.filter fun r => decide (r.length = 1)).flatten
def optionSets (rs : Family) := rs.filter fun r => decide (r.length ≠ 1)

theorem passedPairs {cs : Checks} (test : checkedPairs cs = true) :
    (objections cs).flatten ⊆ allLaws.map Prod.fst ∧
    ∀ s, Faithful s → Hits s (objections cs) := by
  have each (r) (hr : r ∈ objections cs) :
      r ⊆ allLaws.map Prod.fst ∧ ∀ s, Faithful s → ∃ i ∈ r, s i := by
    obtain ⟨pair,hp,mem⟩ := List.mem_flatMap.mp hr
    obtain ⟨d,hd,rfl⟩ := List.mem_map.mp mem
    have h := List.all_eq_true.mp (List.all_eq_true.mp test _ hp) d hd
    exact cut (List.of_mem_zip hp).1 h
  constructor
  · intro i hi
    obtain ⟨r,hr,m⟩ := List.mem_flatten.mp hi
    exact (each _ hr).1 m
  · exact fun s k r hr => (each _ hr).2 s k

theorem split {s : Select} {rs : Family} (h : Hits s rs) :
    (∀ i ∈ single rs, s i) ∧ Hits s (optionSets rs) := by
  refine ⟨?_,fun r mem => h _ (List.mem_filter.mp mem).1⟩
  intro i hi
  obtain ⟨r,m,inR⟩ := List.mem_flatten.mp hi
  obtain ⟨mem,e⟩ := List.mem_filter.mp m
  have le := of_decide_eq_true e
  obtain ⟨j,mj,k⟩ := h r mem
  cases r with
  | nil => contradiction
  | cons a as_ =>
    have z := List.eq_nil_of_length_eq_zero (Nat.succ.inj le)
    subst as_
    exact ((List.mem_singleton.mp mj).trans (List.mem_singleton.mp inR).symm) ▸ k

end Canon.Bank
