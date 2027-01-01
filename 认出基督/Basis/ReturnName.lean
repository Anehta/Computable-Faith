import Basis.ReturnPath
import Basis.TwoDestinations
import Basis.ChoiceTotal

/- Join two independently checked arguments. Count the reusable pieces
before making a Trinitarian or eschatological commitment. -/
namespace Basis.Hope.Name
open Canon.Free Logos Basis.Screen Basis.Screen.ByQuestion
open Replies Correction Footing
set_option maxRecDepth 13000
set_option maxHeartbeats 18500000

def sharedKeys := going ++ [Key.meet,Key.bare,Key.separate,Key.icon]
variable (v : Venue)

def twoJobs (ls : List Line) (xs : List Key) :=
  (∀ w, accept w xs → departed w.a) ∧ withTitle v ls [] xs

theorem bill (ls xs) (sub : xs ⊆ menu) :
    twoJobs v ls xs ↔ lines v ⊆ ls ∧ sharedKeys ⊆ xs := by
  unfold twoJobs
  rw [travel xs sub,just v ls xs sub]
  constructor
  · rintro ⟨a,b,c⟩
    refine ⟨b,?_⟩
    intro k m
    have u : sharedKeys ⊆ going ++ route .t07 := by decide
    exact (List.mem_append.mp (u m)).elim (fun e => a e) (fun e => c e)
  rintro ⟨a,b⟩
  exact ⟨fun _ m => b ((by decide : going ⊆ sharedKeys) m),a,
    fun _ m => b ((by decide : route .t07 ⊆ sharedKeys) m)⟩

theorem common : sharedKeys ⊆ History.remaining ∧ sharedKeys ⊆ menu ∧ sharedKeys.Nodup ∧
    sharedKeys.length = 13 ∧ Key.returnPledge ∉ sharedKeys := by decide

theorem price :
    twoJobs v (lines v) sharedKeys ∧
    sharedKeys.length + (lines v).length + 1 = 27 ∧
    ∀ ls xs, xs ⊆ menu → twoJobs v ls xs → 27 ≤ xs.length + ls.length + 1 := by
  refine ⟨(bill _ _ _ common.2.1).mpr ⟨fun _ m => m,fun _ m => m⟩,?_,?_⟩
  · rw [common.2.2.2.1,(Correction.count v).1]
  intro ls xs p h
  obtain ⟨a,b⟩ := (bill v ls xs p).mp h
  have small : 13 ≤ xs.length := (Canon.compare common.2.2.1 b).1
  have large : 13 ≤ ls.length := by
    rw [← (Correction.count v).1]
    exact (Canon.compare (Correction.count v).2 a).1
  omega

variable (w : Inquiry) (f : Voice w) (x : History.Extra (reg w).a)

theorem together (c : rulesHold v (read (lines v)) (Correction.applyTo (lines v)) w f)
    (h : accept (reg w) sharedKeys) (t : (reg w).a.goal .t08)
    (s : History.missing (reg w).a x) (past : (reg w).a.ascent ≤ x.today) :
    named w ∧ again (reg w) x :=
  ⟨((price v).1.2 w f c h).1,(returns (reg w) x (smaller h (by decide)) t s past).1⟩

theorem possible :
    ∃ w f, ∃ x : History.Extra (reg w).a,
      rulesHold v (read (lines v)) (Correction.applyTo (lines v)) w f ∧
      accept (reg w) sharedKeys ∧ (reg w).a.goal .t08 ∧
      History.missing (reg w).a x ∧ (reg w).a.ascent ≤ x.today ∧
      named w ∧ again (reg w) x := by
  obtain ⟨u,y,p,g,h,_,_,l,_⟩ := Examples.possible
  obtain ⟨z,_,_⟩ := (g .t06).2.1
  have c := Correction.safe v (lines v) u z
  have b : accept u sharedKeys := smaller ((History.equivalent _).mp p) common.1
  exact ⟨Replies.model u,_,y,c,b,g .t08,h,Nat.le_of_lt l,
    together _ _ _ _ c b (g .t08) h (Nat.le_of_lt l)⟩

end Basis.Hope.Name
