import Basis.Kernel15

/-!
Lower bound for **arbitrary** clauses on the same vocabulary. Repetitions,
permutations, multiple positive literals and any number of named notes are
allowed. Every clause is read on the very same row, with no existentially
hidden auxiliary variables. Empty disjunction denotes false.
-/
namespace Basis.Evidence.Min
set_option maxHeartbeats 6000000
set_option maxRecDepth 6400

abbrev Sentence := List Fact × List Fact
def read (r : Row) (d : Sentence) :=
  (∀ f ∈ d.1, r f) → ∃ f ∈ d.2, r f
def presents (xs : List Sentence) :=
  ∀ r, possible r ↔ ∀ d ∈ xs, read r d

def singleton (c : Clause) : Sentence := (c.1,[c.2])
def standard := core.map singleton
theorem single (xs : List Clause) (r : Row) :
    (∀ d ∈ xs, respects r d) ↔ ∀ d ∈ xs.map singleton, read r d := by
  have t (c) : read r (singleton c) ↔ respects r c := by simp [singleton,read,respects]
  constructor
  · intro h i m
    obtain ⟨d,l,rfl⟩ := List.mem_map.mp m
    exact (t _).mpr (h d l)
  · intro h c m
    exact (t _).mp (h _ (List.mem_map.mpr ⟨_,m,rfl⟩))

theorem present : presents standard := by
  intro r
  exact (equivalent _).trans (single core _)

def matchesRule (c : Clause) (d : Sentence) :=
  d.1 ⊆ c.1 ∧ c.1 ⊆ d.1 ∧ c.2 ∈ d.2 ∧ (∀ i ∈ d.2, i ∉ c.1)

variable {xs : List Sentence} (correct : presents xs)
include correct

theorem obligation (c) (m : c ∈ core) : ∃ d ∈ xs, matchesRule c d := by
  have bad : ¬∀ d ∈ xs, read (holds c.1) d :=
    fun h => forbidden m ((correct _).mpr h)
  obtain ⟨d,k,fail⟩ : ∃ d ∈ xs, ¬read (holds c.1) d := by
    apply Classical.byContradiction
    intro no
    exact bad (fun j e => Classical.byContradiction (fun u => no ⟨j,e,u⟩))
  have sub : d.1 ⊆ c.1 := by
    intro i z
    apply Classical.byContradiction
    exact fun miss => fail (fun h => (miss (h i z)).elim)
  have dis : ∀ i ∈ d.2, i ∉ c.1 :=
    fun i l u => fail (fun _ => ⟨i,l,u⟩)
  have back : c.1 ⊆ d.1 := by
    apply Classical.byContradiction
    intro missing
    have good := smaller m (holds d.1) (fun _ h => sub h)
      (fun h => missing (fun i g => h i g))
    obtain ⟨i,f,a⟩ := (correct _).mp good d k (fun _ h => h)
    exact dis i f (sub a)
  obtain ⟨i,f,a⟩ := (correct _).mp (fixed m) d k
    (fun _ h => List.mem_cons_of_mem _ (sub h))
  have eq : i = c.2 := (List.mem_cons.mp a).resolve_right (dis i f)
  exact ⟨d,k,sub,back,eq ▸ f,dis⟩

omit correct in
theorem no_sharing {a b d} (ha : a ∈ core) (hb : b ∈ core)
    (x : matchesRule a d) (y : matchesRule b d) : a = b :=
  (shapes b hb).2.1 _ ha (fun _ m => y.1 (x.2.1 m))

omit correct in
theorem covering {cs : List Clause} (sub : cs ⊆ core) (n : cs.Nodup)
    (h : ∀ c ∈ cs, ∃ d ∈ xs, matchesRule c d) : cs.length ≤ xs.length := by
  induction cs generalizing xs with
  | nil => exact Nat.zero_le _
  | cons a cs ih =>
    obtain ⟨fresh,unique⟩ := List.nodup_cons.mp n
    obtain ⟨d,k,p⟩ := h a (by simp)
    have small : cs ⊆ core := fun _ m => sub (List.mem_cons_of_mem _ m)
    have recStep : cs.length ≤ (xs.erase d).length := by
      apply ih small unique
      intro c m
      obtain ⟨e,l,q⟩ := h c (List.mem_cons_of_mem _ m)
      have ne : e ≠ d := by
        intro eq
        subst e
        exact fresh ((no_sharing (small m) (sub (List.mem_cons_self a cs)) q p) ▸ m)
      exact ⟨_,(List.mem_erase_of_ne ne).mpr l,q⟩
    have pos := List.length_pos_of_mem k
    have e := List.length_erase_of_mem k
    rw [List.length_cons]
    omega

theorem lower : 15 ≤ xs.length := by
  rw [← size.1]
  exact covering (fun _ m => m) size.2 (obligation correct)

omit correct in
theorem optimal : presents standard ∧ standard.length = 15 ∧
    ∀ ys, presents ys → 15 ≤ ys.length := ⟨present,rfl,fun _ h => lower h⟩

omit correct in
theorem mandatory (ys : List Clause) (h : ∀ r, possible r ↔ ∀ d ∈ ys, respects r d)
    (c : Clause) (m : c ∈ core) :
    ∃ d ∈ ys, d.1 ⊆ c.1 ∧ c.1 ⊆ d.1 ∧ d.2 = c.2 := by
  have e : presents (ys.map singleton) := by
    intro r
    exact (h r).trans (single ys _)
  obtain ⟨w,k,u⟩ := obligation e c m
  obtain ⟨d,l,rfl⟩ := List.mem_map.mp k
  exact ⟨d,l,u.1,u.2.1, (List.mem_singleton.mp u.2.2.1).symm⟩

end Basis.Evidence.Min
