import Canon.Combine
import Canon.Existence

/-! Recommended small test, without old proof fields. It is legitimate to
disagree with any premise. In particular it matters whether "all" includes
the Word under the proposed supposition that the Word was made. -/
namespace Canon.Starter
open Free

def five : List Word.Term := Word.need .divine
def three : List Item := [.t05,.t09,.t10]
def Answers (p : Sheet) := p .t05 ∧ p .t09 ∧ p .t10
def Holds (a : Data) := ∀ w ∈ five, Word.law a w

theorem result (a : Data) (h : Holds a) : Answers a.goal := by
  have son := Word.bearer a (h .word (by decide)) (h .jesus (by decide)) (h .only (by decide))
  exact ⟨son,Word.not_made a (h _ (by decide)) (h _ (by decide)) son,
    Word.all_made a (h _ (by decide)) son⟩

theorem exact_minimum (xs : List Word.Term) :
    Enough Word.law (fun a => Answers a.goal) xs ↔ five ⊆ xs := by
  refine ⟨fun h => (Word.criterion .divine xs).mp (fun a c => (h a c).2.1),?_⟩
  exact fun inc a h => result a (fun w g => h w (inc g))

theorem existence_first :
    Enough (Existence.law Word.law) (Existence.actual (fun a => Answers a.goal))
      (Existence.includeA0 five) ∧
    (Existence.includeA0 five).length = 6 ∧
    ∀ ys, Enough (Existence.law Word.law) (Existence.actual (fun a => Answers a.goal)) ys →
      6 ≤ ys.length := by
  exact Existence.minimum (xs:=five) result fun ys h =>
    (Canon.compare (by decide : five.Nodup) ((exact_minimum ys).mp h)).1

theorem sufficient_for (p : Sheet) (ok : Coherent p) (h : Answers p) :
    Holds (Construct.sample p) := by
  have son := (Construct.five p ok).mpr h.1
  have through := (Construct.ten p).mpr h.2.2
  intro i mem
  cases i with
  | via =>
    intro x made
    exact through x made
  | noSelf =>
    intro q made _
    change Construct.work p (Construct.ess p q) at made
    unfold Construct.work Construct.ess at made
    split at made
    · simp [h.2.1] at made
    · split at made <;> simp [h.2.1] at made
  | word =>
    change Construct.role p (Construct.nameOf p)
    rw [← (Construct.identity p).mpr (Or.inl h.1)]
    exact son.2.1
  | jesus => exact son.2.1
  | only => exact fun _ _ x y => (son.2.2 _ x).trans (son.2.2 _ y).symm
  | _ => contradiction

theorem range (p : Sheet) : (∃ a, Holds a ∧ a.goal = p) ↔ Answers p := by
  constructor
  · rintro ⟨a,g,rfl⟩
    exact result a g
  · intro h
    have ok : Coherent p := ⟨fun _ _ => h.1,fun _ _ _ => h.2.1⟩
    exact ⟨_,sufficient_for _ ok h,Construct.right _ ok⟩

theorem exactly (i : Item) : (∀ a, Holds a → a.goal i) ↔ i ∈ three := by
  refine ⟨fun rule => ?_,?_⟩
  · obtain ⟨a,h,e⟩ := (range (fun j => j ∈ three)).mpr ⟨by decide,by decide,by decide⟩
    have got := rule _ h
    rw [e] at got
    exact got
  · intro mem a h
    obtain ⟨x,y,z⟩ := result a h
    simp only [three,List.mem_cons,List.not_mem_nil,or_false] at mem
    rcases mem with rfl|rfl|rfl
    · exact x
    · exact y
    · exact z

theorem identity_price (a : Data) :
    Word.law a .word ∧ Word.law a .jesus ∧ Word.law a .only ↔ a.goal .t05 := by
  refine ⟨fun h => Word.bearer a h.1 h.2.1 h.2.2,fun h => ?_⟩
  exact ⟨show a.begotten a.word from h.1 ▸ h.2.1,h.2.1,fun _ _ x y => (h.2.2 _ x).trans (h.2.2 _ y).symm⟩

theorem direct_price (a : Data) (son : a.goal .t05) :
    Word.law a .via ↔ a.goal .t10 := by
  unfold Word.law
  rw [← son.1]
  exact Iff.rfl

theorem specific_price (a : Data) (via : Word.law a .via) :
    (a.made (a.essence a.word) → ¬ a.through a.word (a.essence a.word)) ↔
      ¬ a.made (a.essence a.word) :=
  ⟨fun h m => h m (via _ m),fun n m => False.elim (n m)⟩

def ExceptWord (a : Data) :=
  ∀ x, a.made x → x ≠ a.essence a.word → a.through a.word x

/-- Counterexample to reading "all things" as "all other things". -/
theorem exception :
    ∃ a, ExceptWord a ∧ Word.law a .noSelf ∧ a.goal .t05 ∧
      a.made (a.essence a.jesus) ∧ ¬ a.goal .t09 ∧ ¬ a.goal .t10 := by
  let d := Word.Loss.bad .via
  let a : Data := { d with through := fun p x => x ≠ d.essence p }
  have made : a.made (a.essence a.jesus) := by
    change Word.Loss.left ≠ Word.Loss.root ∧
      (Word.Term.via = .other → Word.Loss.left ≠ Word.Loss.fourth)
    decide
  have son : a.goal .t05 := Word.bearer d
    ((Word.Loss.laws _ _).mpr (by decide)) ((Word.Loss.laws _ _).mpr (by decide))
    ((Word.Loss.laws _ _).mpr (by decide))
  exact ⟨a,fun _ _ h => h,fun _ _ self => self rfl,son,made,fun h => h.2 made,
    fun h => h _ made rfl⟩

end Canon.Starter
