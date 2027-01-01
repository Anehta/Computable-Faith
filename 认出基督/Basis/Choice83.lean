import Basis.Time83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant

def rising (w : Setting) (r : w.a.I → Nat) :=
  ∀ i j, w.a.sends i j → r i < r j

theorem forwardInTime (w) (r) (g : rising w r) {i j} (h : Walk w.a.sends i j) :
    i = j ∨ r i < r j := by
  induction h with
  | stay => exact .inl rfl
  | step _ b ih =>
    exact .inr (Nat.lt_of_le_of_lt (ih.elim (fun e => Nat.le_of_eq (congrArg r e))
      Nat.le_of_lt) (g _ _ b))

theorem oldTrap (w) (a : Transport.parent w) (r) (g : rising w r) :
    line w ↔ w.a.apostolic w.a.first := by
  refine ⟨?_,apostle _⟩
  rintro ⟨i,b,p⟩
  have q := Transport.change (a i) (s := w.a.sends) (fun _ _ e => e.1)
  rcases forwardInTime _ r g p with e|l
  · exact e ▸ b
  rcases forwardInTime _ r g q with e|t
  · exact e.symm ▸ b
  exact (Nat.lt_irrefl _ (Nat.lt_trans t l)).elim

theorem orderedPattern (s : Key → Prop) :
    (∃ v, accept v chronological ∧ ∀ i ∈ DirectText.menu, DirectText.check v i ↔ s i) ↔
    (∀ i ∈ givenOld, s i) ∧ s .arrive ∧ s .jurisdiction := by
  constructor
  · rintro ⟨v,h,u⟩
    obtain ⟨a,c⟩ := (pattern s).mp ⟨v,fun k m => h k (List.mem_cons_of_mem _ m),u⟩
    have e := (u _ (by decide : Key.arrive ∈ DirectText.menu)).mp (h .arrive (by decide))
    exact ⟨a,e,c e⟩
  rintro ⟨a,e,c⟩
  obtain ⟨v,h,u⟩ := (pattern s).mpr ⟨a,fun _ => c⟩
  refine ⟨v,?_,u⟩
  intro i m
  rcases List.mem_cons.mp m with rfl|b
  · exact (u _ (by decide : Key.arrive ∈ DirectText.menu)).mpr e
  exact h i b

theorem noLoop : ∃ v, accept v chronological ∧ (∃ r, rising v r) ∧
    ¬v.a.apostolic v.a.first ∧ ¬v.a.membersSent v.a.first v.field ∧
    ¬DirectText.accept v DirectText.menu := by
  let s := fun k => k = Key.arrive
  have b : ¬DirectText.check (sample s) .apostle :=
    fun h => absurd ((switches s _ (by decide : Key.apostle ∈ modified)).mp h) (by decide)
  refine ⟨sample s,?_,⟨rank,(strictOrder s).mpr (by decide)⟩,b,?_,fun h => b (h _ (by decide))⟩
  · intro i m
    rcases List.mem_cons.mp m with rfl|u
    · exact (switches s _ (by decide : Key.arrive ∈ modified)).mpr rfl
    exact stays s i u
  exact fun h => absurd ((switches s _ (by decide : Key.firstField ∈ modified)).mp h) (by decide)

theorem orderedExtras (xs) (m : xs ⊆ chronological) :
    (∀ v, ordered v → accept v xs → accept v chronological) ↔ extras ⊆ xs := by
  constructor
  · intro h k a
    obtain ⟨v,f,p,n,r⟩ := timed_loss _ a
    apply Classical.byContradiction
    intro g
    apply n
    apply h v ⟨f,p⟩ _ _ (List.mem_cons_of_mem _ ((contains _).mp a).1)
    intro j q
    rcases List.mem_cons.mp (m q) with rfl|t
    · exact p
    exact r j t (by rintro rfl; exact g q)
  exact fun u v f a => (orderedBalance _).mpr ⟨f,fun _ h => a _ (u h)⟩

end Basis.Rooted
