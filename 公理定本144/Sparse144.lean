import Omit144

/-! A two-person model constructed for any sublist of the 22. The
record changes with the chosen tests. A proof in this model recovers
all its required positive inputs. Special omissions for place, sight,
continuous life and indwelling are handled in the next file. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Detail.Sparse
open Variant
open Trials (n01 n10)
abbrev world := Trials.scene none false true
theorem yes0 : received world i0 := .inr ⟨rfl,.inl rfl⟩
theorem yes1 : received world i1 := .inl rfl

variable (xs : List Rule)
abbrev named (i : Agent) := received world i ∧ Rule.book ∈ xs
abbrev summoned (t : Nat) := t = 9 ∧ Rule.summons ∈ xs
abbrev group (i : Agent) (t : Nat) := named xs i ∧ summoned xs t ∧ Rule.gather ∈ xs
abbrev transformed (i : Agent) (t : Nat) := group xs i t ∧
    (i = i1 → Rule.departed ∈ xs) ∧ (i ≠ i1 → Rule.living ∈ xs)
abbrev clad (i : Agent) (t : Nat) := transformed xs i 9 ∧ Rule.clothing ∈ xs ∧
    (Rule.keep ∈ xs ∨ t = 9)
abbrev member (i : Agent) := (i = i0 ∧ Rule.indwelling ∈ xs) ∨
    (named xs i ∧ Rule.lamb ∈ xs)
abbrev son (i : Agent) := member xs i ∧ Rule.adoption ∈ xs
abbrev successor (i : Agent) := son xs i ∧ Rule.inherit ∈ xs
abbrev acts (i : Agent) (t : Nat) := successor xs i ∧ group xs i 9 ∧ Rule.worship ∈ xs ∧
    (t = 9 ∨ (Rule.enduring ∈ xs ∧ clad xs i t))
abbrev sparse : Record world where
  rests p := p = J
  covenant p := p = J
  call := summoned xs
  written := named xs
  attends := group xs
  changed := transformed xs
  clothed := clad xs
  belongs := member xs
  adopted := son xs
  heir := successor xs
  pleads i := member xs i ∧ Rule.advocate ∈ xs
  condemned _ := Rule.verdict ∉ xs
  serves := acts xs
  loves i j t := acts xs i t ∧ named xs j ∧ Rule.love ∈ xs

abbrev model : Model := ⟨world,sparse xs⟩

theorem fits : reads world (sparse xs) xs := by
  intro j m
  cases j with
  | descent => rfl
  | covenant => exact fun p h => Trials.ministryOnly none p h
  | title => exact fun _ h => h.1
  | summons =>
    intro t g
    obtain ⟨_,_,f,_⟩ := g
    exact ⟨f.1,m⟩
  | book => exact fun i a => ⟨a,m⟩
  | gather => exact fun _ _ a b => ⟨a,b,m⟩
  | face => exact fun _ _ u => ⟨u.2.1.1,.inr (by decide)⟩
  | place => exact fun _ _ _ => .inr (by decide)
  | departed => exact fun _ _ d _ u => ⟨u,fun _ => m,fun n => (n d).elim⟩
  | living => exact fun _ _ l u => ⟨u,fun n => (l n).elim,fun _ => m⟩
  | clothing =>
    intro i t u
    have e : t = 9 := u.1.2.1.1
    subst t
    exact ⟨u,m,.inr rfl⟩
  | keep => exact fun _ _ u _ => ⟨u.1,u.2.1,.inl m⟩
  | passage =>
    intro i t u n l _
    have e : t = 9 := u.1.2.1.1
    exact .inr ⟨e ▸ l,.inl (by decide),.inl rfl⟩
  | indwelling => exact fun _ u => .inl ⟨u.2,m⟩
  | lamb => exact fun _ u => .inr ⟨u,m⟩
  | adoption => exact fun _ u _ => ⟨u,m⟩
  | inherit => exact fun _ u => ⟨u,m⟩
  | advocate => exact fun _ u _ => ⟨u,m⟩
  | verdict => exact fun _ _ _ _ _ h => h m
  | worship =>
    intro i t u v
    have e : t = 9 := v.2.1.1
    subst t
    exact ⟨u,v,m,.inl rfl⟩
  | enduring => exact fun _ _ a c => ⟨a.1,a.2.1,a.2.2.1,.inr ⟨m,c⟩⟩
  | love => exact fun _ _ _ _ u v => ⟨u,v,m⟩

theorem take {q} (h : implies q xs) : answer world (sparse xs) q :=
  (normal _ _ _).mp h (model xs) ((parts _ _).mpr ⟨fun j _ => Trials.good none j,fits xs⟩)

theorem fromBody (a : transformed xs i0 9) (b : transformed xs i1 9) : bodies ⊆ xs := by
  simp only [bodies,called,List.append_subset,List.cons_subset]
  exact ⟨⟨a.1.2.1.2,a.1.1.2,a.1.2.2,List.nil_subset _⟩,b.2.1 rfl,a.2.2 n01,List.nil_subset _⟩

theorem fromClothed (a : clad xs i0 10) (b : clad xs i1 10) : safeBody ⊆ xs := by
  simp only [safeBody,List.append_subset,List.cons_subset]
  exact ⟨fromBody _ a.1 b.1,a.2.1,a.2.2.resolve_right (by decide),List.nil_subset _⟩

theorem fromActs (a : acts xs i0 10) (b : acts xs i1 10) : work ⊆ xs := by
  have x := a.2.2.2.resolve_left (by decide)
  have y := b.2.2.2.resolve_left (by decide)
  have v := b.1.1.1.resolve_left (fun n => n10 n.1)
  simp only [work,List.append_subset,List.cons_subset]
  exact ⟨fromClothed _ x.2 y.2,v.2,b.1.1.2,b.1.2,a.2.2.1,x.1,List.nil_subset _⟩
end Detail.Sparse
end Basis.Inventory.Edition
