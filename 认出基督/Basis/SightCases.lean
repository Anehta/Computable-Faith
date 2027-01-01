import Basis.SightPair

/-! An unspecified representation can be chosen after learning the
answer. Quantify it away to expose its exact price, even for questions
and speakers unrelated to the title. Remove the five safeguards
separately and construct a replacement chart for each omission. -/
namespace Basis.Sight
open Replies
set_option maxHeartbeats 6500000
set_option maxRecDepth 7200
variable {W K Y : Type} (f : W → Y) (a c : K → Prop) (k : K)

def fitted (u : W) : Lens W K where
  X := Bool
  here := false
  code _ := u
  content i y := a i ∨ (i ≠ k ∧ y = true)
  trusts := atPoint true

theorem fit (u : W) (h : c k → a k) :
    ∀ r, audit (fitted a k u) f a c k r := by
  intro r
  cases r with
  | refer => exact fun _ => ⟨fun g => g.elim id (fun t => False.elim (Bool.noConfusion t.2)),Or.inl⟩
  | cover =>
    intro x y _
    change (a k ∨ (k ≠ k ∧ x = true)) ↔ _
    simp [fitted]
  | own => rfl
  | enter =>
    intro i s
    by_cases e : i = k
    · subst i; exact .inl (h s)
    exact .inr ⟨e,rfl⟩
  | agree => exact agrees _

theorem hidden (u : W) (q : separates f) :
    (∃ l : Lens W K, ∀ r, audit l f a c k r) ↔ (c k → a k) := by
  constructor
  · rintro ⟨l,s⟩ t
    exact result l f a c k q t s
  exact fun h => ⟨_,fit f a c k u h⟩

def bad (r : Rule) (u v : W) : Lens W K where
  X := Bool
  here := false
  code x := if r = .own ∧ x = true then v else u
  content i y := a i ∨ r = .refer ∨ ((r = .cover ∨ r = .own) ∧ y = true)
  trusts p := r = .agree ∨ p (decide (r = .own ∨ r = .cover))

theorem skipOne (r : Rule) (u v : W) (dif : u ≠ v) :
    ∀ i, i ≠ r → audit (bad a r u v) f a c k i := by
  intro i e
  cases i with
  | refer =>
    intro j
    change (a j ∨ r = .refer ∨ ((_ ∨ _) ∧ false = true)) ↔ _
    simp [Ne.symm e]
  | cover =>
    intro x y d
    by_cases h : r = .own
    · subst r
      have samexy : x = y := by
        cases x <;> cases y <;> simp [bad,dif,Ne.symm dif] at d ⊢
      rw [samexy]
    simp [bad,Ne.symm e,h]
  | own =>
    apply Or.inr
    simp [Function.comp,bad,Ne.symm e]
  | enter =>
    intro j _
    cases r <;> simp [bad] at e ⊢
  | agree =>
    intro p q m n
    exact ⟨_,m.resolve_left (Ne.symm e),n.resolve_left (Ne.symm e)⟩

theorem loss (u v : W) (dif : u ≠ v) (q : separates f) (b : c k) (n : ¬a k) (r : Rule) :
    ∃ l : Lens W K, ¬ audit l f a c k r ∧ ∀ i, i ≠ r → audit l f a c k i := by
  have g := skipOne f a c k r u v dif
  refine ⟨_,?_,g⟩
  intro h
  apply n
  apply result (bad a r u v) f a c k q b
  intro i
  by_cases e : i = r
  · exact e.symm ▸ h
  exact g _ e

theorem exactList (u v : W) (dif : u ≠ v) (q : separates f) (b : c k) (n : ¬a k)
    (S : Rule → Prop) :
    (∀ l : Lens W K, (∀ i, S i → audit l f a c k i) → a k) ↔ ∀ i, S i := by
  constructor
  · intro h i
    apply Classical.byContradiction
    intro e
    exact n (h (bad a i u v) fun j m => skipOne f a c k i u v dif j (fun z => e (z ▸ m)))
  exact fun g l h => result l f a c k q b (fun i => h i (g i))

variable (w : Inquiry)
theorem selfAlias (h : (info w).goal .t07) (v) (s : firstTen w v) (u : (info w).W) :
    (∃ l, ∀ r, selfTest w l r) ↔ named w := by
  apply Iff.trans (hidden (image w) (trueOf (named w) w.d) w.d.convinced .messiah u h)
  exact ⟨fun t => t (sincereAnswer _ v s),fun n _ => n⟩

theorem msgAlias (h : (info w).goal .t03) (s : sent w) (u : (info w).W) :
    (∃ l, ∀ r, msgTest w l r) ↔ named w := by
  apply Iff.trans (hidden (ground w) (Bethlehem.actual w.a.h.christ w.a.r)
    (commissioned w) (proposal w) u h.1)
  exact ⟨fun t => t (attested _ s),fun n _ => n⟩

end Basis.Sight
