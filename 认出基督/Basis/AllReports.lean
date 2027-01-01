import Basis.FixedReport

/-! Exact theory of the named claim and the test answers, with
arbitrary combinations of affirmed AND denied tests. Controls use
the same full set of earlier answers and the very same testimony.
No policy may read unlisted data except where explicitly stated. -/
namespace Basis.Bethlehem.Prescribe
open Components (Part check main)
open Appointment (son)
set_option maxHeartbeats 9400000
set_option maxRecDepth 8900
noncomputable section
open Classical

theorem target14 (w) (h : all (check w)) : named w :=
  namedHere w ((Components.equal w).mp h)

abbrev basic (r : Test → Prop) : Answers := fun i => r (main i)

theorem agree (r) : all (basic r) ↔ ∀ k, r k := by
  constructor
  · intro a k
    cases k with
    | word => exact a .word
    | retold => exact a .retold
    | pointing => exact a .pointing
    | child => exact a .child
    | naming => exact a .naming
    | sense => exact a .sense
    | event => exact a .event
    | commission => exact a .commission
    | copy => exact a .copyWho
    | delivery => exact a .gaveWho
    | honest => exact a .honest
    | knowledge => exact a .knowledge
  exact fun h i => h (main i)

theorem merge (r w) (e : check w = basic r) : marked w = r := by
  have z i : check w i ↔ r (main i) := Iff.of_eq (congrFun e i)
  funext k
  apply propext
  cases k with
  | copy =>
    exact ⟨fun p => (z .copyWho).mp (congrArg Prod.snd p),
      fun t => Prod.ext ((z .copyWhat).mpr t) ((z .copyWho).mpr t)⟩
  | delivery =>
    exact ⟨fun p => (z .gaveWho).mp (congrArg Prod.snd p),
      fun t => Prod.ext ((z .gaveWhat).mpr t) ((z .gaveWho).mpr t)⟩
  | word => exact z .word
  | retold => exact z .retold
  | pointing => exact z .pointing
  | child => exact z .child
  | naming => exact z .naming
  | sense => exact z .sense
  | event => exact z .event
  | commission => exact z .commission
  | honest => exact z .honest
  | knowledge => exact z .knowledge

variable {T : Type} (read : Archive → T → Prop)
def possible (r : T → Prop) (q : Prop) :=
  ∃ w, (civil w).a.Full ∧ read w = r ∧ (named w ↔ q)

def exactTheory := ∀ r q, possible read r q ↔ ((∀ k, r k) → q)
def frozen (r : T → Prop) := ∃ w z : Archive, w.h.body = z.h.body ∧ HEq w.r z.r ∧
    (civil w).a.Full ∧ (civil z).a.Full ∧
    read w = r ∧ read z = r ∧ named w ∧ ¬named z

theorem complete14 : exactTheory check := by
  intro r q
  constructor
  · rintro ⟨w,_,rfl,n⟩ p; exact n.mp (target14 w p)
  intro h
  obtain ⟨_,f,t,a⟩ := matchesAll r q h
  exact ⟨_,f,a,t⟩

theorem complete12 : exactTheory marked := by
  intro r q
  constructor
  · rintro ⟨w,_,rfl,n⟩ p; exact n.mp (namedHere w (fun i _ => p i))
  intro h
  obtain ⟨w,f,a,t⟩ := (complete14 (basic r) q).mpr (fun j => h ((agree r).mp j))
  exact ⟨w,f,merge _ _ a,t⟩

theorem twist14 (r : Answers) (a : ¬all r) : frozen check r := by
  obtain ⟨_,f,t,b⟩ := matchesAll r True (fun _ => trivial)
  obtain ⟨_,g,u,d⟩ := matchesAll r False a
  exact ⟨build r True,build r False,rfl,HEq.rfl,f,g,b,d,t.mpr trivial,u.mp⟩

theorem twist12 (r : Test → Prop) (a : ¬∀ k, r k) : frozen marked r := by
  obtain ⟨w,z,t,e,f,g,b,d,m,n⟩ := twist14 (basic r) (fun h => a ((agree r).mp h))
  exact ⟨w,z,t,e,f,g,merge _ _ b,merge _ _ d,m,n⟩

theorem translate (h : exactTheory read) (g : (T → Prop) → Prop → Prop) :
    (∀ w, (civil w).a.Full → g (read w) (named w)) ↔
    (∀ r q, ((∀ i, r i) → q) → g r q) := by
  constructor
  · intro s r q y
    obtain ⟨w,f,rfl,m⟩ := (h r q).mpr y
    rw [←propext m]
    exact s w f
  intro s w z
  exact s _ _ ((h _ _).mp ⟨w,z,rfl,Iff.rfl⟩)

theorem anyPolicy (h : exactTheory read) (use : (T → Prop) → Prop) :
    ((∀ w, (civil w).a.Full → use (read w) → named w) ↔
      ∀ r, use r → ∀ i, r i) ∧
    ((∀ w, (civil w).a.Full → use (read w) → ¬named w) ↔
      ∀ r, ¬use r) := by
  rw [translate read h (fun r q => use r → q),translate read h (fun r q => use r → ¬q)]
  exact ⟨⟨fun u r => u r (∀ i, r i) id,fun u r _ q t => q (u r t)⟩,
    ⟨fun u r t => u r True (fun _ => trivial) t trivial,fun u r _ _ t => (u r t).elim⟩⟩

theorem counts :
    (2 : Nat)^direct.length = 4096 ∧ 2^Components.order.length = 16384 ∧
    (2 : Nat)^direct.length*2-1 = 8191 ∧ (2 : Nat)^Components.order.length*2-1 = 32767 := by decide
end
end Basis.Bethlehem.Prescribe
