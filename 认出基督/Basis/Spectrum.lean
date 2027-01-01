import Basis.Cube

/-! Keep all 31 formulas literally fixed. Project every possible model
to 31 truth values and characterize the entire image. There are only
two independent restrictions on complete rows, one for item 5, one for
item 9. No new assumption, including an interpretation of the Bible,
is made about the original data. -/
namespace Basis.Spectrum
open Variant Canon.Free Logos

def compatible (p : Item → Prop) :=
    (p .t06 → p .t13 → p .t05) ∧
    (p .t04 → (p .t01 ∨ p .t08) → (p .t05 ∨ p .t13) → p .t09)

theorem necessary (a : Data) : compatible a.goal := by
  constructor
  · intro u v
    obtain ⟨x,_,only⟩ := u.2.2
    exact ⟨v.1.1.symm,v.1.2.1,fun p b => (only p b).trans (only _ v.1.2.1).symm⟩
  · intro created nature child
    have e : a.root = a.essence a.jesus := by
      rcases nature with ⟨x,h,_⟩ | g
      · exact (h.2.2.2 _).trans (h.2.2.2 _).symm
      · exact (g.2.2.1 _).symm
    exact ⟨child.elim (fun h => h.2.1) (fun h => h.1.2.1),
      fun m => (created.1 _ m).2 e⟩

variable (b : Bits)
abbrev yes (i : Item) := b i = true
abbrev law := compatible (yes b)
abbrev bound := yes b .t05 ∨ yes b .t13
abbrev common := yes b .t01 ∨ yes b .t08
def locus := if common b then 0 else 1
def word := if bound b then J else F
def third := if b .t08 then S else F
def born (p : Position) :=
  (p = J ∧ (bound b ∨ yes b .t09)) ∨
  (p = S ∧ (¬bound b ∧ ¬yes b .t09 ∨ yes b .t13 ∧ ¬yes b .t05))
def created (x : Nat) := 2 ≤ x ∨ (x = locus b ∧ bound b ∧ ¬yes b .t09)

abbrev showRow : Data :=
  { scene b False with
    word := word b
    spirit := third b
    helper := third b
    essence := fun p => if p = J then locus b else 0
    begotten := born b
    made := created b
    through := fun _ x => x ≠ 3 ∨ yes b .t10
    visible := fun x => x = 2 ∧ yes b .t04
    named := fun _ => some (word b)
    source := fun _ => third b
    who := fun _ => some (word b)
    heals := fun _ _ => True
    livesAs := fun _ n t => if n then yes b .t18 else 5 ≤ t
    event := yes b .t17
    lord := fun _ => yes b .t22
    revives := fun _ _ _ => yes b .t23
    mission := fun _ p => p = third b
    origin := fun _ p => p = third b ∧ yes b .t24
    glory := fun _ => yes b .t25
    moved := fun _ _ => yes b .t26
    behind := fun _ _ => True }

theorem location : locus b ≤ 1 := by unfold locus; split <;> decide
theorem same (h : common b) : ∀ p, (showRow b).essence p = 0 := by
  intro p
  change (if p = J then locus b else 0) = 0
  simp [locus,h]

theorem bit01 : (showRow b).goal .t01 ↔ yes b .t01 := by
  constructor
  · rintro ⟨x,h,_⟩
    have l : x = 0 ∧ ((0:Nat) ≠ 0 ∨ yes b .t01) := h.1 0
    exact l.2.resolve_left (fun g => g rfl)
  · intro t
    exact ⟨0,⟨fun _ => ⟨rfl,.inr t⟩,fun _ => trivial,fun _ => id,same b (.inl t)⟩,
      fun _ h => (h.1 0).1⟩

theorem bit04 (ok : law b) : (showRow b).goal .t04 ↔ yes b .t04 := by
  constructor
  · rintro ⟨_,⟨_,v,_⟩,_⟩
    exact v.2
  · intro a
    have nz : ∀ x, created b x → x ≠ 0 := by
      rintro x (large|⟨e,h,no⟩)
      · omega
      · have out : ¬common b := fun c => no (ok.2 a c h)
        rw [e,locus,if_neg out]
        decide
    exact ⟨fun x m => ⟨⟨rfl,.inl (nz _ m)⟩,(nz _ m).symm⟩,
      ⟨2,⟨rfl,a⟩,.inl (Nat.le_refl _),.inl (by decide : (2:Nat) ≠ 3)⟩,
      ⟨4,fun v => (by decide : (4:Nat) ≠ 2) v.1,.inl (by decide : (2:Nat) ≤ 4),
        .inl (by decide : (4:Nat) ≠ 3)⟩⟩

theorem bit05 : (showRow b).goal .t05 ↔ yes b .t05 := by
  constructor
  · rintro ⟨eq,_,h⟩
    apply Classical.byContradiction
    intro no
    have b13 : yes b .t13 := by
      apply Classical.byContradiction
      intro bad
      have out : ¬bound b := fun x => x.elim no bad
      change J = word b at eq
      simp [word,out,J,F] at eq
    exact (by decide : S ≠ J) (h S (.inr ⟨rfl,.inr ⟨b13,no⟩⟩))
  · intro y
    have a : bound b := .inl y
    refine ⟨show J = word b by simp [word,a],.inl ⟨rfl,.inl a⟩,?_⟩
    rintro p (⟨e,_⟩|⟨_,⟨n,_⟩|⟨_,n⟩⟩)
    · exact e
    · exact (n a).elim
    · exact (n y).elim

theorem bit06 (ok : law b) : (showRow b).goal .t06 ↔ yes b .t06 := by
  constructor
  · rintro ⟨_,⟨_,a,_⟩,_⟩
    exact a.2
  · intro a
    refine ⟨fun _ => trivial,⟨false,⟨rfl,a⟩,trivial,trivial,rfl,rfl,rfl⟩,?_⟩
    have never : ¬(yes b .t13 ∧ ¬yes b .t05) := fun h => h.2 (ok.1 a h.1)
    by_cases j : bound b ∨ yes b .t09
    · refine ⟨J,.inl ⟨rfl,j⟩,?_⟩
      rintro p (⟨e,_⟩|⟨_,⟨u,v⟩|bad⟩)
      · exact e
      · exact (j.elim u v).elim
      · exact (never bad).elim
    · have none := not_or.mp j
      exact ⟨S,.inr ⟨rfl,.inl none⟩,fun _ h => (h.resolve_left (fun e => j e.2)).1⟩

theorem bit08 : (showRow b).goal .t08 ↔ yes b .t08 := by
  constructor
  · intro h
    have ne : F ≠ third b := h.1.2.1
    apply Classical.byContradiction
    intro no
    exact ne (by simp [third,show b .t08 ≠ true from no])
  · intro a
    have e : third b = S := by simp [third,show b .t08 = true from a]
    refine ⟨?_,?_,same b (.inr a),fun _ => trivial,fun _ => id⟩
    · change F ≠ J ∧ F ≠ third b ∧ J ≠ third b
      rw [e]
      decide
    · intro p
      change p = F ∨ p = J ∨ p = third b
      rw [e]
      cases p with
      | none => exact .inl rfl
      | some x =>
        cases x
        · exact .inr (.inl rfl)
        · exact .inr (.inr rfl)

theorem bit09 : (showRow b).goal .t09 ↔ yes b .t09 := by
  have e : (showRow b).essence J = locus b := rfl
  constructor
  · rintro ⟨h,n⟩
    apply Classical.byContradiction
    intro no
    have bornJ := h.resolve_right (fun u => (by decide : J ≠ S) u.1)
    exact n (.inr ⟨e,bornJ.2.resolve_right no,no⟩)
  · intro a
    refine ⟨.inl ⟨rfl,.inr a⟩,?_⟩
    rintro (big|⟨_,_,n⟩)
    · change 2 ≤ (showRow b).essence J at big
      rw [e] at big
      exact Nat.not_succ_le_self 1 (Nat.le_trans big (location b))
    · exact n a

theorem bit10 : (showRow b).goal .t10 ↔ yes b .t10 := by
  exact ⟨fun h => (h 3 (.inl (by decide : (2:Nat) ≤ 3))).resolve_left (fun g => g rfl),
    fun a _ _ => .inr a⟩

end Basis.Spectrum
