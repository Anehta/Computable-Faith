import Basis.UsagePrice
import Basis.Full31
import Basis.Sharp84
import Basis.SixRecovery
/-! Share the actual person, calendar and goals with the old work.
Day evidence is taken from t21. The oath is charged only once.
The private proof types below describe optional methods, not data on people. -/
namespace Basis.UseTogether
open Anointed LastDay
open Appointment (Fact seven son out past peer)
set_option maxHeartbeats 10000000
set_option maxRecDepth 7400

abbrev reg (w : File) := Appointment.given w.h
def honest (w : File) := ∀ x y, (Appointment.world w.h).b.person x =
  (Appointment.world w.h).b.person y → x = y
def wanted (u : Bool) (w : File) := if u then sole w else named w
def asks (b : Bool) (w : File) (j : Ticket) :=
  j ∈ Ticket.date .david :: extra ++
    [.use .saul,.use .david,.use .cyrus,.shared,.grant,.spirit,.oil] → check b w j
def extraPlan (b u : Bool) (k : King) :=
  Ticket.date .david :: (basis b k ++ if u then extra else [])
theorem inMenu (b u k i) (m : i ∈ extraPlan b u k) (w : File) (h : asks b w i) :
    check b w i := by
  apply h
  have t : extraPlan b u k ⊆ Ticket.date .david :: extra ++
      [.use .saul,.use .david,.use .cyrus,.shared,.grant,.spirit,.oil] := by
    cases u <;> cases k <;> cases b <;> simp [extraPlan,basis,extra,List.cons_subset]
  exact t m

theorem outDay (i : Fact) (h : Ticket.date i ∈
    Ticket.date .david :: extra ++ [.use .saul,.use .david,.use .cyrus,.shared,.grant,.spirit,.oil]) :
    i = .david ∨ i = .king ∨ i = .later := by
  simp [extra] at h
  exact h

theorem cost (b u k) :
    (extraPlan b u k).Nodup ∧ (extraPlan b u k).length =
      (if k = .cyrus then 4 else if b then 6 else 5) + (if u then 2 else 0) := by
  cases b <;> cases u <;> cases k <;> exact ⟨by decide,rfl⟩

theorem proven (b u k w) (f : (reg w).a.goal .t21)
    (s : ∀ i ∈ extraPlan b u k, asks b w i) : wanted u w := by
  have a (i) (g : i ∈ extraPlan b u k) := inMenu b u k i g w (s i g)
  have c : only (seat w) (x w) :=
    steady _ _ (Appointment.throne _ f (a (.date .david) (List.mem_cons_self ..) (by decide)))
  have p : named w := forward b w c.1 k (fun _ m =>
    a _ (List.mem_cons_of_mem _ (List.mem_append.mpr (.inl m))))
  cases u with
  | false => exact p
  | true => exact outcome b w c p (fun _ m =>
      a _ (List.mem_cons_of_mem _ (List.mem_append.mpr (.inr m))))

abbrev Judge (R : Type) := Setting → R → Prop
abbrev Bill (R : Type) := Sum R Ticket
variable {R : Type} (pay : Judge R) (goal : Setting → Prop) (basic : List R)

def entry (b : Bool) (w : File) : Bill R → Prop
  | .inl i => pay (reg w) i
  | .inr i => asks b w i
def target (u : Bool) (w : File) := goal (reg w) ∧ wanted u w
def price (b u) (xs : List (Bill R)) :=
  ∀ w, honest w → (∀ i ∈ xs, entry pay b w i) → target goal u w
def list (b u : Bool) (k : King) : List (Bill R) := basic.map Sum.inl ++ (extraPlan b u k).map Sum.inr

def foreground := (∀ xs, Canon.Enough pay goal xs ↔ basic ⊆ xs) ∧
  basic.Nodup ∧ (∀ v, goal v → v.a.goal .t21) ∧ ∀ i, pay JointWitness.base i

theorem upper (c : foreground pay goal basic) (b u k) :
    Canon.Enough (entry pay b) (target goal u) (list basic b u k) := by
  intro w s
  have p : goal (reg w) := (c.1 basic).mpr (fun _ m => m) _ (fun i m =>
    s (.inl i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨_,m,rfl⟩))))
  exact ⟨p,proven b u k w (c.2.2.1 _ p) (fun i m =>
    s (.inr i) (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨_,m,rfl⟩))))⟩

end Basis.UseTogether
