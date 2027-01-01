import Canon.Exceptions

/-! The countermodels distinguish not being alive from being alive in a
record whose event label is false. Selecting link forbids the latter. -/
namespace Canon.Menu.Dates
open Free
open Life (Account Step)
open Life.Loss (happens)

def miss (s : Step) (b : Bool) : List Choice :=
  match s with
  | .overlap | .change | .warning => [.item .t17,.life s,if b then .item .t18 else .link]
  | .rest => [.item .t17,.life .rest]
  | .byThird => [.item .t17,.item .t18,.life .byThird]
  | .livingGod | .endures => [.item .t18,.life s]
  | .embodiment => [.item .t18,.life .embodiment,.start]
  | .guest | .raise => [.item .t23,.life s]
  | .dead => []

variable (s : Step) (b : Bool)

abbrev resumes := happens s ∨ b = false
abbrev second := resumes s b ∧ s ≠ .byThird
abbrev later := resumes s b ∧ s ≠ .endures
abbrev atDay (t : Nat) :=
  (t = 1 ∧ s = .rest) ∨ (t = 2 ∧ second s b) ∨ (2 < t ∧ later s b)
abbrev since (s : Step) := if s = .embodiment then 3 else 0

noncomputable abbrev model : Account where
  a := { origin.a with
    event := happens s
    livesAs := fun _ n t => (n = true ∧ s ≠ .livingGod) ∨ (n = false ∧ atDay s b t)
    start := since s
    bears := fun _ _ t => since s ≤ t
    dwells := fun _ _ => s ≠ .guest
    revives := fun _ _ _ => s ≠ .guest ∧ s ≠ .raise }
  readers := ⟨fun _ => True,fun _ => True,fun _ => s ≠ .overlap⟩
  bound := fun _ => s = .overlap ∨ s = .change

theorem live (t : Nat) : (model s b).a.lives (model s b).a.jesus t ↔ atDay s b t :=
  ⟨fun h => (h.resolve_left (fun a => Bool.false_ne_true a.1)).2,fun h => Or.inr ⟨rfl,h⟩⟩

theorem dead : ¬ (model s b).a.lives (model s b).a.jesus 0 := by
  intro h
  have e := (live s b 0).mp h
  unfold atDay at e
  omega

theorem keeps (ne : s ≠ .endures) (t : Nat) (_gt : 0 < t) (h : atDay s b t) :
    atDay s b (t+1) := by
  rcases h with ⟨a,k⟩|⟨a,r,_⟩|⟨a,r⟩
  · subst s
    exact Or.inr (Or.inl ⟨by omega,Or.inl (by unfold happens;decide),by decide⟩)
  · exact Or.inr (Or.inr ⟨by omega,r,ne⟩)
  · exact Or.inr (Or.inr ⟨by omega,r⟩)

theorem alternative (j : Step) (ne : j ≠ s) : Life.law (model s b) j := by
  cases j with
  | overlap => exact ⟨false,trivial,Ne.symm ne,trivial⟩
  | change => exact fun _ _ h k => k.elim h (Ne.symm ne)
  | warning =>
    intro no _ _
    change ¬ happens s at no
    cases s <;> first | contradiction | change _ = Step.overlap ∨ _ = Step.change; decide |
      exact False.elim (no (by unfold happens;decide))
  | rest =>
    intro y
    rcases (live s b 1).mp y with ⟨_,h⟩|⟨e,_⟩|⟨e,_⟩
    · exact ne h.symm
    · contradiction
    · omega
  | byThird =>
    intro e
    exact ⟨2,(by decide : (0:Nat) < 2),Nat.le_refl _,
      (live s b _).mpr (Or.inr (Or.inl ⟨rfl,Or.inl e,Ne.symm ne⟩))⟩
  | dead => exact dead s b
  | livingGod => exact Or.inl ⟨rfl,Ne.symm ne⟩
  | embodiment => exact fun t _ => by change since s ≤ t; simp [since,Ne.symm ne]
  | endures => exact fun t gt h => (live s b _).mpr (keeps s b (Ne.symm ne) t gt ((live s b _).mp h))
  | guest => exact ⟨false,Ne.symm ne⟩
  | raise => exact fun _ _ h => ⟨h,Ne.symm ne⟩

theorem event (n : Choice.link ∉ miss s b) : law (model s b) .link := by
  have h : resumes s b → happens s := by
    revert n
    cases s <;> cases b <;> simp only [miss,resumes,happens] <;> decide
  intro t _ yes
  rcases (live s b t).mp yes with ⟨_,r⟩|⟨_,a,_⟩|⟨_,a,_⟩
  · subst s; exact (by unfold happens;decide : happens .rest)
  · exact h a
  · exact h a

theorem incarnate : (model s b).a.goal .t13 := by
  have ok : origin.a.goal .t13 := all_ok (.item .t13)
  refine ⟨⟨ok.1.1,ok.1.2.1,ok.1.2.2.1,?_⟩,ok.2⟩
  intro t le
  refine ⟨?_,_,⟨rfl,le,le⟩,fun _ h => h.1⟩
  rintro (_|_) <;> exact ⟨fun _ => by first | exact Or.inl rfl | exact Or.inr rfl,fun _ => le⟩

theorem death : (model s b).a.goal .t15 := by
  have ok : origin.a.goal .t15 := all_ok (.item .t15)
  exact ⟨ok.1,ok.2.1,ok.2.2.1,ok.2.2.2.1,ok.2.2.2.2.1,dead s b⟩

theorem day (h : Choice.item .t17 ∉ miss s b) : (model s b).a.goal .t17 := by
  have z : happens s ∧ s ≠ .rest ∧ s ≠ .byThird := by
    revert h; cases s <;> cases b <;> simp only [happens,miss] <;> decide
  have first : (model s b).a.Earliest 2 := by
    refine ⟨(by decide : (0:Nat) < 2),(live s b _).mpr
      (Or.inr (Or.inl ⟨rfl,Or.inl z.1,z.2.2⟩)),?_⟩
    intro t _ y
    rcases (live s b t).mp y with ⟨_,e⟩|⟨e,_⟩|⟨e,_⟩
    · exact False.elim (z.2.1 e)
    · omega
    · omega
  exact ⟨z.1,first,2,first,fun _ k => Nat.le_antisymm (k.2.2 _ first.1 first.2.1)
    (first.2.2 _ k.1 k.2.1)⟩

theorem future (h : Choice.item .t18 ∉ miss s b) : (model s b).a.goal .t18 := by
  have z : s ≠ .livingGod ∧ since s = 0 ∧ second s b ∧ later s b := by
    revert h
    cases s <;> cases b <;> simp only [miss,since,second,later,resumes,happens] <;> decide
  refine ⟨⟨Or.inl ⟨rfl,z.1⟩,dead s b⟩,?_⟩
  intro t le
  change 2 ≤ t at le
  refine ⟨show since s ≤ t from by rw [z.2.1]; omega,(live s b _).mpr (Or.inr ?_)⟩
  by_cases e : t = 2
  · exact Or.inl ⟨e,z.2.2.1⟩
  · exact Or.inr ⟨by omega,z.2.2.2⟩

theorem gift (h : Choice.item .t23 ∉ miss s b) : (model s b).a.goal .t23 := by
  have z : s ≠ .guest ∧ s ≠ .raise := by
    revert h; cases s <;> cases b <;> simp only [miss] <;> decide
  exact ⟨⟨false,z⟩,fun _ _ => z⟩

theorem survives (i : Item) (ne : Choice.item i ∉ miss s b) :
    (model s b).a.goal i := by
  cases i with
  | t01 => exact all_ok (.item .t01)
  | t02 => exact all_ok (.item .t02)
  | t03 => exact all_ok (.item .t03)
  | t04 => exact all_ok (.item .t04)
  | t05 => exact all_ok (.item .t05)
  | t06 => exact all_ok (.item .t06)
  | t07 => exact all_ok (.item .t07)
  | t08 => exact all_ok (.item .t08)
  | t09 => exact all_ok (.item .t09)
  | t10 => exact all_ok (.item .t10)
  | t11 => exact all_ok (.item .t11)
  | t12 => exact all_ok (.item .t12)
  | t14 => exact all_ok (.item .t14)
  | t16 => exact all_ok (.item .t16)
  | t19 => exact all_ok (.item .t19)
  | t20 => exact all_ok (.item .t20)
  | t21 => exact all_ok (.item .t21)
  | t22 => exact all_ok (.item .t22)
  | t24 => exact all_ok (.item .t24)
  | t25 => exact all_ok (.item .t25)
  | t26 => exact all_ok (.item .t26)
  | t27 => exact all_ok (.item .t27)
  | t28 => exact all_ok (.item .t28)
  | t29 => exact all_ok (.item .t29)
  | t30 => exact all_ok (.item .t30)
  | t31 => exact all_ok (.item .t31)
  | t13 => exact incarnate s b
  | t15 => exact death s b
  | t17 => exact day s b ne
  | t18 => exact future s b ne
  | t23 => exact gift s b ne

theorem fails (ok : s ≠ .dead) : ¬ Full (model s b) := by
  intro all
  have ev : happens s := (all .t17).1
  have god : s ≠ .livingGod :=
    ((all .t18).1.1.resolve_right (fun t => Bool.false_ne_true t.1.symm)).2
  have alive := (live s b 2).mp ((all .t18).2 2 (Nat.le_refl _)).2
  have keep := (live s b 3).mp ((all .t18).2 3 (by decide : (2:Nat) ≤ 3)).2
  have body : since s ≤ 2 := ((all .t18).2 2 (Nat.le_refl _)).1
  obtain ⟨_,spirit⟩ := (all .t23).1
  change s ≠ .guest ∧ s ≠ .raise at spirit
  have late : s ≠ .rest := fun e => (by decide : ¬ (2:Nat) ≤ 1)
    ((all .t17).2.1.2.2 1 (by decide : (0:Nat) < 1) ((live s b 1).mpr (Or.inl ⟨rfl,e⟩)))
  unfold atDay second later at alive keep
  unfold happens at ev
  unfold since at body
  cases s <;> simp_all only [ne_eq,not_true_eq_false,not_false_eq_true,
    and_true,true_and,and_false,false_and,or_false,false_or,if_true,if_false] <;> omega

theorem counter (ok : s ≠ .dead) : Failure (miss s b) := by
  refine ⟨model s b,fails s b ok,?_⟩
  intro c ne
  cases c with
  | item t => exact survives s b t ne
  | creation w =>
    cases w with
    | via => exact all_ok (.creation .via)
    | noSelf => exact all_ok (.creation .noSelf)
    | other => exact all_ok (.creation .other)
    | word => exact all_ok (.creation .word)
    | jesus => exact all_ok (.creation .jesus)
    | only => exact all_ok (.creation .only)
    | visible => exact all_ok (.creation .visible)
    | invisible => exact all_ok (.creation .invisible)
    | order => exact all_ok (.creation .order)
  | life j =>
    apply alternative
    intro same
    subst j
    apply ne
    cases s <;> cases b <;> first | decide | contradiction
  | link => exact event s b ne
  | start =>
    have term : s ≠ .embodiment := by intro h; subst s; exact ne (by cases b <;> decide)
    change since s ≤ 0
    simp [since,term]

end Canon.Menu.Dates
