import Core144
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000
open Variant
open Scope (k b c f expanded)
open LastDay
attribute [local instance] memToken memTicket memOpt

namespace Paths
open Simeon (HearingRecord)
abbrev common0 := CoreTests.keys.map k ++ [b .david]
def common := common0.map old
def limits := [old (b .king),old (b .later)]
def seen := [old (b .assurance),old (b .death)]
def c5 := [old (c (.work .strength)),old (c (.work .commission)),
  old (c (.work .teaching)),old (c (.work .initial)),old (c (.work .tenure))]
def h3 := [add .descent,add .covenant,add .title]
def vocation := c5 ++ h3
def throughWitness := common ++ limits ++ seen
def sole (m : Model) := Simeon.unique m.s.w

variable (xs : List Token) (w : HearingRecord)
abbrev enriched : Model := ⟨expanded w,{Extend.generous (expanded w) with
    rests := fun x => x = name (expanded w) ∧ add .descent ∈ xs
    covenant := fun x => ministry (expanded w) x ∧ add .covenant ∈ xs}⟩

theorem truthful
    (a : ∀ i, old (k i) ∈ xs → Role.check (reg w) i)
    (u : ∀ j, old (b j) ∈ xs → extra w j)
    (v : ∀ j, old (c j) ∈ xs → CompleteWork.newPay w j)
    (l : h3 ⊆ xs → ministry (expanded w) (name (expanded w)) →
      entitled (expanded w) (name (expanded w))) : satisfies (enriched xs w) xs := by
  intro i hi
  rcases i with (((j|j)|j)|j)|j
  · exact Scope.retain _ j (a j hi)
  · exact Scope.preservesB w j (u j hi)
  · exact Scope.preservesC w j (v j hi)
  · exact Scope.later _ j
  cases j with
  | descent => exact ⟨rfl,hi⟩
  | covenant => exact fun _ m => ⟨m,hi⟩
  | title =>
    rintro x ⟨⟨rfl',g⟩,m,d⟩
    subst x
    exact l (by simpa [h3,List.cons_subset] using And.intro g (And.intro d hi)) m
  | summons => exact fun _ => id
  | book => exact fun _ => id
  | gather => exact fun _ _ d g => ⟨d,g⟩
  | face =>
    intro i t g
    obtain ⟨_,_,e,_⟩ := g.2
    exact e
  | place => exact fun _ _ _ => trivial
  | departed => exact fun _ _ _ _ => id
  | living => exact fun _ _ _ => id
  | passage => exact fun i t d => Floor.safeFront w i t d.1 d.2
  | verdict => exact fun _ _ _ _ _ => id
  | _ => simp [pay,enriched,test,Extend.generous]

namespace Core
open CoreTests
variable (z : Key)
abbrev entry : HearingRecord :=
  ⟨⟨⟨Supplement.everyone (Casebook.embed (v z)),fun _ _ => False,
    fun _ => False⟩,fun p => p = S⟩,some 2,fun _ t => t = 1⟩
theorem eventual (t) (e : start z+1 ≤ t) :
    Fusion.roll (Appointment.world (entry z).hearing).b () t = some S := by
  rw [Fusion.roll,if_pos (by rfl)]
  change Option.map id ((v z).a.throne t) = _
  rw [occupied z t e]
  rfl

theorem bonus (j) : extra (entry z) j := by
  have a : eligible (Appointment.seat (Appointment.world (entry z).hearing)) S :=
    (criterion _ _).mpr (fun t => ⟨t+(start z+1),Nat.le_add_right ..,eventual z _ (Nat.le_add_left ..)⟩)
  cases j with
  | david => rfl
  | king => exact fun p e => (show p = S from e).symm ▸ a.1
  | later => exact fun p e => (show p = S from e).symm ▸ a.2
  | assurance =>
    intro n e
    obtain rfl := (show 2 = n from Option.some.inj e)
    exact ⟨S,1,by decide,rfl,rfl⟩
  | death => exact ⟨2,rfl⟩

theorem requirement (h : Canon.Enough pay Recognition.named xs) (hz : z ∈ CoreTests.keys) :
    old (k z) ∈ xs := by
  apply Classical.byContradiction
  intro n
  have ok : satisfies (enriched xs (entry z)) xs := by
    apply truthful
    · exact fun i m => retained z hz i (fun g => n (g.symm ▸ m))
    · exact fun j _ => bonus z j
    · intro j _
      cases j with
      | song => rfl
      | right => exact fun _ _ _ _ => trivial
      | work d => exact Supplement.possible _ d
    intro _ m
    obtain ⟨q,p⟩ := m.2.2
    let t := q+(start z+1)
    exact Option.some.inj ((p t (Nat.le_add_right ..)).symm.trans
      (eventual z t (Nat.le_add_left ..)))
  exact other z (h _ ok)
end Core

end Paths
end Basis.Inventory.Edition
