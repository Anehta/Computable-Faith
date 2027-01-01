import Basis.WellRooted

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

variable {Y : Type} (r : Register Y)
def coherent (i j) := arrow r i j ∧ r.person j = r.person i ∧ r.post j = r.post i
def chain (i : r.Node) (a : Claim Y) :=
  r.live i ∧ label r i = a ∧
    ∀ S : r.Node → Prop, S i → (∀ k j, S k → coherent r k j → S j) → ∃ n, S n ∧ proper r n

/-- The initial item need not be original. The last one must be an act
of appointment by someone entitled to perform it. -/
inductive Link (i : r.Node) : r.Node → Prop
  | stay : Link i i
  | step {j k} : Link i j → coherent r j k → Link i k

theorem forward (i j) (p : Link r i j) : label r j = label r i := by
  induction p with
  | stay => rfl
  | step _ a ih => exact (Prod.ext a.2.2 a.2.1).trans ih

theorem reach (i) :
    (∀ S : r.Node → Prop, S i → (∀ k j, S k → coherent r k j → S j) → ∃ n, S n ∧ proper r n) ↔
    ∃ n, Link r i n ∧ proper r n := by
  constructor
  · exact fun h => h (Link r i) .stay (fun _ _ p e => .step p e)
  rintro ⟨n,l,g⟩ S u h
  refine ⟨n,?_,g⟩
  clear g
  induction l with
  | stay => exact u
  | step _ a ih => exact h _ _ ih a

theorem paid (i a) (g : chain r i a) : deed r a := by
  obtain ⟨_,d,t⟩ := g
  obtain ⟨n,h,p⟩ := (reach r i).mp t
  exact ⟨n,p,(forward r _ _ h).trans d⟩

def supportedBy (b : Report Y) (i : r.Node) (a : Claim Y) :=
  issued b a ∧ chain r i a

theorem confined (b : Report Y) (m : Y → Prop) (a)
    (i) (e : supportedBy r b i a) (d : test r b m .effect) : Bethlehem.actual m b a := by
  obtain ⟨n,f,q⟩ := paid r i _ e.2
  have s : (label r n).1 ≠ Kind.birth := q.symm ▸ e.1.1
  exact q ▸ d _ f s

/-- Stronger than necessary. Other entries can contain errors or
loops. Only the references chosen in a supporting chain matter. -/
theorem document (b : Report Y) (m : Y → Prop) (g : accepts r b m instrument)
    (a) (u : issued b a) : ∃ i, supportedBy r b i a := by
  obtain ⟨i,d,t⟩ := g .onFile (by decide) _ u
  refine ⟨i,u,d,t,(reach _ _).mpr ?_⟩
  have p : possible r r.rank := by
    intro j e
    rcases g .source (by decide) j e with h|⟨k,y,z⟩
    · exact .inl h
    have q : arrow r j k := ⟨e,y,z⟩
    exact .inr ⟨_,q,g .earlier (by decide) j k q⟩
  apply inductionLaw r (fun h => ∃ n, Link r h n ∧ proper r n) _ _ i (easier _ _ p i d)
  · intro j v
    exact ⟨j,.stay,v,g .authority (by decide) j v,g .performance (by decide) j v⟩
  rintro j k e ⟨n,l,f⟩
  have q : coherent r j k :=
    ⟨e,g .samePerson (by decide) _ _ e,g .samePost (by decide) _ _ e⟩
  refine ⟨n,?_,f⟩
  clear f
  induction l with
  | stay => exact .step .stay q
  | step _ a ih => exact .step ih a

def linked (i) := ∃ n, Link r i n ∧ proper r n
def reachable (seen : r.Node → Prop) := ∀ i j, seen i → coherent r i j → seen j

theorem outside (i) : ¬linked r i ↔
    ∃ seen, seen i ∧ reachable r seen ∧ ∀ n, seen n → ¬proper r n := by
  constructor
  · intro f
    exact ⟨Link r i,.stay,fun _ _ p e => .step p e,fun n t s => f ⟨n,t,s⟩⟩
  rintro ⟨S,h,a,b⟩ g
  obtain ⟨n,k,p⟩ := (reach _ _).mpr g S h a
  exact b n k p

end Basis.Deed
