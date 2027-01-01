import Basis.BothDoors

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

inductive Line where
  | reading (i : Step)
  | office (j : Seal.Part)
  | record (k : Test)
  deriving DecidableEq, Repr

def dialogue (v) := (history v).map Line.reading
def first (v) := dialogue v ++ firstThirteen.map Line.office
def trust (v) := first v ++ [.office .honest,.office .recognize]
def originRoute (v) := first v ++ steps.map Line.record
def menu (v) := trust v ++ steps.map Line.record
def route (v : Venue) (l : List Line) := trust v ⊆ l ∨ originRoute v ⊆ l

theorem amountLines (v) :
    (first v).length = 22 ∧ (trust v).length = 24 ∧ (trust v).Nodup ∧
    (originRoute v).length = 30 ∧ (originRoute v).Nodup ∧
    (menu v).length = 32 ∧ (menu v).Nodup := by cases v <;> decide

abbrev rs (l : List Line) : Seal.Written := fun i => Line.reading i ∈ l
abbrev ss (l : List Line) : Seal.Choice := fun i => Line.office i ∈ l
abbrev ts (l : List Line) : Plan := fun i => Line.record i ∈ l
variable (v : Venue) (l : List Line)

theorem ways : sufficient v (rs l) (ss l) (ts l) ↔ route v l := by
  rw [roles]
  simp only [route,trust,originRoute,first,dialogue,List.subset_def,
    List.forall_mem_append,List.forall_mem_map,List.forall_mem_cons,List.forall_mem_nil,
    rs,ss,ts,and_true]
  exact ⟨fun ⟨a,b,h⟩ => h.imp (fun p => ⟨⟨a,b⟩,p.1,p.2,fun _ t => by cases t⟩) (fun p => ⟨⟨a,b⟩,p⟩),
    fun h => h.elim (fun p => ⟨p.1.1,p.1.2,.inl ⟨p.2.1,p.2.2.1⟩⟩) (fun p => ⟨p.1.1,p.1.2,.inr p.2⟩)⟩

def given (c : Seal.Case) (r : Register (Jordan.C c.1)) :=
  data v (rs l) (ss l) (ts l) c r

theorem priceOf : (∀ c r, given v l c r → Seal.holdsHere c) ↔ route v l := by
  rw [← ways]
  constructor
  · intro h
    obtain ⟨c,a,_,b,p⟩ := (alternatives v (rs l) (ss l) (ts l) _).mpr id
    exact p.mp (h c a b)
  exact unavoidable _ _ _ _

theorem limits (h : route v l) :
    24 ≤ l.length ∧ (Line.office .recognize ∉ l → 30 ≤ l.length) ∧
    (Line.office .honest ∉ l → 30 ≤ l.length) := by
  obtain ⟨_,s,a,t,b,_⟩ := amountLines v
  rcases h with e|e
  · have g := (Canon.compare a e).1
    have u := e (by cases v <;> decide : Line.office .recognize ∈ trust v)
    have w := e (by cases v <;> decide : Line.office .honest ∈ trust v)
    exact ⟨s ▸ g,fun p => (p u).elim,fun p => (p w).elim⟩
  have g := (Canon.compare b e).1
  exact ⟨by omega,fun _ => by omega,fun _ => by omega⟩

/- Counts only use the displayed two exact support lists. -/
theorem enumeration :
    (2:Nat)^32 = 4294967296 ∧ 2^8 + 2^2 - 1 = 259 ∧
    (2:Nat)^32 - 259 = 4294967037 := by decide

theorem sharedBreak (h : ¬route v l) :
    (∃ c r, given v l c r ∧ Seal.holdsHere c) ∧
    (∃ c r, given v l c r ∧ ¬Seal.holdsHere c) := by
  obtain ⟨a,t,f,_,_,_,_,u,z⟩ := equalRecord v (rs l) (ss l) (ts l)
    (fun g => h ((ways _ _).mp g))
  exact ⟨⟨_,_,t,u⟩,_,_,f,z⟩

end Basis.Deed
