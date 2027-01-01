import Basis.Audit101

/-! Changes that keep every older answer true. In particular, a failure
of authorization and a failure of ability are different possibilities. -/
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open JointWitness (base)
open Variant

abbrev audit (k : Key) : Setting := {base with a := {base.a with
  origin := fun p q => p = F ∧ (q = S ∨ (q = F ∧ k = .notOwnSource))
  mission := fun p q => p = J ∧ (q = S ∨ (q = J ∧ k = .notOwnSender))
  authorized := fun x n => x = some J ∨ (x = some F ∧ (k = .embodied ∨ (k = .license ∧ n = 0)))
  able := fun x _ => x ≠ some F ∨ k ≠ .embodied
  human := fun x => x = some J ∨ (x = some F ∧ k = .embodied)
  bears := fun p n t => n = true ∨ (p = J ∧ 1 ≤ t) ∨
    (p = F ∧ ((k = .sonAlone ∧ t = 1) ∨ (k = .son ∧ t = 2)))
  tick := fun (r : Nat) => if r = 2 ∧ k = .later then 3 else r } }

theorem baseTrue : base.a.Full := all _ (fun i _ => every i)

theorem keeps (k) : (audit k).a.Full := by
  have univ : (audit k).a.Universal (some J) :=
    fun _ => ⟨.inl rfl,.inl (by decide : some J ≠ some F)⟩
  have alive (t) (g : (1:Nat) ≤ t) : (audit k).a.bears J false t := .inr (.inl ⟨rfl,g⟩)
  intro i
  have h := baseTrue i
  cases i <;> try exact h
  case t11 =>
    exact ⟨h.1,fun j a => ⟨(h.2 j a).1,(h.2 j a).2.1,univ _⟩⟩
  case t13 =>
    refine ⟨⟨rfl,rfl,(by decide : true ≠ false),?_⟩,h.2⟩
    intro t g
    have man := alive t g
    have god : (audit k).a.bears J true t := .inl rfl
    refine ⟨?_,_,⟨rfl,god,man⟩,fun _ a => a.1⟩
    intro n
    change Bool at n
    cases n
    · exact iff_of_true man (.inr rfl)
    exact iff_of_true god (.inl rfl)
  case t14 =>
    refine ⟨univ,?_,.inl rfl,h.2.2.2⟩
    intro x p
    obtain ⟨r,g⟩ := p 1
    rcases r with r|⟨u,a|⟨_,a⟩⟩
    · exact r
    · exact g.elim (fun e => (e u).elim) (fun e => (e a).elim)
    · contradiction
  case t15 =>
    refine ⟨h.1,h.2.1,?_,?_,?_,h.2.2.2.2.2⟩
    · exact (by decide : (1:Nat) < 3)
    · change (if (2:Nat) = 2 ∧ k = Key.later then 3 else 2) < 4
      split <;> decide
    · exact (by decide : (1:Nat) < 4)
  case t18 =>
    exact ⟨h.1,fun t g => ⟨alive t (Nat.le_trans (by decide : (1:Nat) ≤ 5) g),(h.2 _ g).2⟩⟩
  case t24 =>
    have a : (audit k).a.origin F S := ⟨rfl,.inl rfl⟩
    have b : (audit k).a.mission J S := ⟨rfl,.inl rfl⟩
    refine ⟨rfl,a,b,S,⟨a,b⟩,?_⟩
    rintro x ⟨⟨_,u|⟨p,_⟩⟩,⟨_,w|⟨q,_⟩⟩⟩
    · exact u
    · exact u
    · exact w
    exact absurd (p.symm.trans q) (by decide : F ≠ J)

theorem keepsExtras (k j) (m : j ∈ extras) (d : j ≠ k) : check (audit k) j := by
  simp only [extras,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact every .bare
  · exact every .earlier
  · exact every .presence
  · exact fun o => d (o.2.elim (fun e => absurd e (by decide : F ≠ S)) (fun b => b.2.symm))
  · exact fun o => d (o.2.elim (fun e => absurd e (by decide : J ≠ S)) (fun b => b.2.symm))
  · rintro p ⟨u,l⟩
    rcases u with a|⟨a,b|⟨b,_⟩⟩
    · exact .inl a
    · exact .inr ⟨a,b⟩
    exact (d b.symm).elim
  · rintro p (a|⟨a,e⟩) b
    · exact (b (Option.some.inj a)).elim
    exact (d e.symm).elim
  · rintro p (h|⟨a,_⟩|⟨_,⟨e,_⟩|⟨_,e⟩⟩)
    · contradiction
    · exact a
    · exact (d e.symm).elim
    · exact absurd e (by decide : (1:Nat) ≠ 2)
  · apply (DirectText.atomize (audit k) (R := fun x y => (audit k).a.tick x < (audit k).a.tick y)).mpr
    change (if (1:Nat) = 2 ∧ k = Key.later then 3 else 1) < (if (2:Nat) = 2 ∧ k = Key.later then 3 else 2) ∧
      (if (2:Nat) = 2 ∧ k = Key.later then 3 else 2) < (if (3:Nat) = 2 ∧ k = Key.later then 3 else 3) ∧
      (if (3:Nat) = 2 ∧ k = Key.later then 3 else 3) < (if (4:Nat) = 2 ∧ k = Key.later then 3 else 4)
    simp [Ne.symm d]
  · exact every .covered
  · exact every .report
  · exact every .bodily
  · exact every .alreadyBorn
  · exact fun _ _ _ => .inl rfl
  · exact every .everyone
  · exact every .arrive
  · exact every .afterThird
  · exact every .lordName
  · exact every .guest
  · exact every .chainText
  · exact every .apostle
  · exact every .firstField
  · exact every .connected
  · exact every .received

theorem individual (k) (d : ¬ check (audit k) k) : lost k := by
  refine ⟨_,keeps k,d,?_⟩
  intro i m ne
  cases e : mark i with
  | contained => exact restore _ m e _ (keeps k)
  | extra => exact keepsExtras _ i ((extraMem _).mpr ⟨m,e⟩) ne
  | context =>
    have c : i ∈ contexts := by
      unfold mark at e
      split at e <;> first | contradiction | split at e <;> first | contradiction | assumption
    simp only [contexts,List.mem_cons,List.not_mem_nil,or_false] at c
    rcases c with rfl|rfl
    · exact every .jurisdiction
    · exact every .dedicated

end Basis.Role
