import Basis.SimeonPrice
import Basis.FullChair
import Basis.Joined88
namespace Basis.JointWitness
open Canon.Free Previous
open CloseRead (check)
set_option maxHeartbeats 9200000
set_option maxRecDepth 7200

open Simeon (HearingRecord)
open LastDay
abbrev reg (w : HearingRecord) := (Appointment.world w.hearing).b.v

inductive Bonus where
  | david | king | later | assurance | death
  deriving DecidableEq, Repr

def more := [Bonus.david,.king,.later,.assurance,.death]

def extra (w : HearingRecord) : Bonus → Prop
  | .david => Simeon.answers w .david
  | .king => Simeon.answers w .king
  | .later => Simeon.answers w .later
  | .assurance => Simeon.assurance w
  | .death => Simeon.dies w

abbrev Fee := Sum Key Bonus

def entry (w : HearingRecord) : Fee → Prop
  | .inl k => check (reg w) k
  | .inr k => extra w k

def order : List Fee := CloseRead.menu.map Sum.inl ++ more.map Sum.inr
def aim (w : HearingRecord) := fragment (reg w) ∧ Simeon.result w
def enough (xs) := Canon.Enough entry aim xs
def distinct (w : HearingRecord) := ∀ x y,
  (Appointment.world w.hearing).b.person x = (Appointment.world w.hearing).b.person y → x = y

theorem size : order.length = 93 ∧ order.Nodup := by
  refine ⟨rfl,?_⟩
  unfold order List.Nodup
  rw [List.pairwise_append]
  refine ⟨?_,by decide,?_⟩
  · apply List.pairwise_map.mpr
    simpa [List.Nodup] using CloseRead.size.2.1
  · intro i a j b
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp b
    simp

theorem force (w : HearingRecord) (f : fragment (reg w))
    (h : ∀ j, extra w j) : aim w := by
  let r := Simeon.previous w
  have one : only (Appointment.holds r) (Appointment.subject r) :=
    steady _ _ (Appointment.throne _ (f .t21 (by decide)) (h .david))
  have both : admits (Appointment.holds r) w.hearing.christ := ⟨h .king,h .later⟩
  have lim : Appointment.limit r := (classify _ _ _ one).mp both
  obtain ⟨name,met⟩ := (Simeon.certain w lim (h .death)).mp (h .assurance)
  exact ⟨f,((exactly _ _ _ one both).2.mp name),met⟩

theorem high : enough order := by
  intro w g
  apply force
  · exact CloseRead.all _ (fun i m => g (.inl i) (by simp [order,m]))
  · intro j
    exact g (.inr j) (by cases j <;> simp [order,more])

theorem occupant (v : Setting) (a : occupied v) :
    ∃ w, reg w = v ∧ distinct w ∧ ∀ j, extra w j := by
  obtain ⟨p,n,g⟩ := a
  let w : HearingRecord := ⟨⟨⟨Supplement.everyone (Casebook.embed v),
    fun _ _ => False,fun _ => False⟩,fun x => x = p⟩,some 2, fun _ t => t = 1⟩
  have late : LastDay.late (Appointment.seat (Casebook.embed v)) p := by
    intro t
    refine ⟨t+n,by omega,?_⟩
    have u := g (t+n) (by omega)
    simp [Appointment.seat,Casebook.embed,Fusion.roll,u]
  have can := (criterion _ _).mpr late
  refine ⟨w,rfl,fun _ _ e => e,?_⟩
  intro j
  cases j with
  | david => rfl
  | king => exact fun x e => (show x = p from e).symm ▸ can.1
  | later => exact fun x e => (show x = p from e).symm ▸ can.2
  | death => exact ⟨2,rfl⟩
  | assurance =>
    intro d h
    have y : 2 = d := Option.some.inj h
    subst d
    exact ⟨p,1,by decide,rfl,rfl⟩

def oldKey : Fee → Option Key
  | .inl j => some j
  | _ => none

def required (xs : List Fee) :=
  ∀ w, distinct w → (∀ i ∈ xs, entry w i) → aim w

theorem part (xs) (h : required xs) : CloseRead.menu.map Sum.inl ⊆ xs := by
  have old : CloseRead.price (xs.filterMap oldKey) := by
    intro v s
    obtain ⟨u,lifted,keeps,back⟩ := obtainLate v
    obtain ⟨w,e,d,k⟩ := occupant u lifted
    apply back
    rw [←e]
    apply (h w d _).1
    intro i m
    cases i with
    | inl j =>
      change check (reg w) j
      rw [e]
      exact keeps _ (s j (List.mem_filterMap.mpr ⟨_,m,rfl⟩))
    | inr j => exact k j
  intro i m
  obtain ⟨j,n,rfl⟩ := List.mem_map.mp m
  obtain ⟨x,p,g⟩ := List.mem_filterMap.mp ((CloseRead.exact _).mp old n)
  cases x with
  | inl a =>
    obtain rfl := Option.some.inj g
    exact p
  | inr => contradiction

end Basis.JointWitness
