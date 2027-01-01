import Basis.Instrument

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

/- The entire bibliography need not be acyclic. Only one finite branch
from the statement at issue to a genuine origin is required. -/
variable {Y : Type} (r : Register Y)
inductive Path : r.Node → Nat → Prop
  | seed (i) : origin r i → Path i 0
  | cite (i j k) : arrow r i j → Path j k → Path i (k+1)

def supported (i) := ∃ n, Path r i n
def ready := ∀ i, r.live i → supported r i
def possible (h : r.Node → Nat) :=
  ∀ i, r.live i → r.original i ∨ ∃ j, arrow r i j ∧ h j < h i
def stuck (S : r.Node → Prop) :=
  (∃ i, S i) ∧ ∀ i, S i → r.live i ∧ ¬r.original i ∧ ∀ j, arrow r i j → S j

theorem fromPath {i n} (p : Path r i n) : r.live i := by
  cases p with
  | seed _ h => exact h.1
  | cite _ _ _ h _ => exact h.1

theorem noIsland : ready r ↔ ¬∃ S, stuck r S := by
  constructor
  · rintro h ⟨S,⟨i,g⟩,f⟩
    obtain ⟨n,p⟩ := h i (f i g).1
    clear h
    induction p with
    | seed _ a => exact (f _ g).2.1 a.2
    | cite _ j _ e _ ih => exact ih ((f _ g).2.2 j e)
  intro z i a
  apply Classical.byContradiction
  intro b
  apply z
  refine ⟨fun y => r.live y ∧ ¬supported r y,⟨i,a,b⟩,?_⟩
  rintro y ⟨u,d⟩
  refine ⟨u,fun f => d ⟨_,.seed _ ⟨u,f⟩⟩,?_⟩
  intro j t
  exact ⟨t.2.2,fun ⟨n,p⟩ => d ⟨_,.cite _ _ n t p⟩⟩

theorem easier (h) (g : possible r h) : ready r := by
  have a (n) (i) (p : r.live i) (d : h i < n) : supported r i := by
    induction n generalizing i with
    | zero => omega
    | succ n ih =>
      rcases g i p with b|⟨j,e,f⟩
      · exact ⟨_,.seed _ ⟨p,b⟩⟩
      obtain ⟨k,t⟩ := ih _ e.2.2 (by omega)
      exact ⟨_,.cite _ _ k e t⟩
  exact fun i t => a _ _ t (Nat.lt_succ_self _)

theorem minimum (P : Nat → Prop) (g : ∃ n, P n) :
    ∃ n, P n ∧ ∀ k, P k → n ≤ k := by
  obtain ⟨n,u⟩ := g
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases d : ∃ k, k < n ∧ P k
    · obtain ⟨k,v,w⟩ := d
      exact ih k v w
    exact ⟨n,u,fun k p => Nat.le_of_not_gt (fun b => d ⟨k,b,p⟩)⟩

theorem ranks : ready r ↔ ∃ h, possible r h := by
  constructor
  · intro g
    have f (i) : ∃ n, r.live i → Path r i n ∧ ∀ k, Path r i k → n ≤ k := by
      by_cases d : r.live i
      · obtain ⟨n,a⟩ := minimum _ (g i d)
        exact ⟨n,fun _ => a⟩
      exact ⟨0,fun b => (d b).elim⟩
    let h (i) := Classical.choose (f i)
    have law (i) (a : r.live i) : Path r i (h i) ∧ ∀ k, Path r i k → h i ≤ k :=
      Classical.choose_spec (f i) a
    refine ⟨h,fun i u => ?_⟩
    have p := (law i u).1
    generalize e : h i = t at p
    cases p with
    | seed _ l => exact .inl l.2
    | cite _ j k a z =>
      have b := (law j a.2.2).2 k z
      exact .inr ⟨j,a,by omega⟩
  exact fun ⟨h,g⟩ => easier r h g

theorem inductionLaw (P : r.Node → Prop)
    (first : ∀ i, origin r i → P i)
    (propagate : ∀ i j, arrow r i j → P j → P i) (i) (g : supported r i) :
    P i := by
  obtain ⟨n,p⟩ := g
  induction p with
  | seed _ a => exact first _ a
  | cite _ _ _ a _ ih => exact propagate _ _ a ih

end Basis.Deed
