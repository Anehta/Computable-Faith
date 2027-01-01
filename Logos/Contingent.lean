import Logos.Scarcity

/-!
Do not silently restrict the chooser to a single fixed allocation. A
policy states what the future agent is free to do after each signal.
K s i is a JOINT weight, not necessarily a conditional probability.
An uninformative marginal need not be uninformative after the signal.
-/
namespace Logos.Contingent
open Finite Prudence Veil Scarcity

variable {I S : Type} {r : Roster I} {f : Roster S} {K : S → I → Nat}
variable {b : Nat} {p : S → I → Nat}

def feasible (r : Roster I) (b : Nat) (p : S → I → Nat) := ∀ s, total r.nodes (p s) = b

def payoff (r : Roster I) (f : Roster S) (K p : S → I → Nat) (u : Nat → Nat) :=
  total f.nodes fun s => score r (K s) (p s) u

def Preferred (r : Roster I) (f : Roster S) (K : S → I → Nat) (b : Nat)
    (p : S → I → Nat) (u : Nat → Nat) :=
  feasible r b p ∧ ∀ q, feasible r b q → payoff r f K q u ≤ payoff r f K p u

def Flexible (r : Roster I) (f : Roster S) (K : S → I → Nat) (b : Nat) (p : S → I → Nat) :=
  ∀ u, Concave u → Preferred r f K b p u

theorem one_row {u : Nat → Nat} (ok : Preferred r f K b p u) (s : S) :
    Optimal r (K s) b (p s) u := by
  classical
  intro y valid
  apply Nat.le_of_not_gt
  intro improve
  let q := fun t => if t = s then y else p t
  have possible : feasible r b q := by
    intro t; unfold q
    split
    · exact valid
    · exact ok.1 _
  have better : payoff r f K p u < payoff r f K q u := by
    have atS : q s = y := if_pos rfl
    unfold payoff
    apply total_strict _ (f.complete s)
    · rw [atS]; exact improve
    · intro t _
      by_cases e : t = s
      · subst t; rw [atS]; exact Nat.le_of_lt improve
      · exact Nat.le_of_eq (by simp [q,e])
  exact Nat.not_le_of_gt better (ok.2 q possible)

theorem rows (r : Roster I) (f : Roster S) (K : S → I → Nat) (b : Nat) (p : S → I → Nat) :
    Flexible r f K b p ↔ ∀ s, Robust r (K s) b (p s) := by
  constructor
  · exact fun ok s => ⟨(ok id linear).1 s,fun u h => one_row (ok u h) s⟩
  · intro ok u h
    exact ⟨fun s => (ok s).1,fun q pay => total_mono _ fun s _ => (ok s).2 u h _ (pay s)⟩

theorem uniform_policy (r : Roster I) (f : Roster S) (K : S → I → Nat) (b : Nat) (x : I → Nat) :
    Flexible r f K b (fun _ => x) ↔ Stands r K b x := rows _ _ _ _ _

def marginal (f : Roster S) (K : S → I → Nat) (i : I) := total f.nodes fun s => K s i

/-- If all available actions are constrained in advance to ignore signals,
the marginal distribution is indeed sufficient. -/
theorem fixed_payoff (r : Roster I) (f : Roster S) (K : S → I → Nat)
    (x : I → Nat) (u : Nat → Nat) :
    payoff r f K (fun _ => x) u = score r (marginal f K) x u := by
  unfold payoff score marginal
  rw [commute f.nodes r.nodes (fun s i => K s i * u (x i))]
  exact total_congr _ fun i _ => total_mul _ _ _

def single (K : S → I → Nat) (s : S) (_ : Unit) := K s

theorem cutoff (r : Roster I) (f : Roster S) (K : S → I → Nat) (b : Nat) (i₀ : I) :
    (∃ p, Flexible r f K b p) ↔
    ∀ s, b ≤ (best r (single K s)).length ∨ Flat (single K s) := by
  constructor
  · rintro ⟨p,good⟩ s
    exact (Scarcity.cutoff r _ _ i₀ ()).mp ⟨p s,fun _ => (rows _ _ _ _ _).mp good s⟩
  · intro ok
    have existsRow (s : S) : ∃ x, Robust r (K s) b x := by
      obtain ⟨x,h⟩ := (Scarcity.cutoff r _ _ i₀ ()).mpr (ok s)
      exact ⟨x,h ()⟩
    exact ⟨fun s => Classical.choose (existsRow s),(rows _ _ _ _ _).mpr fun s =>
      Classical.choose_spec (existsRow s)⟩

theorem full_support (r : Roster I) (f : Roster S) (K : S → I → Nat) (p : S → I → Nat)
    (full : ∀ s, Full (K s)) {d : Nat} (pos : 0 < d) :
    Flexible r f K (r.nodes.length * d) p ↔
      Uninformative K ∧ ∀ s i, p s i = d := by
  rw [rows]
  constructor
  · intro h
    exact ⟨fun s => ((divisible (full s) pos).mp (h s)).1,
           fun s => ((divisible (full s) pos).mp (h s)).2⟩
  · exact fun ⟨u,e⟩ s => (divisible (full s) pos).mpr ⟨u s,e s⟩

/-- Perfect identification may name a different position for each signal. -/
theorem reveals (r : Roster I) (f : Roster S) (K : S → I → Nat)
    (who : S → I) (clear : ∀ s i, 0 < K s i ↔ who s = i) (b : Nat) (p : S → I → Nat) :
    Flexible r f K b p ↔
    ∀ s, p s (who s) = b ∧ ∀ i, who s ≠ i → p s i = 0 := by
  classical
  rw [rows]
  have all (s : S) (x : I → Nat) (rest : ∀ i, who s ≠ i → x i = 0) :
      total r.nodes x = x (who s) := by
    have line : x = fun i => Perspectives.hit (who s) i * x (who s) := by
      funext i
      by_cases e : who s = i
      · subst i; simp [Perspectives.hit]
      · simp [Perspectives.hit,e,rest _ e]
    calc
      _ = total r.nodes (fun i => Perspectives.hit (who s) i * x (who s)) := congrArg _ line
      _ = _ := by rw [total_mul,Perspectives.unique_hit (r.complete _) r.distinct,Nat.one_mul]
  constructor
  · intro h s
    obtain ⟨cost,top,_⟩ := (characterization _ _ _ _).mp (h s)
    have rest : ∀ i, who s ≠ i → p s i = 0 := by
      intro i ne
      exact Nat.eq_zero_of_not_pos fun a =>
        ne ((clear s i).mp (Nat.lt_of_lt_of_le ((clear s _).mpr rfl) (top i a (who s))))
    exact ⟨(all _ _ rest).symm.trans cost,rest⟩
  · intro h s
    obtain ⟨self,rest⟩ := h s
    apply (characterization _ _ _ _).mpr
    refine ⟨(all _ _ rest).trans self,?_,?_⟩
    · intro i pos j
      have e : who s = i := Classical.byContradiction fun ne => Nat.ne_of_gt pos (rest i ne)
      by_cases a : 0 < K s j
      · exact Nat.le_of_eq (congrArg (K s) (((clear s j).mp a).symm.trans e))
      · omega
    · intro i j pos
      have e := (clear s j).mp pos
      by_cases a : who s = i
      · rw [← e,← a]; omega
      · rw [rest i a]; omega

end Logos.Contingent
