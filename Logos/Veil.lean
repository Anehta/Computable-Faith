import Logos.Prudence

/-!
Distinguish the distribution of my possible locations, what a later signal
reveals, and the separate commitment to stand by an earlier allocation.
There is no assumption that two people actually have the same identity.
-/
namespace Logos.Veil
open Finite Flow Perspectives Prudence

variable {I S : Type} {r : Roster I} {μ x : I → Nat} {b d : Nat}

/-- The same plan must be optimal after every signal. Individual signals
may exclude some locations altogether, but none is impossible overall. -/
def Covered (channel : S → I → Nat) := ∀ i, ∃ s, 0 < channel s i
def Uninformative (channel : S → I → Nat) := ∀ s, Uniform (channel s)
def Stands (r : Roster I) (channel : S → I → Nat) (b : Nat) (x : I → Nat) :=
  ∀ s, Robust r (channel s) b x

theorem signal {channel : S → I → Nat} (seen : Covered channel) (hd : 0 < d) :
    Stands r channel (r.nodes.length * d) x ↔
      Uninformative channel ∧ ∀ i, x i = d := by
  constructor
  · intro holds
    have even : Evenly x := by
      intro i j
      obtain ⟨s,pos⟩ := seen j
      exact ((characterization _ _ _ _).mp (holds s)).2.2 i j pos
    have eq : ∀ i, x i = d := by
      intro i
      obtain ⟨s,_⟩ := seen i
      exact exact_shares (holds s).1 even i
    refine ⟨?_,eq⟩
    intro s i j
    have top := ((characterization _ _ _ _).mp (holds s)).2.1
    have all (k) : 0 < x k := by rw [eq]; exact hd
    exact Nat.le_antisymm (top j (all j) i) (top i (all i) j)
  · rintro ⟨sym,e⟩ s
    have f : x = fun _ => d := funext e
    rw [f]
    exact sufficient (total_const _ _)
      (fun i _ j => Nat.le_of_eq (sym s j i)) (fun _ _ _ => Nat.le_succ d)

theorem signal_iff {channel : S → I → Nat} (r : Roster I)
    (seen : Covered channel) (hd : 0 < d) :
    (∃ x, Stands r channel (r.nodes.length * d) x) ↔ Uninformative channel :=
  ⟨fun ⟨_,h⟩ => ((signal seen hd).mp h).1,
    fun p => ⟨fun _ => d,(signal seen hd).mpr ⟨p,fun _ => rfl⟩⟩⟩

/-- Identity disclosure need not prevent choosing again. -/
theorem hidden_then_revealed [DecidableEq I] (r : Roster I) {i j : I} (ne : i ≠ j)
    (hd : 0 < d) :
    Robust r (fun _ => 1) (r.nodes.length * d) (fun _ => d) ∧
    (∀ k, Robust r (hit k) (r.nodes.length * d) (fun l => hit k l * (r.nodes.length * d))) ∧
    ¬ ∃ x, Stands r hit (r.nodes.length * d) x := by
  have cover : Covered (hit (X := I)) := fun k => ⟨k,by simp [hit]⟩
  refine ⟨(divisible (fun _ => Nat.zero_lt_succ _) hd).mpr ⟨fun _ _ => rfl,fun _ => rfl⟩,?_,?_⟩
  · intro k
    apply sufficient
    · rw [total_mul,unique_hit (r.complete k) r.distinct,Nat.one_mul]
    · intro a pos q
      have ka : k = a := Classical.byContradiction fun neq => by simp [hit,neq] at pos
      subst a; by_cases e : k = q <;> simp [hit,e]
    · intro a q live
      have kq : k = q := Classical.byContradiction fun neq => by simp [hit,neq] at live
      subst q; by_cases e : k = a <;> simp [hit,e]
  · intro h
    have e := (signal_iff r cover hd).mp h i i j
    simp [hit,ne] at e

def Increasing (u : Nat → Nat) := ∀ i j, i ≤ j → u i ≤ u j
def AllIncreasing (r : Roster I) (μ : I → Nat) (b : Nat) (x : I → Nat) :=
  total r.nodes x = b ∧ ∀ u, Increasing u → Optimal r μ b x u
def Uncertain (μ : I → Nat) := ∃ i j, i ≠ j ∧ 0 < μ i ∧ 0 < μ j
def threshold (b n : Nat) := if b ≤ n then 1 else 0

theorem monotone {u : Nat → Nat} (h : Concave u) : Increasing u := by
  intro i j le
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le le
  have := (accumulated h i t).1
  omega

theorem only_one {i j : I} (ne : i ≠ j) (all : x i = total r.nodes x) : x j = 0 := by
  classical
  have bound : ∀ q ∈ r.nodes, hit i q * x i ≤ x q := by
    intro q _
    by_cases h : i = q
    · subst q; simp [hit]
    · simp [hit,h]
  apply Nat.eq_zero_of_not_pos
  intro pos
  have lt := total_strict bound (r.complete j) (by simp [hit,ne,pos])
  rw [total_mul,unique_hit (r.complete i) r.distinct,Nat.one_mul,all] at lt
  exact Nat.lt_irrefl _ lt

theorem incompatible (unclear : Uncertain μ) (two : 2 ≤ b) :
    ¬ AllIncreasing r μ b x := by
  classical
  rintro ⟨cost,h⟩
  obtain ⟨i,j,diff,hi,hj⟩ := unclear
  have near := no_gap cost (fun k => h _ (monotone (saturation k)))
  have below : ∀ l, x l < b := by
    intro l
    have le := le_total (r.complete l) x
    apply Nat.lt_of_le_of_ne (by omega)
    intro eq
    have all := eq.trans cost.symm
    by_cases e : l = i
    · subst l
      have := only_one diff all
      have := near i j hj
      omega
    · have := only_one e all
      have := near l i hi
      omega
  have none : score r μ x (threshold b) = 0 := by
    simp [score,threshold,show ∀ l, ¬ b ≤ x l from fun l => Nat.not_le.mpr (below l),total_const]
  have inc : Increasing (threshold b) := by
    intro p q le; unfold threshold; split <;> split <;> omega
  let y := fun l => hit i l * b
  have eq : total r.nodes y = b := by
    unfold y
    rw [total_mul,unique_hit (r.complete i) r.distinct,Nat.one_mul]
  have a := h _ inc y eq
  have pos := le_total (r.complete i) (fun l => μ l * threshold b (y l))
  change _ ≤ score r μ y (threshold b) at pos
  rw [none] at a
  have val : μ i * threshold b (y i) = μ i := by simp [threshold,y,hit]
  rw [val] at pos
  omega

theorem small {u : Nat → Nat} (h : Increasing u) :
    Concave (fun n => u (min n 1)) := by
  constructor
  · intro n; exact h _ _ (by omega)
  · intro i j le
    by_cases e : j = 0
    · have : i = 0 := by omega
      rw [e,this]; exact Nat.le_refl _
    · have two : min j 1 = 1 := by omega
      have three : min (j+1) 1 = 1 := by omega
      simp [gain,two,three]

theorem cutoff {u : Nat → Nat} (cost : total r.nodes x ≤ 1) :
    score r μ x (fun n => u (min n 1)) = score r μ x u := by
  apply total_congr
  intro k hk
  simp only [Nat.min_eq_left (Nat.le_trans (le_total hk x) cost)]

theorem certain {u : Nat → Nat} (inc : Increasing u)
    (h : Robust r μ b x) (clear : ¬ Uncertain μ) : Optimal r μ b x u := by
  have top := ((characterization _ _ _ _).mp h).2.1
  intro y hy
  apply total_mono
  intro i mem
  by_cases pos : 0 < μ i
  · apply Nat.mul_le_mul_left
    apply inc
    classical
    have zero : ∀ j ∈ r.nodes, x j = hit i j * x i := by
      intro j _
      by_cases e : i = j
      · subst j; simp [hit]
      · have nothing : x j = 0 := Nat.eq_zero_of_not_pos fun a =>
          clear ⟨i,j,e,pos,Nat.lt_of_lt_of_le pos (top j a i)⟩
        simp [hit,e,nothing]
    have eq := total_congr _ zero
    rw [total_mul,unique_hit mem r.distinct,Nat.one_mul,h.1] at eq
    exact Nat.le_trans (le_total mem y) (Nat.le_of_eq (hy.trans eq))
  · simp [Nat.eq_zero_of_not_pos pos]

theorem arbitrary_utility (r : Roster I) (μ x : I → Nat) (b : Nat) :
    AllIncreasing r μ b x ↔ Robust r μ b x ∧ (b ≤ 1 ∨ ¬ Uncertain μ) := by
  constructor
  · intro h
    refine ⟨⟨h.1,fun _ c => h.2 _ (monotone c)⟩,?_⟩
    by_cases low : b ≤ 1
    · exact .inl low
    · exact .inr (fun many => incompatible many (by omega) h)
  · rintro ⟨h,e⟩
    refine ⟨h.1,?_⟩
    intro u inc
    rcases e with low|clear
    · intro y hy
      have bound := h.2 _ (small inc) y hy
      rw [cutoff (r := r) (x := y) (by omega),
        cutoff (r := r) (x := x) (Nat.le_trans (Nat.le_of_eq h.1) low)] at bound
      exact bound
    · exact certain inc h clear

def hint (i : Bool) := if i then 1 else 9
def focus (i : Bool) := if i then 0 else 2

/-- Reuse the 90:10 ratio for location, rather than truthfulness. -/
theorem ninety_ten :
    score pair hint focus id = 18 ∧ score pair hint (fun _ => 1) id = 10 ∧
    score pair hint focus (cap 1) = 9 ∧ score pair hint (fun _ => 1) (cap 1) = 10 ∧
    ¬ ∃ x, Robust pair hint 2 x := by
  refine ⟨rfl,rfl,rfl,rfl,?_⟩
  rintro ⟨x,ok⟩
  have pos : Full hint := by intro i; cases i <;> decide
  have eq := ((full_classification (r := pair) pos (by decide : pair.nodes.length ≤ 2)).mp ok).2.1
  have no : hint false ≠ hint true := by decide
  exact no (eq _ _)

end Logos.Veil
