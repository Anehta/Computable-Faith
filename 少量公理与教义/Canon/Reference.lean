import Canon.Existence

/-! The demonstratives of John 1. A repeated wording may point back to
different utterances. A report of an encounter and the truth of a title
are also different predicates. No uniqueness of a Messiah is assumed. -/
namespace Canon.Reference

structure Record where
  Person : Type
  Saying : Type
  word : Person
  jesus : Person
  former15 : Saying
  former30 : Saying
  about : Saying → Person → Prop
  found : Person
  presented : Person
  callsMessiah : Person → Prop
  messiah : Person → Prop

inductive Key where
  | first | second | same | one
  | title | introduce | encounter | reliable
  deriving Repr, DecidableEq

def law (m : Record) : Key → Prop
  | .first => m.about m.former15 m.word
  | .second => m.about m.former30 m.jesus
  | .same => m.former15 = m.former30
  | .one => ∀ p q, m.about m.former15 p → m.about m.former15 q → p = q
  | .title => m.callsMessiah m.found
  | .introduce => m.found = m.presented
  | .encounter => m.presented = m.jesus
  | .reliable => ∀ p, m.callsMessiah p → m.messiah p

def four : List Key := [.first,.second,.same,.one]
def three : List Key := [.title,.introduce,.encounter]
def seven := four ++ three
def eight := seven ++ [.reliable]

variable (m : Record)
def Identity := m.word = m.jesus
def Announced := m.callsMessiah m.jesus
def Recognized := Identity m ∧ Announced m
def Confession := Recognized m ∧ m.messiah m.jesus ∧ m.messiah m.word

theorem identify (a : law m .first) (b : law m .second) (c : law m .same)
    (d : law m .one) : Identity m :=
  d _ _ a (show m.about m.former15 m.jesus from Eq.mpr (congrArg
    (fun t => m.about t m.jesus) c) b)

theorem calls (a : law m .title) (b : law m .introduce) (c : law m .encounter) :
    Announced m :=
  show m.callsMessiah m.jesus from (Eq.trans b c : m.found = m.jesus) ▸
    (show m.callsMessiah m.found from a)

theorem identified : Enough law Identity four :=
  fun v h => identify v (h _ (by decide)) (h _ (by decide)) (h _ (by decide)) (h _ (by decide))

theorem announced : Enough law Announced three :=
  fun v h => calls v (h _ (by decide)) (h _ (by decide)) (h _ (by decide))

theorem recognize : Enough law Recognized seven :=
  fun v h => ⟨identified v (fun _ i => h _ (List.mem_append_left _ i)),
    announced v (fun _ i => h _ (List.mem_append_right _ i))⟩

theorem confess : Enough law Confession eight := by
  intro v h
  have before := recognize v fun _ i => h _ (List.mem_append_left _ i)
  have correct := h .reliable (by decide) v.jesus before.2
  exact ⟨before,correct,(show v.word = v.jesus from before.1).symm ▸ correct⟩

/-- All data are unchanged apart from the truth of the messianic title. -/
def sameReport (bit : Prop) : Record :=
  ⟨Bool,Bool,false,false,false,false,fun _ x => x = false,false,false,(· = false),fun _ => bit⟩

theorem indistinguishable (bit : Prop) :
    (∀ i ∈ seven, law (sameReport bit) i) ∧
    Recognized (sameReport bit) ∧ ((sameReport bit).messiah (sameReport bit).jesus ↔ bit) ∧
    (law (sameReport bit) .reliable ↔ bit) := by
  have h : ∀ i ∈ seven, law (sameReport bit) i := by
    intro i hi
    cases i with
    | one => exact fun _ _ a b => a.trans b.symm
    | reliable => contradiction
    | _ => rfl
  exact ⟨h,recognize _ h,Iff.rfl,⟨fun t => t false rfl,fun p _ _ => p⟩⟩

/-- Separate missing premises. In the same-wording countermodel, both
earlier sayings can have the same spelling and distinct referents. -/
def loss (k : Key) : Record where
  Person := Bool
  Saying := Bool
  word := decide (k ∈ four)
  jesus := false
  former15 := decide (k = .same)
  former30 := false
  about s p :=
    (s = decide (k = .same) ∧ p = decide (k ∈ four) ∧ k ≠ .first) ∨
    (s = false ∧ p = false ∧ k ≠ .second)
  found := decide (k = .introduce ∨ k = .encounter)
  presented := decide (k = .encounter)
  callsMessiah p := k ≠ .title ∧ p = decide (k = .introduce ∨ k = .encounter)
  messiah _ := k ≠ .reliable

theorem except (k i : Key) (ne : i ≠ k) : law (loss k) i := by
  cases i with
  | one =>
    intro p q
    cases k <;> cases p <;> cases q <;>
      simp [loss,four] at ne ⊢
  | reliable => exact fun _ _ => Ne.symm ne
  | first => exact Or.inl ⟨rfl,rfl,Ne.symm ne⟩
  | second => exact Or.inr ⟨rfl,rfl,Ne.symm ne⟩
  | title => exact ⟨Ne.symm ne,rfl⟩
  | _ => cases k <;> first | contradiction | rfl

theorem mistaken (k : Key) (inList : k ∈ four) : ¬ Identity (loss k) := by
  simp [Identity,loss,inList]

theorem different (k : Key) (inList : k ∈ three) : ¬ Announced (loss k) := by
  cases k <;> first | contradiction | simp [Announced,loss]

theorem least (xs : List Key) :
    (Enough law Identity xs ↔ four ⊆ xs) ∧
    (Enough law Announced xs ↔ three ⊆ xs) ∧
    (Enough law Recognized xs ↔ seven ⊆ xs) ∧
    (Enough law Confession xs ↔ eight ⊆ xs) := by
  have bad (k) (mem : k ∈ seven) : ¬ Recognized (loss k) := fun g =>
    (List.mem_append.mp mem).elim (fun a => mistaken k a g.1) (fun b => different k b g.2)
  refine ⟨forced_list _ _ _ identified (fun k mem => ⟨_,mistaken k mem,except k⟩) xs,
    forced_list _ _ _ announced (fun k mem => ⟨_,different k mem,except k⟩) xs,
    forced_list _ _ _ recognize (fun k mem => ⟨_,bad k mem,except k⟩) xs,
    forced_list _ _ _ confess ?_ xs⟩
  intro k mem
  refine ⟨loss k,fun h => ?_,except k⟩
  rcases List.mem_append.mp mem with a|b
  · exact bad k a h.1
  · exact h.2.1 (List.mem_singleton.mp b)

theorem wording :
    ∃ v : Record, ∃ words : v.Saying → String,
      words v.former15 = words v.former30 ∧
      (∀ i, i ≠ .same → law v i) ∧ ¬ Identity v :=
  ⟨loss .same,fun _ => "same words",rfl,except _,mistaken _ (by decide)⟩

theorem firstPrice :
    Enough (Existence.law law) (Existence.actual Identity) (Existence.includeA0 four) ∧
    (Existence.includeA0 four).length = 5 ∧
    ∀ ys, Enough (Existence.law law) (Existence.actual Identity) ys → 5 ≤ ys.length :=
  Existence.minimum (xs := four) identified (fun ys h =>
    (Canon.compare (by decide : four.Nodup) ((least ys).1.mp h)).1)

end Canon.Reference
