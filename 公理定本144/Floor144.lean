import Omit144
/-! The old lower bound is transferred only on a checked class of
scenes. Arbitrary old scenes need not witness continuous life, and we
never silently postulate that they do. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

attribute [local instance] memToken memTicket memOpt

namespace Floor
open Scope (Ticket k b c f)
open Conclusions (agrees consequences)
open Conclusions.Costs (complete)
def projectOld : Token → Option Ticket
  | .inl a => some a
  | .inr _ => none
def projectNew : Token → Option Rule
  | .inr a => some a
  | .inl _ => none
def prev (xs : List Token) := xs.filterMap projectOld

theorem members {xs : List Token} {i} : i ∈ prev xs ↔ old i ∈ xs := by
  constructor
  · intro t
    obtain ⟨a,m,u⟩ := List.mem_filterMap.mp t
    rcases a with j|j
    · obtain rfl := Option.some.inj u
      exact m
    contradiction
  exact fun h => List.mem_filterMap.mpr ⟨old i,h,rfl⟩

def smaller (xs : List Ticket) := ∀ s, safe s → Scope.paid s xs →
  agrees s consequences ∧ ∃ i, received s i
def earlier (xs : List Ticket) := ∀ s, safe s → Scope.paid s xs → Scope.purpose true s

theorem extendPaid {xs} (s) (g : safe s) (h : Scope.paid s (prev xs)) :
    satisfies (Extend.exampleOf s) xs := by
  rintro (i|i) t
  · exact Extend.preserves _ _ (h i (members.mpr t))
  exact Extend.free s g i

theorem b04 {xs} (h : Canon.Enough pay counted xs) : b .assurance ∈ prev xs := by
  apply Classical.byContradiction
  intro n
  let s := Trials.scene none false false
  have g : Scope.paid s (prev xs) := fun j m =>
    Trials.oldPay none _ _ j (fun _ => rfl) (fun e => (n (e ▸ m)).elim)
  obtain ⟨_,_,_,_,q⟩ := (h _ (extendPaid s (Trials.unbroken _ _) g)).1 .seen (by decide)
  exact Bool.false_ne_true q.1

theorem floorOld {xs} (h : Canon.Enough pay counted xs) : smaller (prev xs) := by
  intro s g paid
  have t := h _ (extendPaid s g paid)
  exact ⟨Extend.back s (paid _ (b04 h)) t.1,(t.2 .meeting).1⟩

theorem upgrade {xs} (h : smaller xs) : earlier (f .past :: xs) := by
  intro s u g
  have a := h s u (fun _ t => g _ (List.mem_cons_of_mem _ t))
  exact ⟨complete s a.1 (g _ (List.mem_cons_self _ _)),fun _ => a.2⟩

theorem original {xs} (h : Canon.Enough pay full xs) : earlier (prev xs) := by
  intro s u g
  have a := floorOld (xs:=xs) (fun m p => project (h m p)) s u g
  exact ⟨complete s a.1 (h _ (extendPaid s u g)).1.1.2.1,fun _ => a.2⟩

theorem needs116 {xs} (h : earlier xs) : k .inhabit ∈ xs := by
  apply Classical.byContradiction
  intro n
  let s := Trials.scene none true true
  have g : Scope.paid s xs := fun j m =>
    Trials.oldPay none _ _ j (fun e => (n (e ▸ m)).elim) (fun _ => rfl)
  have a := (h s (Trials.unbroken _ _) g).1.1.1.1 .t31
  have d := (a.2.1 Variant.i1 (.inl rfl) 12 (by decide)).1
  exact (by decide : ¬12 ≤ 11) (((d.resolve_left Trials.n10).2.2).resolve_left (by decide : true ≠ false))

def carries (v : Setting) (x : Extra v.a) := ∀ i t, v.a.welcomed i →
  (applyTo v.a x).finalAt v.a.jesus t → ∀ u, t ≤ u → u ≤ v.a.beginning → v.a.alive i u

theorem casesCarry (z : Ticket) (g : z ≠ k .inhabit) :
    carries (Scope.Cases.v z) (Scope.Cases.x z) := by
  intro i t m u d _ _
  have same := m.2.resolve_right (fun p => g p.2)
  refine .inl ⟨same,.inl ?_⟩
  intro e
  subst z
  obtain ⟨j,_,p,l⟩ := u
  have eq : t = 9 := p.2.2.2
  have a := (l t (Nat.le_refl t)).1
  rcases a with a|a
  · have q : 10 ≤ t := a.2.resolve_left (fun r => r rfl)
    omega
  exact Trials.n10 (a.1.symm.trans p.1)

theorem order {xs} (h : smaller xs) : k .arrive ∈ xs ∨ f .past ∈ xs := by
  apply Classical.byContradiction
  intro n
  have localTest (v : Setting) (x : Extra v.a) (q : occupied v) (l : carries v x)
      (a : ∀ i, i ≠ Key.arrive → Role.check v i)
      (d : ∀ i, i ≠ Waiting.Add.past → Waiting.asks v x i) : v.a.goal .t20 := by
    obtain ⟨w,e,_,o⟩ := occupant v q
    subst v
    let s : Scene := ⟨CompleteWork.add w,x⟩
    have u : Scope.paid s xs := by
      rintro (((j|j)|j)|j) m
      · exact a j (by rintro rfl; exact n (.inl m))
      · exact (CompleteWork.preserved _ _).mpr (o _)
      · exact CompleteWork.other _ _
      · exact d j (by rintro rfl; exact n (.inr m))
    exact (h s l u).1 (.original .t20) (by decide)
  have g : carries Conclusions.Costs.v (Scope.Cases.x Conclusions.Costs.z) :=
    casesCarry _ (by decide)
  have a := localTest Conclusions.Costs.v _ Conclusions.Costs.seatV g
    Conclusions.Costs.old Conclusions.Costs.later
  exact a.1 Variant.i0

end Floor
end Basis.Inventory.Edition
