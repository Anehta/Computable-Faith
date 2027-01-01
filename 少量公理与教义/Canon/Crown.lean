import Canon.Sign

/-! The title “Lord” is a further target. These two explicitly conditional
moves use a reading of the question in Luke 20:41–44, not a bare inference
from an arbitrary occurrence of the word “lord” to deity or worship. -/
namespace Canon.Crown
open Sign (Scene)

structure Story where
  v : Scene
  david : v.m.Person → Prop
  lord : v.m.Person → Prop

inductive Key where
  | witness (c : Sign.Choice)
  | reading
  | valid
  deriving Repr, DecidableEq

def law (s : Story) : Key → Prop
  | .witness c => Sign.law s.v c
  | .reading => ∀ p, s.v.m.messiah p → s.david p
  | .valid => ∀ p, s.david p → s.lord p

def Jesus (s : Story) := Sign.christ s.v ∧ s.lord s.v.m.jesus
def Word (s : Story) := Sign.word s.v ∧ s.lord s.v.m.word

def paired : List Key := [.reading,.valid]
def six := paired ++ Sign.andrew.map Key.witness
def seven := paired ++ Sign.john.map Key.witness
def entire := paired ++ Sign.list.map Key.witness
def title (xs : List Key) := paired ⊆ xs
def text (xs : List Key) := Sign.list.filter fun c => decide (Key.witness c ∈ xs)

theorem inText (xs : List Key) (i : Sign.Choice) :
    i ∈ text xs ↔ Key.witness i ∈ xs := by
  simp [text,Sign.inventory.2.2 i]

theorem inventory : entire.Nodup ∧ entire.length = 15 ∧ six.Nodup ∧ seven.Nodup ∧
    six.length = 6 ∧ seven.length = 7 ∧ ∀ i, i ∈ entire := by
  refine ⟨by decide,rfl,by decide,by decide,rfl,rfl,?_⟩
  intro i
  cases i with
  | witness c => exact List.mem_append_right _ (List.mem_map_of_mem Key.witness (Sign.inventory.2.2 c))
  | _ => decide

def yes : Scene :=
  ⟨Reference.sameReport True,(· = false),(· = false),(· = false)⟩
theorem accepts : ∀ i, Sign.law yes i := by
  intro c
  cases c with
  | reading k =>
    by_cases a : k ∈ Reference.seven
    · exact (Reference.indistinguishable True).1 k a
    · cases k <;> first | exact False.elim (a (by decide)) | exact fun _ _ => trivial
  | sign t =>
    cases t with
    | report => rfl
    | accurate => exact fun _ => id
    | criterion => exact fun _ => id
    | sole => exact fun _ _ h g => h.trans g.symm
    | promise => exact ⟨false,trivial,rfl⟩

def deny (b : Prop) : Story := ⟨yes,fun _ => b,fun _ => False⟩

theorem require (goal : Story → Prop) (reject : ∀ b, ¬goal (deny b))
    (xs : List Key) (ok : Enough law goal xs) : title xs := by
  have read : Key.reading ∈ xs := by
    apply Classical.byContradiction
    intro absent
    apply reject False
    apply ok
    intro k hk
    cases k with
    | witness i => exact accepts i
    | reading => contradiction
    | valid => exact fun _ => id
  have certify : Key.valid ∈ xs := by
    apply Classical.byContradiction
    intro absent
    apply reject True
    apply ok
    intro k hk
    cases k with
    | witness i => exact accepts i
    | reading => exact fun _ _ => trivial
    | valid => contradiction
  simp [title,paired,List.cons_subset,read,certify]

def lift (v : Scene) : Story := ⟨v,fun _ => True,fun _ => True⟩

theorem project (xs : List Key) (v : Scene) (h : ∀ i ∈ text xs, Sign.law v i) :
    ∀ k ∈ xs, law (lift v) k := by
  intro k hk
  cases k with
  | witness c => exact h c ((inText _ _).mpr hk)
  | _ => exact fun _ _ => trivial

theorem routes (xs : List Key) :
    Enough law Jesus xs ↔ six ⊆ xs ∨ seven ⊆ xs := by
  have convert (ys : List Sign.Choice) :
      paired ++ ys.map Key.witness ⊆ xs ↔ title xs ∧ ys ⊆ text xs := by
    constructor
    · intro sub
      exact ⟨fun _ m => sub (List.mem_append_left _ m),fun i hi =>
        (inText _ _).mpr (sub (List.mem_append_right _ (List.mem_map_of_mem _ hi)))⟩
    · rintro ⟨t,r⟩ i hi
      rcases List.mem_append.mp hi with a|b
      · exact t a
      · obtain ⟨c,m,rfl⟩ := List.mem_map.mp b
        exact (inText _ _).mp (r m)
  rw [six,seven,convert,convert,← and_or_left,← Sign.routes]
  constructor
  · intro ok
    exact ⟨require _ (fun _ h => h.2) _ ok,fun v h => (ok _ (project xs v h)).1⟩
  · rintro ⟨t,q⟩ v a
    have h := q v.v (fun i mem => a _ ((inText _ _).mp mem))
    exact ⟨h,a .valid (t (by decide)) _ (a .reading (t (by decide)) _ h)⟩

theorem wordRoute (xs : List Key) :
    Enough law Word xs ↔ Sign.names.map Key.witness ⊆ xs ∧ (six ⊆ xs ∨ seven ⊆ xs) := by
  constructor
  · intro ok
    have small := (Sign.allNames (text xs)).mp (fun v h => (ok _ (project xs v h)).1)
    have sub : Sign.names.map Key.witness ⊆ xs := by
      intro i m
      obtain ⟨k,mem,rfl⟩ := List.mem_map.mp m
      exact (inText _ _).mp (small.1 mem)
    refine ⟨sub,(routes xs).mp ?_⟩
    intro s a
    have e : s.v.m.word = s.v.m.jesus := Reference.identified _ (fun _ h =>
      a _ (sub (List.mem_map_of_mem _ (List.mem_map_of_mem _ h))))
    have w := ok s a
    exact ⟨Eq.mp (congrArg s.v.m.messiah e) w.1,Eq.mp (congrArg s.lord e) w.2⟩
  · rintro ⟨sub,q⟩ s a
    have e : s.v.m.word = s.v.m.jesus := Reference.identified _ (fun _ h =>
      a _ (sub (List.mem_map_of_mem _ (List.mem_map_of_mem _ h))))
    have j := (routes xs).mpr q s a
    exact ⟨Eq.mpr (congrArg s.v.m.messiah e) j.1,Eq.mpr (congrArg s.lord e) j.2⟩

theorem minimum :
    Enough (Existence.law law) (Existence.actual Jesus) (Existence.includeA0 six) ∧
    (Existence.includeA0 six).length = 7 ∧
    ∀ ys, Enough (Existence.law law) (Existence.actual Jesus) ys → 7 ≤ ys.length := by
  apply Existence.minimum (xs := six) ((routes six).mpr (Or.inl (List.Subset.refl _)))
  intro ys h
  rcases (routes _).mp h with a|b
  · exact (Canon.compare inventory.2.2.1 a).1
  · exact Nat.le_trans (by decide : six.length ≤ seven.length)
      (Canon.compare inventory.2.2.2.1 b).1

end Canon.Crown
