import Arche.Sequence
import Arche.Names

/-!
How one might actually discriminate a named bearer. Two eligibility
lists can overlap in one person even when neither list identifies
that person. Eligibility does NOT assert biological life or action.
All lists, life and the bearer of a role are fixed across trials. -/
namespace Arche.Identification
open Ground Bottleneck Transmission History Calendar
universe u v w z
variable {X : Type u} {W : Type v} {V : Type w} {P : Type z}

abbrev Roster (P : Type z) := P → Nat → Prop
def Restricted (a : System X W V) (o : X → P) (roster : Roster P) :=
  ∀ x, a.human x → ∀ n i, a.state x i n ≠ none → roster (o x) n

/-- One-tick challenge. A personally active role must emit some output
on at least one trial, even if a silence can itself carry information. -/
theorem utterance {a : System X W V} {r g : X} {d : Nat}
    (wf : Ends a.req) (src : Source a.req r) (past : PastCausal a)
    (must : Gate a.req r a.human a.observer g) (h : Fresh a d (d+1)) :
    ∃ w, a.state g w (d+1) ≠ none := by
  obtain ⟨i,j,same,x,obs,ne⟩ := h
  apply Classical.byContradiction
  intro silent
  have no (w) : a.state g w (d+1) = none :=
    Classical.byContradiction fun heard => silent ⟨w,heard⟩
  apply carries_difference wf src (past (d+1)) must i j x obs ne
  apply (view_iff _ _).mpr
  intro k le
  by_cases e : k = d+1
  · subst k; rw [no,no]
  exact (view_iff _ _).mp (same g) k (by omega)

/-- In this deterministic model agreement through the deadline need
only be checked at the root, but this still requires access to the root. -/
theorem earlier_source {a : System X W V} {r : X} {d : Nat} {i j : W}
    (wf : Ends a.req) (src : Source a.req r) (past : PastCausal a) :
    Previous a d i j ↔ View a.state d r i = View a.state d r j :=
  ⟨fun h => h r,fun eq => Info.propagate wf src (past d) eq⟩

variable {a : System X W V} {r g : X} {d k : Nat} {o : X → P} {j : P}
variable {L : Life P} {roster : Roster P}

theorem listed (core : Transmission.Laws a) (past : PastCausal a)
    (src : Original a r) (role : Channel a r g) (safe : Restricted a o roster)
    (new : Fresh a d (d+1)) : roster (o g) (d+1) := by
  obtain ⟨i,h⟩ := utterance core.graph.ends src.1 past role.1.1 new
  exact safe _ role.1.1.1 _ i h

/-- No assumption that the target was active, or that it owns any
particular node. The lists can be produced entirely separately. -/
theorem identify (core : Transmission.Laws a) (past : PastCausal a)
    (src : Original a r) (role : Channel a r g) (safe : Restricted a o roster)
    (first : Fresh a d (d+1)) (second : Fresh a k (k+1))
    (narrow : ∀ i, roster i (d+1) → roster i (k+1) → i = j) :
    o g = j :=
  narrow _ (listed core past src role safe first) (listed core past src role safe second)

/-- The two lists determine the bearer. The life law and time data
give a separate conclusion about that same person. -/
theorem named_date (core : Transmission.Laws a) (past : PastCausal a)
    (safe : Restricted a o roster) (personal : InPerson a o L)
    (first : Fresh a (d+1) (d+2)) (second : Fresh a k (k+1))
    (narrow : ∀ i, roster i (d+2) → roster i (k+1) → i = j)
    (died : Death L j d) (rest : ¬ L j (d+1)) :
    Unique (fun r => Original a r ∧ Unique (fun g => Channel a r g ∧ o g = j)) ∧
    Third L j d ∧ Returns L j ∧ L j (k+1) := by
  obtain ⟨r,⟨src,g,role,u⟩,z⟩ := combined core
  have eq := identify core past src role safe first second narrow
  have v := inclusive core src role past personal (eq.symm ▸ died : Death L (o g) d)
    (eq.symm ▸ rest) (Sequence.earlier (Nat.le_succ _) first)
  have live := listed core past src role (roster := L) personal second
  rw [eq] at v live
  refine ⟨⟨r,⟨src,g,⟨role,eq⟩,fun _ h => u _ h.1⟩,?_⟩,v.1,v.2,live⟩
  exact fun i h => z i ⟨h.1,Transmission.channel core h.1.1⟩

/-- A stronger temporal conclusion requires indefinitely repeated
freshness. The two identification lists are still finite. -/
theorem named_series (core : Transmission.Laws a) (past : PastCausal a)
    (safe : Restricted a o roster) (personal : InPerson a o L)
    (many : Sequence.Repeated a d)
    (narrow : ∀ i, roster i (d+2) → roster i (d+3) → i = j)
    (died : Death L j d) (rest : ¬ L j (d+1)) :
    Sequence.Continues L j d ∧ Third L j d ∧ Returns L j := by
  obtain ⟨r,⟨src,g,role,_⟩,_⟩ := combined core
  have eq := identify (d := d+1) (k := d+2) core past src role safe
    (many 2 (by decide)) (many 3 (by decide)) narrow
  have h := Sequence.forever core src role past personal
    (eq.symm ▸ died : Death L (o g) d) (eq.symm ▸ rest) many
  rw [eq] at h; exact h

end Arche.Identification
