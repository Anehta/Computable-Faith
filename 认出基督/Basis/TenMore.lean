import Basis.DecideTitle
import Basis.ServiceCost

/-!
An extension to the 22, all 31 and the literary variant. Every old
record can be extended. The old situation and all five extra tasks
can also be kept fixed while an omitted new observation defeats the
ascription. No money is spent twice on royalty or empowerment.
-/
namespace Basis.TenMore
open Applied Named Threefold
set_option maxHeartbeats 5500000
set_option maxRecDepth 6000

inductive Ticket where
  | trait (k : Detail)
  | first | second | exchange | transfer
  deriving DecidableEq, Repr

def all := details.map Ticket.trait ++ [.first,.second,.exchange,.transfer]

theorem list : all.length = 10 ∧ all.Nodup ∧ ∀ i, i ∈ all := by
  refine ⟨rfl,by decide,?_⟩
  intro i
  cases i with
  | trait d => cases d <;> decide
  | _ => decide

def extra (h : Hearing) : Ticket → Prop
  | .trait d => see h.body (.fact d)
  | .first => see h.body .first
  | .second => see h.body .second
  | .exchange => see h.body .exchange
  | .transfer => transfer h

theorem finish (h) (f : found h.body.story) (g : ∀ i, extra h i) : combined h := by
  have yes : granted h.body (person h.body) :=
    ⟨Pair.later,(Portfolio.both h.body.usage (g .first) (g .second) (g .exchange)).1,
      coverage _ f (fun d => g (.trait d))⟩
  exact ⟨(g .transfer) _ yes,f,yes⟩

def decorate (r : Record) : Hearing := ⟨⟨r,fun _ _ => True,fun _ => True⟩,fun _ => True⟩

theorem ready (r i) : extra (decorate r) i := by
  cases i with
  | trait d => cases d <;> trivial
  | exchange => exact fun _ _ _ _ => trivial
  | transfer => exact fun _ _ => trivial
  | _ => trivial

def draft (i : Ticket) : Entry → Prop
  | .role _ => True
  | .fact d => .trait d ≠ i
  | .first => .first ≠ i
  | .second => .second ≠ i
  | .exchange => .exchange ≠ i

abbrev missing (r : Record) (i : Ticket) : Hearing :=
  let b := assembled (draft i) r False
  ⟨b,fun x => Ticket.transfer ≠ i ∧ granted b x⟩

theorem remaining (r) (i j : Ticket) (d : j ≠ i) : extra (missing r i) j := by
  cases j with
  | trait k => exact (marks _ _ _ _).mpr d
  | first => exact (Portfolio.left _ _ _ _).mpr d
  | second => exact (Portfolio.right _ _ _ _).mpr d
  | exchange => exact (Portfolio.exchange _ _ _ _).mpr d
  | transfer => exact fun _ t => ⟨d,t⟩

theorem denied (r i) : ¬named (missing r i) := by
  rintro ⟨ne,y⟩
  refine Portfolio.recover _ _ _ False _ (profile (draft i) r False) ?_ y
  intro a b c u
  have g (d : Detail) : Ticket.trait d ≠ i :=
    (marks (draft i) r False d).mp (u _ (by cases d <;> unfold index Pair.later <;> decide))
  cases i with
  | first => exact a rfl
  | second => exact b rfl
  | exchange => exact c rfl
  | transfer => exact ne rfl
  | trait t => exact g _ rfl

variable {α U : Type} (base : Record × U → α → Prop) (goal : Record × U → Prop)

abbrev Bill (α : Type) := Sum α Ticket
def order (xs : List α) := xs.map (Sum.inl (β := Ticket)) ++ all.map Sum.inr
def ask (w : Hearing × U) : Bill α → Prop
  | .inl i => base (w.1.body.story,w.2) i
  | .inr i => extra w.1 i

def aim (w : Hearing × U) := goal (w.1.body.story,w.2) ∧ combined w.1

def keep : Bill α → Option α
  | .inl i => some i
  | _ => none
def add : Bill α → Option Ticket
  | .inr i => some i
  | _ => none

theorem lengths (xs : List (Bill α)) :
    (xs.filterMap keep).length + (xs.filterMap add).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a l ih => cases a <;> simp [keep,add] <;> omega

theorem project (xs) (h : Canon.Enough (ask base) (aim goal) xs) :
    Canon.Enough base goal (xs.filterMap keep) := by
  rintro ⟨r,u⟩ p
  have a : aim goal (decorate r,u) := by
    apply h
    intro i m
    cases i with
    | inl j => exact p _ (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
    | inr j => exact ready _ _
  exact a.1

theorem unavoidable (xs) (h : Canon.Enough (ask base) (aim goal) xs)
    (p : ∃ w, ∀ i, base w i) : 10 ≤ (xs.filterMap add).length := by
  obtain ⟨⟨r,u⟩,g⟩ := p
  apply (Canon.compare list.2.1 (haveList := xs.filterMap add) _).1
  intro j _
  apply Classical.byContradiction
  intro no
  apply denied r j
  apply (h (missing r j,u) _).2.1
  intro i m
  cases i with
  | inl k => exact g k
  | inr k =>
    apply remaining
    rintro rfl
    exact no (List.mem_filterMap.mpr ⟨_,m,rfl⟩)

theorem sufficient (xs) (h : Canon.Enough base goal xs)
    (u : ∀ w, goal w → found w.1) :
    Canon.Enough (ask base) (aim goal) (order xs) := by
  intro w a
  have e := h (w.1.body.story,w.2) (fun j m => a (.inl j)
    (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,m,rfl⟩))))
  exact ⟨e,finish _ (u _ e) (fun i => a (.inr i)
    (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨i,list.2.2 i,rfl⟩))))⟩

end Basis.TenMore
