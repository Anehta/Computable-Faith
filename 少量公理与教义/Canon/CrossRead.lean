import Canon.Return

/-! Three comparisons whose verses are kept out of the selected inputs.
These are semantic projections of readings, not claims that a parser has
proved an interpretation or that different verses are independent reports. -/
namespace Canon.CrossRead
open Free
open Life (Account)
open Menu (Choice law)

def john : List Choice := [.creation .via,.creation .word,.creation .jesus,.creation .only]
def corinth : List Choice := [.life .overlap,.life .change,.life .warning]
def date : List Choice := [.life .rest,.life .byThird]
def nine := john ++ corinth ++ date
def ten := Choice.creation .noSelf :: nine

/-- Comparison statements: 1 Cor 8:6 (instrument only), 15:20 (event),
15:4 (our inclusive day projection). The last entails the middle one. -/
def Compare (m : Account) :=
  m.a.goal .t10 ∧ m.a.event ∧ m.a.goal .t17
def Four (m : Account) :=
  Starter.Answers m.a.goal ∧ m.a.goal .t17

theorem through (m : Account) (h : Menu.Accept m john) : m.a.goal .t10 := by
  have named := Word.bearer m.a (h (.creation .word) (by decide))
    (h (.creation .jesus) (by decide)) (h (.creation .only) (by decide))
  exact Word.all_made _ (h (.creation .via) (by decide)) named

theorem raised (m : Account) (h : Menu.Accept m corinth) : m.a.event :=
  Paul.risen (h (.life .overlap) (by decide)) (h (.life .change) (by decide))
    (h (.life .warning) (by decide))

theorem compare : Enough law Compare nine := by
  intro m h
  refine ⟨through m (fun _ n => h _ ((by decide : john ⊆ nine) n)),
    raised m (fun _ n => h _ ((by decide : corinth ⊆ nine) n)),Life.dated m ?_⟩
  intro i hi
  exact h (.life i) (by cases i <;> first | decide | contradiction)

theorem four : Enough law Four ten := by
  intro m h
  refine ⟨Starter.result m.a ?_,(compare m (fun _ n => h _ (List.mem_cons_of_mem _ n))).2.2⟩
  intro i hi
  exact h (.creation i) (by cases i <;> first | decide | contradiction)

theorem exact_projection (p : Sheet) :
    (∃ m, Menu.Accept m ten ∧ m.a.goal = p) ↔ Starter.Answers p ∧ p .t17 := by
  constructor
  · rintro ⟨m,h,rfl⟩
    exact four m h
  · rintro ⟨h,d⟩
    have ok := (Free.exact_range _).mp ((Starter.range _).mpr h |>.imp (fun _ g => g.2))
    let m := Life.reading p
    have word := Starter.sufficient_for p ok h
    refine ⟨m,?_,Construct.right p ok⟩
    intro i mem
    cases i with
    | creation w => exact word w (by cases w <;> first | decide | contradiction)
    | life s =>
      cases s with
      | overlap => exact ⟨false,trivial,trivial,trivial⟩
      | change => exact fun _ _ _ => id
      | warning => exact fun no => False.elim (no trivial)
      | rest => exact fun g => (g.resolve_left Bool.false_ne_true).2.1 rfl d
      | byThird =>
        have z := ((Construct.seventeen p).mpr d).2.1
        exact fun _ => ⟨_,z.1,Nat.le_refl _,z.2.1⟩
      | _ => contradiction
    | _ => contradiction

theorem no_extra (i : Item) :
    (∀ m, Menu.Accept m ten → m.a.goal i) ↔ i ∈ [.t05,.t09,.t10,.t17] := by
  constructor
  · intro h
    obtain ⟨m,v,e⟩ := (exact_projection (fun j => j ∈ [.t05,.t09,.t10,.t17])).mpr
      ⟨⟨by decide,by decide,by decide⟩,by decide⟩
    have g := h _ v
    rw [e] at g
    exact g
  · intro mem m h
    obtain ⟨⟨son,no,all⟩,time⟩ := four _ h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at mem
    rcases mem with rfl|rfl|rfl|rfl
    · exact son
    · exact no
    · exact all
    · exact time

/-- Compare only the fixed reading menu, not arbitrary outside axioms. -/
noncomputable abbrev nameFailure (i : Word.Term) : Account :=
  ⟨Word.Loss.bad i,⟨fun _ => True,fun _ => True,fun _ => True⟩,fun _ => False⟩

theorem nameless (i : Word.Term) (mem : Choice.creation i ∈ nine) :
    ¬ Compare (nameFailure i) ∧
      ∀ j ∈ ten, j ≠ .creation i → law (nameFailure i) j := by
  have gap : i ∈ Word.need .through := by cases i <;> first | decide | contradiction
  refine ⟨fun h => Word.Loss.prevents .through i gap h.1,?_⟩
  intro j hj ne
  cases j with
  | creation w => exact (Word.Loss.laws i w).mpr fun e => ne (e ▸ rfl)
  | life t =>
    cases t with
    | overlap => exact ⟨false,trivial,trivial,trivial⟩
    | change => exact fun _ _ _ => id
    | warning => exact fun no => False.elim (no trivial)
    | rest => exact fun h => (h.resolve_left Bool.false_ne_true).2.1 rfl trivial
    | byThird =>
      have v := ((Construct.seventeen (fun _ => True)).mpr trivial).2.1
      exact fun _ => ⟨_,v.1,Nat.le_refl _,v.2.1⟩
    | _ => contradiction
  | _ => contradiction

theorem dateless (s : Life.Step) (mem : Choice.life s ∈ nine) :
    ¬ Compare (Life.Loss.exampleOf s) ∧
      ∀ j ∈ ten, j ≠ .life s → law (Life.Loss.exampleOf s) j := by
  have gap : s ∈ Life.need .day := by cases s <;> first | decide | contradiction
  refine ⟨fun h => Life.Loss.misses s .day gap h.2.2,?_⟩
  intro j hj ne
  cases j with
  | life r => exact Life.Loss.others s r (fun eq => ne (eq ▸ rfl))
  | creation w =>
    have ok := Starter.sufficient_for (fun _ => True)
      ⟨fun _ _ => trivial,fun _ _ _ => trivial⟩ ⟨trivial,trivial,trivial⟩
    cases w with
    | via => exact ok .via (by decide)
    | noSelf => exact ok .noSelf (by decide)
    | word => exact ok .word (by decide)
    | jesus => exact ok .jesus (by decide)
    | only => exact ok .only (by decide)
    | _ => contradiction
  | _ => contradiction

theorem needed (xs : List Choice) (menu : xs ⊆ ten) :
    Enough law Compare xs ↔ nine ⊆ xs := by
  refine ⟨fun good i hi => ?_,fun inc m h => compare m (fun _ t => h _ (inc t))⟩
  have counter : ∃ m, ¬ Compare m ∧ ∀ j ∈ ten, j ≠ i → law m j := by
    cases i with
    | creation w => exact ⟨_,nameless w hi⟩
    | life l => exact ⟨_,dateless l hi⟩
    | _ => contradiction
  obtain ⟨v,no,ok⟩ := counter
  exact Classical.byContradiction fun miss =>
    no (good v fun j hj => ok j (menu hj) fun eq => miss (eq ▸ hj))

theorem needs_more (xs : List Choice) (menu : xs ⊆ ten) :
    Enough law Four xs ↔ ten ⊆ xs := by
  refine ⟨fun good => ?_,fun inc m h => four m (fun _ t => h _ (inc t))⟩
  have sub : nine ⊆ xs := (needed xs menu).mp fun v ok =>
    let h := good v ok
    ⟨h.1.2.2,h.2.1,h.2⟩
  apply List.cons_subset.mpr
  refine ⟨Classical.byContradiction ?_,sub⟩
  intro absent
  let i := Word.Term.noSelf
  apply Word.Loss.prevents .divine i (by decide : Word.Term.noSelf ∈ Word.need .divine)
  apply (show Four (nameFailure i) → (nameFailure i).a.goal .t09 from fun h => h.1.2.1)
  apply good
  intro j hj
  have mem := menu hj
  cases j with
  | creation w => exact (Word.Loss.laws i w).mpr (fun e => absent (show Choice.creation i ∈ xs from e ▸ hj))
  | life t =>
    cases t with
    | overlap => exact ⟨false,trivial,trivial,trivial⟩
    | change => exact fun _ _ _ => id
    | warning => exact fun no => False.elim (no trivial)
    | rest => exact fun h => (h.resolve_left Bool.false_ne_true).2.1 rfl trivial
    | byThird =>
      have v := ((Construct.seventeen (fun _ => True)).mpr trivial).2.1
      exact fun _ => ⟨_,v.1,Nat.le_refl _,v.2.1⟩
    | _ => contradiction
  | _ => contradiction

end Canon.CrossRead
