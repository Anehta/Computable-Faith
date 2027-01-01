import Canon.Life
import Canon.Independence
import Canon.Existence

/-! Each omitted member has one countermodel that satisfies all ten
others. The disease of a missing calendar bound is lateness, not absence. -/
namespace Canon.Life.Loss
open Free

def happens (i : Step) := i ≠ .overlap ∧ i ≠ .change ∧ i ≠ .warning

def human (i : Step) (t : Nat) :=
  (t = 0 ∧ i = .dead) ∨ (t = 1 ∧ i = .rest) ∨
    (happens i ∧ ((t = 2 ∧ i ≠ .byThird) ∨ (2 < t ∧ i ≠ .endures)))

def revive (i : Step) := happens i ∧ i ≠ .guest ∧ i ≠ .raise

noncomputable abbrev exampleOf (i : Step) : Account where
  a := { Construct.sample (fun _ => True) with
    event := happens i
    livesAs := fun _ n t => (n = true ∧ i ≠ .livingGod) ∨ (n = false ∧ human i t)
    bears := fun _ _ _ => i ≠ .embodiment
    dwells := fun _ _ => i ≠ .guest
    revives := fun _ _ _ => revive i }
  readers := ⟨fun _ => True,fun _ => True,fun _ => i ≠ .overlap⟩
  bound := fun _ => i = .overlap ∨ i = .change

variable (i : Step)

theorem human_iff (t : Nat) :
    (exampleOf i).a.lives (exampleOf i).a.jesus t ↔ human i t :=
  ⟨fun h => (h.resolve_left (fun e => Bool.false_ne_true e.1)).2,fun h => Or.inr ⟨rfl,h⟩⟩

theorem keep (ne : i ≠ .endures) (t : Nat) (later : 0 < t) (h : human i t) :
    human i (t+1) := by
  rcases h with ⟨a,_⟩|⟨_,b⟩|⟨ev,ha⟩
  · omega
  · subst i
    right; right
    exact ⟨by unfold happens; decide,Or.inl ⟨by omega,by decide⟩⟩
  · have lo : 2 ≤ t := by rcases ha with a|a <;> omega
    exact Or.inr (Or.inr ⟨ev,Or.inr ⟨by omega,ne⟩⟩)

theorem others (j : Step) (ne : j ≠ i) : law (exampleOf i) j := by
  cases j with
  | overlap => exact ⟨false,trivial,Ne.symm ne,trivial⟩
  | change =>
    intro _ _ h b
    exact b.elim h (Ne.symm ne)
  | warning =>
    intro no _ _
    change ¬ happens i at no
    cases i <;> first | contradiction | change _ = Step.overlap ∨ _ = Step.change; decide |
      exact False.elim (no (by unfold happens; decide))
  | rest =>
    intro y
    have bad := (human_iff i 1).mp y
    rcases bad with ⟨a,_⟩|⟨_,b⟩|⟨_,c⟩
    · contradiction
    · exact ne b.symm
    · rcases c with d|d <;> omega
  | byThird =>
    intro e
    exact ⟨2,(by decide : (0 : Nat) < 2),Nat.le_refl _,
      (human_iff i _).mpr (Or.inr (Or.inr ⟨e,Or.inl ⟨rfl,Ne.symm ne⟩⟩))⟩
  | dead =>
    intro y
    have bad := (human_iff i 0).mp y
    rcases bad with ⟨_,b⟩|⟨a,_⟩|⟨_,c⟩
    · exact ne b.symm
    · contradiction
    · rcases c with d|d <;> omega
  | livingGod => exact Or.inl ⟨rfl,Ne.symm ne⟩
  | embodiment => exact fun _ _ => Ne.symm ne
  | endures =>
    intro t g y
    exact (human_iff i _).mpr (keep i (Ne.symm ne) t g ((human_iff i _).mp y))
  | guest => exact ⟨false,Ne.symm ne⟩
  | raise => exact fun e _ b => ⟨e,b,Ne.symm ne⟩

theorem misses (k : Aim) (hi : i ∈ need k) : ¬ target k (exampleOf i) := by
  have day : target .day (exampleOf i) → i ∉ need .day := by
    intro h
    have dayTwo := (human_iff i 2).mp h.2.1.2.1
    have dayOne : ¬ human i 1 := fun y =>
      (by decide : ¬ (2 : Nat) ≤ 1) (h.2.1.2.2 1 (by decide : (0 : Nat) < 1) ((human_iff i _).mpr y))
    cases i <;> first | decide | exact False.elim (dayOne (by unfold human happens; decide)) |
      exact False.elim ((by unfold human happens; decide : ¬ human _ 2) dayTwo)
  have future : target .life (exampleOf i) → i ∉ need .life := by
    intro h
    have divine : i ≠ .livingGod := (h.1.1.resolve_right
      (fun y => Bool.false_ne_true y.1.symm)).2
    have dead : i ≠ .dead := fun y => h.1.2 ((human_iff _ _).mpr (Or.inl ⟨rfl,y⟩))
    have body : i ≠ .embodiment := (h.2 2 (Nat.le_refl _)).1
    have second := (human_iff i 2).mp (h.2 2 (Nat.le_refl _)).2
    have third := (human_iff i 3).mp (h.2 3 (by decide : (2 : Nat) ≤ 3)).2
    cases i <;> first | decide | contradiction |
      exact False.elim ((by unfold human happens; decide : ¬ human _ 2) second) |
      exact False.elim ((by unfold human happens; decide : ¬ human _ 3) third)
  have gift : target .spirit (exampleOf i) → i ∉ need .spirit := by
    rintro ⟨⟨_,h⟩,_⟩
    change revive i at h
    cases i <;> first | decide | exact False.elim ((by unfold revive happens; decide : ¬ revive _) h)
  intro ok
  cases k with
  | event =>
    change happens i at ok
    cases i <;> first | contradiction | exact (by decide : ¬ _ ∈ need .event) hi |
      exact (by unfold happens; decide : ¬ happens _) ok
  | day => exact day ok hi
  | life => exact future ok hi
  | spirit => exact gift ok hi
  | three =>
    have d := day ok.1
    have f := future ok.2.1
    have g := gift ok.2.2
    cases i <;> first | exact d (by decide) | exact f (by decide) | exact g (by decide)

end Canon.Life.Loss
