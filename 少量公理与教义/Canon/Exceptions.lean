import Canon.Menu

namespace Canon.Menu
open Free Combine
open Life (Account)

def Failure (xs : List Choice) :=
  ∃ m, ¬ Full m ∧ ∀ a, a ∉ xs → law m a

theorem hit {xs miss : List Choice} (ok : Enough law Full xs) (g : Failure miss) :
    ∃ i ∈ miss, i ∈ xs := by
  obtain ⟨m,no,f⟩ := g
  apply Classical.byContradiction
  intro bad
  exact no (ok m fun i hi => f i fun h => bad ⟨i,h,hi⟩)

abbrev yes : Sheet := fun _ => True
noncomputable abbrev origin := study yes

theorem all_ok : ∀ c, law origin c := by
  have ok := both yes ⟨trivial,trivial,trivial,trivial⟩ ⟨trivial,trivial,trivial⟩
  intro c
  cases c with
  | item t =>
    change (together yes).goal t
    rw [same yes ⟨trivial,trivial,trivial,trivial⟩];trivial
  | creation w => exact ok.1 w
  | life i => exact ok.2 i
  | link => exact fun _ _ _ => trivial
  | start => exact Nat.le_refl _

theorem isolate (i : Item) (hi : i ∈ other) : Failure [.item i] := by
  let p : Sheet := fun j => j ≠ i
  have hv : Four p ∧ Three p := (list_iff _).mpr fun _ h e => (other_spec i).mp hi (e ▸ h)
  have ok := both p hv.1 hv.2
  refine ⟨study p,fun h => ?_,?_⟩
  · have g : (together p).goal i := h i
    rw [same _ hv.1] at g
    exact g rfl
  · intro c ne
    cases c with
    | item t =>
      change (together p).goal t
      rw [same p hv.1]
      exact fun e => ne (by rw [e];simp)
    | creation w => exact ok.1 w
    | life j => exact ok.2 j
    | link => exact fun _ _ _ => trivial
    | start => exact Nat.le_refl _

theorem main {xs : List Choice} (h : Enough law Full xs) : Main xs := by
  intro i hi
  simpa using hit h (isolate i hi)

namespace Making
inductive Gap where
  | via | self | day | night
  deriving DecidableEq, Repr

def miss : Gap → List Choice
  | .via => [.item .t10,.creation .via]
  | .self => [.item .t04,.item .t09,.creation .noSelf]
  | .day => [.item .t04,.creation .visible]
  | .night => [.item .t04,.creation .invisible]

noncomputable abbrev model (g : Gap) : Account :=
  { origin with a := { together yes with
    made := fun x => g = .self ∨ x ≠ 0
    through := fun _ x => g ≠ .via ∨ x ≠ 3
    visible := fun x => g = .night ∨ (g ≠ .day ∧ x = 1) } }

variable (g : Gap)

theorem outside_works (i : Word.Term) (ne : Choice.creation i ∉ miss g) :
    Word.law (model g).a i := by
  cases i with
  | via =>
    have n : g ≠ .via := by intro e; subst g; exact ne (by decide)
    exact fun _ _ => Or.inl n
  | noSelf =>
    have n : g ≠ .self := by intro e; subst g; exact ne (by decide)
    exact fun _ made _ => False.elim ((made.resolve_left n) rfl)
  | other => exact fun _ ne => Or.inr ne
  | visible =>
    have n : g ≠ .day := by intro e; subst g; exact ne (by decide)
    exact ⟨1,Or.inr ⟨n,rfl⟩,Or.inr (by decide : (1:Nat) ≠ 0)⟩
  | invisible =>
    have n : g ≠ .night := by intro e; subst g; exact ne (by decide)
    exact ⟨2,fun f => (by decide : (2:Nat) ≠ 1) (f.resolve_left n).2,
      Or.inr (by decide : (2:Nat) ≠ 0)⟩
  | order => exact fun _ _ _ _ => ⟨rfl,Or.inl trivial⟩
  | word => exact all_ok (.creation .word)
  | jesus => exact all_ok (.creation .jesus)
  | only => exact all_ok (.creation .only)

theorem outside_questions (i : Item) (ne : Choice.item i ∉ miss g) :
    (model g).a.goal i := by
  cases i
  case t04 =>
    have v : g = .via := by cases g <;> first | rfl | exact False.elim (ne (by decide))
    exact ⟨fun x a => ⟨⟨rfl,Or.inl trivial⟩,Ne.symm (a.resolve_left (by rw [v];decide))⟩,
      ⟨1,Or.inr ⟨by rw [v];decide,rfl⟩,Or.inr (by decide : (1:Nat) ≠ 0),
        Or.inr (by decide : (1:Nat) ≠ 3)⟩,
      2,fun e => (by decide : (2:Nat) ≠ 1) (e.resolve_left (by rw [v];decide)).2,
        Or.inr (by decide : (2:Nat) ≠ 0),Or.inr (by decide : (2:Nat) ≠ 3)⟩
  case t09 =>
    have n : g ≠ .self := by intro e; subst g; exact ne (by decide)
    exact ⟨(show origin.a.goal .t09 from all_ok (.item .t09)).1,fun a => (a.resolve_left n) rfl⟩
  case t10 =>
    have n : g ≠ .via := by intro e; subst g; exact ne (by decide)
    exact fun _ _ => Or.inl n
  case t01 => exact all_ok (.item .t01)
  case t02 => exact all_ok (.item .t02)
  case t03 => exact all_ok (.item .t03)
  case t05 => exact all_ok (.item .t05)
  case t06 => exact all_ok (.item .t06)
  case t07 => exact all_ok (.item .t07)
  case t08 => exact all_ok (.item .t08)
  case t11 => exact all_ok (.item .t11)
  case t12 => exact all_ok (.item .t12)
  case t13 => exact all_ok (.item .t13)
  case t14 => exact all_ok (.item .t14)
  case t15 => exact all_ok (.item .t15)
  case t16 => exact all_ok (.item .t16)
  case t17 => exact all_ok (.item .t17)
  case t18 => exact all_ok (.item .t18)
  case t19 => exact all_ok (.item .t19)
  case t20 => exact all_ok (.item .t20)
  case t21 => exact all_ok (.item .t21)
  case t22 => exact all_ok (.item .t22)
  case t23 => exact all_ok (.item .t23)
  case t24 => exact all_ok (.item .t24)
  case t25 => exact all_ok (.item .t25)
  case t26 => exact all_ok (.item .t26)
  case t27 => exact all_ok (.item .t27)
  case t28 => exact all_ok (.item .t28)
  case t29 => exact all_ok (.item .t29)
  case t30 => exact all_ok (.item .t30)
  case t31 => exact all_ok (.item .t31)

theorem failed : ¬ Full (model g) := by
  intro h
  cases g with
  | via =>
    exact ((h .t10) 3 (Or.inr (by decide : (3:Nat) ≠ 0))).elim (fun n => n rfl) (fun n => n rfl)
  | self => exact (h .t09).2 (Or.inl rfl)
  | day =>
    obtain ⟨x,v,_⟩ := (h .t04).2.1
    exact v.elim (by decide : Gap.day ≠ Gap.night) (fun a => a.1 rfl)
  | night =>
    obtain ⟨x,v,_⟩ := (h .t04).2.2
    exact v (Or.inl rfl)

theorem counter : Failure (miss g) := by
  refine ⟨model g,failed g,?_⟩
  intro i ne
  cases i with
  | item t => exact outside_questions g t ne
  | creation j => exact outside_works g j ne
  | life s =>
    cases s with
    | overlap => exact all_ok (.life .overlap)
    | change => exact all_ok (.life .change)
    | warning => exact all_ok (.life .warning)
    | rest => exact all_ok (.life .rest)
    | byThird => exact all_ok (.life .byThird)
    | dead => exact all_ok (.life .dead)
    | livingGod => exact all_ok (.life .livingGod)
    | embodiment => exact all_ok (.life .embodiment)
    | endures => exact all_ok (.life .endures)
    | guest => exact all_ok (.life .guest)
    | raise => exact all_ok (.life .raise)
  | link => exact all_ok .link
  | start => exact all_ok .start

end Making
end Canon.Menu
