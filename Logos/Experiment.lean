import Logos.Concordance
import Logos.Water

/-!
Certificate for the interactive comparison. Counts are counts of
observable settings at any one model delay. They have no probabilistic
meaning. In particular truth of a conditional remains distinct from
truth of its antecedent.
-/
namespace Logos.Experiment
open Concordance Profiles Survey Creed Joint Bits Refinement

def legal (a b c : Bool) := (!a || b) && (!b || c)

def states : List (Bool × Bool × Bool) :=
  [(false,false,false),(false,false,true),(false,true,true),(true,true,true)]

theorem state_iff (a b c : Bool) :
    ((a,b,c) ∈ states ↔ legal a b c = true) ∧
    (legal a b c = true ↔ (a = true → b = true) ∧ (b = true → c = true)) := by
  cases a <;> cases b <;> cases c <;> decide

def Displays (x : Word) (a b c e : Bool) (d : Nat) :=
  ∃ w m, Joined w m ∧ free.map w = x ∧
    Response.Row m.q.v (a = true) (b = true) (c = true) ∧
    (AdditionalSource m ↔ e = true) ∧ m.crown.ascent = 5 ∧ m.crown.coming = 6 + d ∧
    (Union.Together m ↔ c = true)

theorem precise (x : Word) (a b c e : Bool) (d : Nat) :
    Displays x a b c e d ↔ x ∈ options ∧ (a,b,c) ∈ states := by
  rw [(state_iff a b c).1,(state_iff a b c).2]
  constructor
  · rintro ⟨w,m,j,ans,row,_⟩
    have main := j.conforms.2.1
    have can := Survey.necessary ((Contexts.main_iff _).mp main) j.named
    exact ⟨(eight _).mpr ⟨w,restrict j,ans⟩,(Response.rows can _ _ _).mp ⟨_,main,j.named,row⟩⟩
  · rintro ⟨ok,ab,bc⟩
    obtain ⟨w,real,ans⟩ := (eight x).mp ok
    obtain ⟨m,j,row,cup,src,now,thenDay⟩ := realize real (e = true) d ab bc
    exact ⟨w,m,j,ans,row,src,now,thenDay,cup⟩

def settings := options.flatMap fun x => states.flatMap fun y =>
  [(x,y,false),(x,y,true)]

theorem settings_iff (x : Word) (a b c e : Bool) (d : Nat) :
    (x,(a,b,c),e) ∈ settings ↔ Displays x a b c e d := by
  rw [precise]
  constructor
  · intro h
    obtain ⟨y,hy,g⟩ := List.mem_flatMap.mp h
    obtain ⟨z,hz,r⟩ := List.mem_flatMap.mp g
    simp only [List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at r
    rcases r with ⟨rfl,rfl,_⟩|⟨rfl,rfl,_⟩ <;> exact ⟨hy,hz⟩
  · rintro ⟨hx,hs⟩
    exact List.mem_flatMap.mpr ⟨_,hx,List.mem_flatMap.mpr ⟨_,hs,by cases e <;> simp⟩⟩

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

theorem counts :
    settings.length = 64 ∧ settings.Nodup ∧
    (settings.filter fun p => p.2.1.2.2).length = 48 ∧
    (settings.filter fun p => p.2.1.1).length = 16 := by decide

theorem two_payoffs :
    Contingent.payoff Finite.pair Finite.pair (Water.matrix 9 1) Water.follow id = 36 ∧
    Contingent.payoff Finite.pair Finite.pair (Water.matrix 9 1) Water.equal id = 20 ∧
    Contingent.payoff Finite.pair Finite.pair (Water.matrix 9 1) Water.follow (Prudence.cap 1) = 18 ∧
    Contingent.payoff Finite.pair Finite.pair (Water.matrix 9 1) Water.equal (Prudence.cap 1) = 20 := by
  decide

end Logos.Experiment
