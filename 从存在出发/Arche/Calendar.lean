import Arche.Cases

/-!
An inclusive day count has death at d, the following day at d+1,
and the third day at d+2. The counting convention is explicit. None of
the structural assumptions selects the third day over another.
-/
namespace Arche.Calendar
open History Ground Bottleneck Transmission
universe u v w z
variable {P : Type u} {X : Type v} {W : Type w} {V : Type z}
variable {L : Life P} {p : P} {d k : Nat}

def FirstAfter (L : Life P) (p : P) (d k : Nat) :=
  d < k ∧ L p k ∧ ∀ i, d < i → L p i → k ≤ i

def Third (L : Life P) (p : P) (d : Nat) := FirstAfter L p d (d+2)

theorem unique_time {j : Nat} (a : FirstAfter L p d k) (b : FirstAfter L p d j) :
    k = j := Nat.le_antisymm (a.2.2 _ b.1 b.2.1) (b.2.2 _ a.1 a.2.1)

theorem interval : FirstAfter L p d k ↔
    (∀ i, d < i → i < k → ¬L p i) ∧ Within L p d k := by
  constructor
  · rintro ⟨lt,alive,low⟩
    exact ⟨fun i a b l => Nat.not_lt_of_ge (low i a l) b,
      k,lt,Nat.le_refl k,alive⟩
  · rintro ⟨none,i,lt,le,alive⟩
    have min (j : Nat) (a : d < j) (b : L p j) : k ≤ j :=
      Nat.le_of_not_lt fun v => none j a v b
    exact (Nat.le_antisymm le (min i lt alive)) ▸
      (show FirstAfter L p d i from ⟨lt,alive,fun j a b => Nat.le_trans le (min j a b)⟩)

theorem third_iff : Third L p d ↔ ¬L p (d+1) ∧ L p (d+2) := by
  constructor
  · intro h
    refine ⟨fun e => ?_,h.2.1⟩
    have z := h.2.2 _ (Nat.lt_succ_self _) e
    omega
  · rintro ⟨rest,live⟩
    refine ⟨by omega,live,?_⟩
    intro i after h
    have ne : i ≠ d+1 := by rintro rfl; exact rest h
    omega

/-- The lower bound comes from an independent absence of life, not
from an absent record. The upper bound comes from the intervention. -/
theorem date {a : System X W V} {owner : X → P} {r g : X}
    (wf : Ends a.req) (src : Source a.req r)
    (caus : PastCausal a) (gate : Gate a.req r a.human a.observer g)
    (law : InPerson a owner L) (fresh : Fresh a d k)
    (early : ∀ i, d < i → i < k → ¬L (owner g) i) :
    FirstAfter L (owner g) d k :=
  interval.mpr ⟨early,living_window wf src caus gate law fresh⟩

theorem inclusive {a : System X W V} {owner : X → P} {r g : X}
    (core : Transmission.Laws a) (orig : Original a r) (ch : Channel a r g)
    (caus : PastCausal a) (law : InPerson a owner L)
    (dead : Death L (owner g) d) (rest : ¬L (owner g) (d+1))
    (fresh : Fresh a d (d+2)) :
    Third L (owner g) d ∧ Returns L (owner g) := by
  have u : FirstAfter L (owner g) d (d+2) := by
    apply date core.graph.ends orig.1 caus ch.1.1 law fresh
    intro j lt le
    have eq : j = d+1 := by omega
    exact eq.symm ▸ rest
  exact ⟨u,d,dead,d+2,u.1,u.2.1⟩

open Cases Relay Relay.Station

def schedule (k : Nat) : Life Bool := fun i n => i = K ∨ n = 0 ∨ k ≤ n

theorem dies (late : 1 < k) : Death (schedule k) J 1 :=
  ⟨⟨0,by decide,Or.inr (Or.inl rfl)⟩,by simp [schedule,J,K]; omega⟩

theorem when (late : 1 < k) : FirstAfter (schedule k) J 1 k := by
  refine ⟨late,Or.inr (Or.inr (Nat.le_refl k)),?_⟩
  intro i hi v
  rcases v with u|u|u
  · exact False.elim (Bool.noConfusion u)
  · omega
  · exact u

theorem test_at {s t : Nat} (late : 1 < k) (yes : k ≤ s) (time : s ≤ t) :
    Test (desk J s t) (names J) (schedule k) :=
  ⟨laws J time,causalPast J time,original _ _ _,Relay.channel _ _ _,rfl,
    (involved _ _ _ _ _).mpr (fun _ => Or.inr (Or.inr yes)),dies late⟩

/-- Any admissible first date at or before the reply works with
the SAME transmission data, even with a genuine new question. -/
theorem any_time (k t : Nat) (late : 1 < k) (byThen : k ≤ t) :
    Test (desk J t t) (names J) (schedule k) ∧
    Fresh (desk J t t) 1 t ∧ FirstAfter (schedule k) J 1 k :=
  ⟨test_at late byThen (Nat.le_refl _),
   (timing _ (Nat.le_refl _) _ _).mpr ⟨Nat.lt_of_lt_of_le late byThen,Nat.le_refl _⟩,
   when late⟩

theorem fixed_data :
    ∃ a o L L', Test a o L ∧ Test a o L' ∧ Fresh a 1 3 ∧
      Returns L J ∧ Returns L' J ∧ Third L J 1 ∧ ¬Third L' J 1 := by
  obtain ⟨l,h,p⟩ := any_time 3 3 (by decide) (by decide)
  obtain ⟨r,_,q⟩ := any_time 2 3 (by decide) (by decide)
  exact ⟨_,_,_,_,l,r,h,⟨1,l.death,3,p.1,p.2.1⟩,⟨1,r.death,2,q.1,q.2.1⟩,p,
    fun t => (by decide : 3 ≠ 2) (unique_time t q)⟩

theorem actual_third :
    ∃ a o L, Test a o L ∧ Fresh a 1 3 ∧ ¬L J 2 ∧ Third L J 1 := by
  obtain ⟨l,h,p⟩ := any_time 3 3 (by decide) (by decide)
  exact ⟨_,_,_,l,h,third_iff.mp p |>.1,p⟩

end Arche.Calendar
