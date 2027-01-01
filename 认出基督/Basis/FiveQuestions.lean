import Basis.Anonymous
namespace Basis.Anonymous
open Verdict
open Appointment (Fact seven)
set_option maxHeartbeats 7800000
set_option maxRecDepth 6800

inductive Principle where
  | names | add | remove | yes | no
  deriving DecidableEq, Repr

def four := [Principle.names,.add,.remove,.yes]
def five := four ++ [.no]

def ask {X : Type} (f : Rule X) : Principle → Prop
  | .names => neutral f
  | .add => growth f
  | .remove => single f
  | .yes => positive f
  | .no => negative f

theorem base {X : Type} (f : Rule X) :
    (∀ j ∈ four, ask f j) ↔ regular f ∧ positive f := by
  constructor
  · exact fun h => ⟨⟨h .names (by decide),h .add (by decide),h .remove (by decide)⟩,h .yes (by decide)⟩
  · rintro ⟨⟨a,b,c⟩,d⟩ j g
    cases j <;> first | exact a | exact b | exact c | exact d | exact absurd g (by decide)

theorem allFive {X : Type} (f : Rule X) :
    (∀ j, ask f j) ↔ standard f := by
  constructor
  · exact fun h => ⟨⟨h .names,h .add,h .remove⟩,h .yes,h .no⟩
  · rintro ⟨⟨a,b,c⟩,d,e⟩ j
    cases j <;> first | exact a | exact b | exact c | exact d | exact e

abbrev Fee := Sum Fact Principle
def bill : List Fee := seven.map Sum.inl ++ four.map Sum.inr
def total : List Fee := seven.map Sum.inl ++ five.map Sum.inr

theorem order : bill.length = 11 ∧ total.length = 12 ∧ total.Nodup ∧ bill.Nodup := by
  have u (ks : List Principle) (h : ks.Nodup) :
      (seven.map (Sum.inl (β := Principle)) ++ ks.map Sum.inr).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_append]
    refine ⟨?_,?_,?_⟩
    · apply List.pairwise_map.mpr
      simpa [List.Nodup] using (by decide : seven.Nodup)
    · apply List.pairwise_map.mpr
      simpa [List.Nodup] using h
    · intro i a j b
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp b
      simp
  exact ⟨rfl,rfl,u five (by decide),u four (by decide)⟩

def entry (w : File) : Fee → Prop
  | .inl i => i ∈ seven → Appointment.tells (record w) i
  | .inr j => ask (vote w) j

def singleGoal (w : File) := Named.named w.h
def whole (w : File) := LastDay.isOnly (target w) w.h.christ

theorem sufficient : Canon.Enough entry singleGoal bill := by
  intro w s
  have k := (base (vote w)).mp (fun j m => s (.inr j) (by simp [bill,m]))
  exact (alias w (fun i m => s (.inl i) (by simp [bill,m]) m) k.1).mp k.2

theorem unique : Canon.Enough entry whole total := by
  intro w s
  apply old w
  · exact fun i m => s (.inl i) (by simp [total,m]) m
  · exact (allFive (vote w)).mp (fun j => s (.inr j) (by cases j <;> simp [total,five,four]))

theorem remains (v : Appointment.File) (f) (i : Fact) (m : i ∈ seven) :
    entry (realize v f) (.inl i) ↔ Appointment.tells v i := by
  simp only [Appointment.seven,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> exact ⟨fun h => h (by decide),fun a _ => a⟩

theorem newVote (v : Appointment.File) (f) (j) :
    entry (realize v f) (.inr j) ↔ ask f j := by
  change ask (vote (realize v f)) j ↔ _
  rw [realized]

end Basis.Anonymous
