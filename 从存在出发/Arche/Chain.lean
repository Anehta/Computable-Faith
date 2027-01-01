import Arche.Bare

/-!
A small form of the maximal principle proved directly from classical choice.
If a family of subsets contains the empty set, admits every single addition,
and contains the union of each chain in it, it contains the full set.

We build a comparable tower, rather than assume an enumeration or a finite
population. Members of a subset are represented by predicates.
-/
namespace Arche.Chain

universe u
variable {X : Type u}

abbrev Group (X : Type u) := X → Prop
def Sub (p q : Group X) := ∀ x, p x → q x
def EmptyG (_ : X) := False
def FullG (_ : X) := True
def Add (p : Group X) (a : X) : Group X := fun i => p i ∨ i = a
def Union (family : Group X → Prop) : Group X :=
  fun x => ∃ p, family p ∧ p x
def Linear (family : Group X → Prop) :=
  ∀ A B, family A → family B → Sub A B ∨ Sub B A

theorem le_self (a : Group X) : Sub a a := fun _ h => h

theorem antisym {a b : Group X} (ab : Sub a b) (ba : Sub b a) : a = b :=
  funext fun x => propext ⟨ab x,ba x⟩

theorem trans {a b c : Group X} (ab : Sub a b) (bc : Sub b c) : Sub a c :=
  fun i u => bc i (ab i u)

theorem member {A : Group X} {F : Group X → Prop} (a : F A) :
    Sub A (Union F) := fun _ x => ⟨A,a,x⟩

section
variable (choose : Group X → X)

def Next (p : Group X) := Add p (choose p)

inductive Stage : Group X → Prop
  | zero : Stage EmptyG
  | step {p} : Stage p → Stage (Next choose p)
  | limit {F : Group X → Prop} : (∀ p, F p → Stage p) → Stage (Union F)

def Tight (a : Group X) :=
  ∀ b, Stage choose b → Sub b a → b = a ∨ Sub (Next choose b) a

theorem extend (a : Group X) : Sub a (Next choose a) := fun _ h => Or.inl h

theorem compareWith {a : Group X} (h : Tight choose a) {b} (k : Stage choose b) :
    Sub b a ∨ Sub (Next choose a) b := by
  induction k with
  | zero => exact Or.inl fun _ z => False.elim z
  | @step p st ih =>
    rcases ih with le | ge
    · rcases h p st le with eq | lower
      · subst p; exact Or.inr (le_self _)
      · exact Or.inl lower
    · exact Or.inr (trans ge (extend _ _))
  | @limit F _ ih =>
    by_cases big : ∃ p, F p ∧ Sub (Next choose a) p
    · obtain ⟨p,hp,sp⟩ := big
      exact Or.inr (trans sp (member hp))
    · left
      rintro i ⟨p,hp,ip⟩
      rcases ih p hp with lower | upper
      · exact lower i ip
      · exact False.elim (big ⟨p,hp,upper⟩)

theorem tight {a : Group X} (h : Stage choose a) : Tight choose a := by
  induction h with
  | zero =>
    intro b _ below
    exact Or.inl (antisym below fun _ bad => False.elim bad)
  | @step p _ ih =>
    intro b sb below
    rcases compareWith choose ih sb with le|ge
    · rcases ih b sb le with eq|proper
      · subst b; exact Or.inr (le_self _)
      · exact Or.inr (trans proper (extend _ _))
    · exact Or.inl (antisym below ge)
  | @limit F _ ih =>
    intro b sb below
    by_cases all : Sub (Union F) b
    · exact Or.inl (antisym below all)
    · have missing : ∃ p, F p ∧ ¬ Sub p b := by
        apply Classical.byContradiction
        intro no
        apply all
        rintro i ⟨p,hp,ip⟩
        exact Classical.byContradiction fun n => no ⟨p,hp,fun l => n (l i ip)⟩
      obtain ⟨p,hp,missing⟩ := missing
      have g := ih p hp
      rcases compareWith choose g sb with le|ge
      · rcases g b sb le with eq | proper
        · exact False.elim (missing (eq ▸ le_self _))
        · exact Or.inr (trans proper (member hp))
      · exact False.elim (missing (trans (extend _ _) ge))

theorem tower : Linear (Stage choose) := by
  intro a b h k
  rcases compareWith choose (tight _ h) k with left|right
  · exact Or.inr left
  · exact Or.inl (trans (extend _ _) right)

theorem top (fresh : ∀ s : Group X, (∃ x, ¬s x) → ¬s (choose s)) :
    Stage choose FullG := by
  let t := Union (Stage choose)
  have h : Stage choose t := .limit (fun _ i => i)
  have yes : t (choose t) := ⟨_, Stage.step h, Or.inr rfl⟩
  have all : FullG = t := antisym
    (fun x _ => Classical.byContradiction fun miss => fresh t ⟨x,miss⟩ yes)
    (fun _ _ => trivial)
  exact all.symm ▸ h

end

theorem induction (P : Group X → Prop) (zero : P EmptyG)
    (one : ∀ s x, P s → P (Add s x))
    (lim : ∀ F, Linear F → (∀ s, F s → P s) → P (Union F)) :
    P FullG := by
  classical
  by_cases h : Nonempty X
  · let c (s : Group X) := if f : ∃ x, ¬s x then Classical.choose f else Classical.choice h
    have fresh (s : Group X) (f : ∃ x, ¬s x) : ¬s (c s) := by
      simp only [c,dif_pos f]
      exact Classical.choose_spec f
    have extendAll {s} (st : Stage c s) : P s := by
      induction st with
      | zero => exact zero
      | step _ ih => exact one _ _ ih
      | limit stage ih =>
        exact lim _ (fun a b ha hb => tower c a b (stage _ ha) (stage _ hb)) ih
    exact extendAll (top c fresh)
  · have no : (FullG : Group X) = EmptyG :=
      funext fun x => False.elim (h ⟨x⟩)
    rw [no]
    exact zero

end Arche.Chain
