import Basis.AllEleven

/-! Three different questions under the identical vocabulary.
A witness to a title, unique eligibility under the restrictions,
and ruling out a different bearer do not cost the same. -/
namespace Basis.Appointment
open LastDay Named Seven Fusion
set_option maxHeartbeats 5400000
set_option maxRecDepth 6400

open Canon.Existence

def pool (f : File) := only (holds f) (subject f)
def limit (f : File) := ∀ x, f.hearing.christ x → x = subject f

theorem alias (b : (Fact → Prop) → Prop) :
    (∃ k : (Fact → Prop) → Prop, ∀ w, b (tells w) → (k (tells w) ↔ conclusion w)) ↔
    ∀ r, b r → ∀ i, r i := NoAlias.disguise table b

theorem cover (xs) : Canon.Enough tells pool xs ↔ seven ⊆ xs := by
  constructor
  · intro ok i a
    apply Classical.byContradiction
    intro n
    let z := fun j : Fact => j ≠ i
    have no : ¬complete z := fun k => k i a rfl
    have obs : tells (trial z False) = z := response _ _ (fun h => h _ rfl)
    have b := ok (trial z False) (by rw [obs]; exact fun j m e => n (e ▸ m))
    have e : last z False = son := b.2 _ (star z False)
    rw [last,if_neg (by simp [no])] at e
    exact (by decide : peer ≠ son) e
  · exact fun sub f h => candidate f (fun _ g => h _ (sub g))

theorem bounded (xs) : Canon.Enough tells limit xs ↔ nine ⊆ xs := by
  constructor
  · intro ok i a
    apply Classical.byContradiction
    intro n
    have b : i ≠ .promise := by rintro rfl; exact (by decide : Fact.promise ∉ nine) a
    have c : i ≠ .trueToWord := by rintro rfl; exact (by decide : Fact.trueToWord ∉ nine) a
    obtain ⟨f,e,neg⟩ := (table (fun k => k ≠ i) False).mpr (fun g => g _ rfl)
    have sat (k) (t : k ≠ i) : tells f k := by rw [e]; exact t
    have k := ok f (fun j m => sat j (by rintro rfl; exact n m))
    obtain ⟨x,h⟩ := (show reliable f from sat _ (Ne.symm c)) none (sat _ (Ne.symm b))
    apply neg.mp
    change f.hearing.christ (subject f)
    exact k x h ▸ h
  · intro sub f h
    have g : accept f nine := fun _ m => h _ (sub m)
    exact (restrictions f (fun _ m => g _ (List.mem_append.mpr (.inl m)))).mp
      ⟨g .king (by decide),g .later (by decide)⟩

theorem title (xs) : Canon.Enough tells conclusion xs ↔ tests ⊆ xs := by
  constructor
  · intro h i _
    exact (NoAlias.informative table (fun r => ∀ j ∈ xs, r j)).mp h
      (· ∈ xs) (fun _ m => m) i
  · exact fun g f s => (finish f (fun _ m => s _ (g m))).1

theorem unique (xs) : Canon.Enough tells stronger xs ↔ tests ⊆ xs :=
  ⟨fun g => (title _).mp (fun f s => (g f s _).mpr rfl),
   fun g f s => (finish f (fun _ m => s _ (g m))).2⟩

def least (a : File → Prop) (l : List Fact) (n : Nat) :=
  Canon.Enough (law tells) (actual a) (includeA0 l) ∧ (includeA0 l).length = n ∧
    ∀ xs, Canon.Enough (law tells) (actual a) xs → n ≤ xs.length

theorem count {a l} (h : ∀ xs, Canon.Enough tells a xs ↔ l ⊆ xs) (n : l.Nodup) :
    least a l (l.length+1) :=
  minimum ((h l).mpr (fun _ m => m)) (fun _ p => (Canon.compare n ((h _).mp p)).1)

theorem prices : least pool seven 8 ∧ least limit nine 10 ∧
    least conclusion tests 12 ∧ least stronger tests 12 :=
  ⟨count cover (by decide),count bounded (by decide),
    count title (by decide),count unique (by decide)⟩

theorem realized :
    ∃ f, (∀ i, tells f i) ∧ conclusion f ∧ stronger f ∧ ¬ Applied.pays (Applied.see f.hearing.body) := by
  let r := fun _ : Fact => True
  let f := trial r True
  have g (i) : tells f i := by rw [show tells f = r from response r True (fun _ => trivial)]; trivial
  exact ⟨f,g,truth _ g,(finish _ (fun i _ => g i)).2,fun t => t .first (by decide)⟩

theorem withoutTransfer :
    ∃ f, (∀ i, tells f i) ∧ conclusion f ∧ stronger f ∧ ¬transfer f.hearing := by
  let r := fun _ : Fact => True
  let f := trial r True
  let d : File := {f with hearing := {f.hearing with body := {f.hearing.body with
    usage := fun _ => True}}}
  have ok (i) : tells d i := by
    have h : tells f i := by rw [show tells f = r from response r True (fun _ => trivial)]; trivial
    cases i <;> exact h
  have y := finish d (fun i _ => ok i)
  refine ⟨d,ok,y.1,y.2,?_⟩
  intro tr
  have x : past = son := (y.2 past).mp (tr past ⟨fun _ => False,trivial,fun _ h => h.elim⟩)
  exact (by decide : past ≠ son) x

end Basis.Appointment
