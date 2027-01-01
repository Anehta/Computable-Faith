import Canon.RightsPrice

/-! A separate problem without any choice of text premises. The direction
from the paired problem works because the particular auxiliary text theory
permits *either* value of each disputed event independently. Those clauses
are never hypotheses of Doctrine. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

open Menu.Paths (Clean direct)
open Links (size)

def Doctrine (b : Policy) (xs : Selection) (r : Pack) :=
  ∀ m, Accept m xs → ∀ d log a z s, Bundle b r m d log a z s →
    Full m ∧ Recognize d ∧ Personal m z

def Budget (b : Policy) (g : Bool) (n w : Nat) :=
  ∃ (xs : Selection) (r : Pack), legal r ∧ Doctrine b xs r ∧ Clean g xs ∧
    direct xs ≤ n ∧ xs.length + size r + charge b ≤ w

def auxiliary := Exchange.text false false

theorem neutral (m : Account) :
    ∃ v, Support.Accepts (Dual.exactly auxiliary) Support.allLaws v ∧ Exchange.Match m v := by
  obtain ⟨clean,_,r,u⟩ := Exchange.valid false false
  apply (Exchange.restrict _ clean m.a.event (Exchange.Uncreated m)).mpr
  simp [r,u]

theorem noText (b : Policy) (xs : Selection) (r : Pack) :
    Doctrine b xs r ↔ Jointly b xs auxiliary r := by
  constructor
  · intro h m v old d log a z s bundle
    obtain ⟨f,rest⟩ := h m old.1 _ _ _ _ _ bundle
    refine ⟨⟨f,?_⟩,rest⟩
    have prior := (Exchange.base _ (Exchange.valid false false).1).mpr
      (fun _ h => List.mem_append_left _ h)
    have j := (Exchange.twoValues _ _).mpr ⟨old.2.1,(Exchange.aligned m f v).mp old.2.2⟩
    exact fun w named => (Canon.Profiles.all_sheets _ prior w).mp ⟨v,j,named⟩
  · intro h m old d log a z s bundle
    obtain ⟨v,g⟩ := neutral m
    have good := h m v ⟨old,g⟩ _ _ _ _ _ bundle
    exact ⟨good.1.1,good.2⟩

theorem neutralBefore (xs : Selection) :
    Paired xs auxiliary ↔ Enough law Full xs := by
  rw [Exchange.factor xs auxiliary (Exchange.valid false false).1,Exchange.supply]
  have sub : Exchange.common ⊆ auxiliary := fun _ h => List.mem_append_left _ h
  obtain ⟨_,_,r,u⟩ := Exchange.valid false false
  rw [and_iff_right sub,show Exchange.rises auxiliary = false from r,
    show Exchange.unmade auxiliary = false from u]
  rfl

theorem criterion (b : Policy) (xs : Selection) (r : Pack) (yes : legal r) :
    Doctrine b xs r ↔
      Enough law Full (.item .t22 :: xs) ∧ gate b xs r ∧ Aim true (add b r) := by
  rw [noText,jointRule _ _ _ _ yes,neutralBefore]

theorem noTextCost (b : Policy) (g : Bool) (n w : Nat) :
    Budget b g n w ↔ Price b g n w 525 := by
  constructor
  · rintro ⟨xs,r,yes,goal,guard,cap,lim⟩
    exact ⟨xs,auxiliary,r,yes,(Exchange.valid false false).1,(noText b xs r).mp goal,
      guard,cap,lim,Nat.le_of_eq (Exchange.valid false false).2.1⟩
  · rintro ⟨xs,y,r,yes,clean,h,guard,cap,lim,lines⟩
    obtain ⟨pair,gate22,a⟩ := (jointRule _ _ _ _ yes).mp h
    obtain ⟨commonin,supply⟩ := (Exchange.factor _ _ clean).mp pair
    have price := Nat.le_trans (Exchange.leastText commonin) lines
    have off : Exchange.rises y = false ∧ Exchange.unmade y = false := by
      revert price
      cases Exchange.rises y <;> cases Exchange.unmade y <;> decide
    rw [off.1,off.2,Exchange.supply] at supply
    exact ⟨xs,r,yes,(criterion _ _ _ yes).mpr ⟨supply,gate22,a⟩,guard,cap,lim⟩

theorem formula (b : Policy) (g : Bool) (n w : Nat) :
    Budget b g n w ↔ 24 ≤ n + saved b ∧
      Menu.Paths.price g (n+saved b) + extra b ≤ w := by
  have equal : Exchange.cost g (n+saved b) false false = Menu.Paths.price g (n+saved b) := by
    cases g <;> simp [Exchange.cost,Menu.Paths.price] <;> (repeat' split) <;> omega
  rw [noTextCost,frontier,Exchange.guard,equal]
  omega

theorem options (g : Bool) (w : Nat) :
    (Budget plain g 24 w ↔ 43 ≤ w) ∧
    (Budget common g 23 w ↔ 43 ≤ w) ∧
    (Budget natural g 23 w ↔ 41 ≤ w) ∧ ¬Budget natural g 22 w := by
  simp only [formula]
  cases g <;> change
    ((24 ≤ 24 ∧ 43 ≤ w) ↔ 43 ≤ w) ∧
    ((24 ≤ 24 ∧ 43 ≤ w) ↔ 43 ≤ w) ∧
    ((24 ≤ 24 ∧ 41 ≤ w) ↔ 41 ≤ w) ∧ ¬(24 ≤ 23 ∧ 41 ≤ w) <;> omega

theorem cheapest (w : Nat) :
    (Budget plain false 31 w ↔ 34 ≤ w) ∧
    (Budget common false 31 w ↔ 34 ≤ w) ∧
    (Budget natural false 31 w ↔ 32 ≤ w) ∧
    (Budget double false 31 w ↔ 33 ≤ w) := by
  simp only [formula]
  change ((24 ≤ 31 ∧ 34 ≤ w) ↔ _) ∧ ((24 ≤ 32 ∧ 34 ≤ w) ↔ _) ∧
    ((24 ≤ 32 ∧ 32 ≤ w) ↔ _) ∧ ((24 ≤ 32 ∧ 33 ≤ w) ↔ _)
  omega

theorem nonempty (b : Policy) (xs : Selection) (r : Pack) (yes : legal r) (reply : Prop) :
    ∃ m, Accept m xs ∧ Full m ∧ ∃ d log a z s, Bundle b r m d log a z s ∧
      Recognize d ∧ Personal m z ∧ (∀ i, s i ↔ reply) := by
  obtain ⟨m,_,_,_,all,h⟩ := compatible b r yes [] _ (Canon.Profiles.any (fun _ => False)).1 reply
  exact ⟨m,fun k _ => all k,fun t => all (.item t),h⟩

end Canon.Sovereignty
