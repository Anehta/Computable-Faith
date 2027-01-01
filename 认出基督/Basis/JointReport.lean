import Basis.OtherRegister
namespace Basis.Christmas
open Bethlehem LastDay LateCheck
open Appointment (Fact son past out peer)
set_option maxHeartbeats 9500000
set_option maxRecDepth 7300

variable (p : Pay) (g : Goal) (c : need p g) (u : Bool) (xs : List Ticket)

theorem rightReady (w) (a : civil w = JointWitness.base) (r : ∀ i, p JointWitness.base i)
    (s : ∀ i ∈ xs.filterMap onlyRight, extra w i) :
    ∀ i ∈ xs, pay p w i := by
  intro i m
  cases i with
  | inl k => change p (civil w) k; rw [a]; exact r k
  | inr j => exact s j (List.mem_filterMap.mpr ⟨_,m,rfl⟩)

theorem positive (w) (h : aim g u w) : named w := by
  cases u
  · exact h.2
  exact (h.2 _).mpr rfl

include c
theorem right (h : enough p g u xs) : route u (xs.filterMap onlyRight) := by
  have word : words ⊆ xs.filterMap onlyRight := by
    intro i m
    obtain ⟨k,t,rfl⟩ := List.mem_map.mp m
    apply Classical.byContradiction
    intro d
    apply (moveSource k t False).1.mp
    apply positive g u
    refine h _ (rightReady p _ _ rfl c.2.1 ?_)
    intro i y _
    exact stored k False t i (by rintro rfl; exact d y)
  by_cases a : links ⊆ xs.filterMap onlyRight
  · exact .inl (List.append_subset.mpr ⟨word,a⟩)
  have key : ∃ i ∈ links, i ∉ xs.filterMap onlyRight := by
    apply Classical.byContradiction
    intro n
    exact a (fun i m => Classical.byContradiction fun z => n ⟨i,m,z⟩)
  obtain ⟨i,m,n⟩ := key
  right; constructor
  · cases u
    · rfl
    obtain ⟨w,d,no,b⟩ := competitor i m
    exact (no (h w (rightReady p _ w d c.2.1
      (fun _ y => b _ (by rintro rfl; exact n y)))).2).elim
  apply List.append_subset.mpr
  refine ⟨word,?_⟩
  intro k t
  apply Classical.byContradiction
  intro e
  obtain ⟨w,d,no,b⟩ := instead i m k t
  exact no (positive g u w (h w (rightReady p _ w d c.2.1 (fun _ y => b _
    (by rintro rfl; exact n y) (by rintro rfl; exact e y)))))

theorem exact : enough p g u xs ↔ Canon.Enough p g (xs.filterMap onlyLeft) ∧
    route u (xs.filterMap onlyRight) :=
  ⟨fun h => ⟨left p g c u xs h,right p g c u xs h⟩,
    fun a => upper p g c u xs a.1 a.2⟩

omit c in
theorem split :
    (xs.filterMap onlyLeft).length + (xs.filterMap onlyRight).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons i t ih =>
    cases i <;> simp only [List.filterMap_cons,onlyLeft,onlyRight,List.length_cons] <;> omega

omit c in
theorem listSize : branch.length = 11 ∧ branch.Nodup ∧ withName.length = 12 ∧ withName.Nodup :=
  ⟨rfl,by decide,rfl,by decide⟩

def bill (f : List Key) (s : List Entry) := f.map (Sum.inl (β := Entry)) ++ s.map Sum.inr

omit c in
theorem sides (f s) :
    (bill f s).filterMap onlyLeft = f ∧ (bill f s).filterMap onlyRight = s := by
  have first : ((f.map (Sum.inl (β := Entry))).filterMap onlyLeft = f) ∧
      ((f.map (Sum.inl (β := Entry))).filterMap onlyRight = []) := by
    induction f with
    | nil => exact ⟨rfl,rfl⟩
    | cons k t ih => simp [onlyLeft,onlyRight,ih]
  have second : ((s.map (Sum.inr (α := Key))).filterMap onlyLeft = []) ∧
      ((s.map (Sum.inr (α := Key))).filterMap onlyRight = s) := by
    induction s with
    | nil => exact ⟨rfl,rfl⟩
    | cons i t ih => simp [onlyLeft,onlyRight,ih]
  simp [bill,List.filterMap_append,first,second]

theorem amounts (f) (old : Canon.Enough p g f)
    (n : ∀ ys, Canon.Enough p g ys → f.length ≤ ys.length) :
    enough p g u (bill f branch) ∧ enough p g false (bill f withName) ∧
    (bill f branch).length = f.length + 11 ∧ (bill f withName).length = f.length + 12 ∧
    (∀ ys, enough p g u ys → f.length + 11 ≤ ys.length) ∧
    (∀ ys, enough p g u ys → ¬links ⊆ ys.filterMap onlyRight →
      u = false ∧ f.length + 12 ≤ ys.length) := by
  have a (ys) (h : enough p g u ys) := (exact _ _ c _ _).mp h
  obtain ⟨e,b,q,r⟩ := listSize
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · rw [exact _ _ c,(sides _ _).1,(sides _ _).2]
    exact ⟨old,.inl fun _ m => m⟩
  · rw [exact _ _ c,(sides _ _).1,(sides _ _).2]
    exact ⟨old,.inr ⟨rfl,fun _ m => m⟩⟩
  · simp only [bill,List.length_append,List.length_map,e]
  · simp only [bill,List.length_append,List.length_map,q]
  · intro ys h
    obtain ⟨l,d⟩ := a ys h
    rw [←split ys]
    apply Nat.add_le_add (n _ l)
    rcases d with w|⟨_,w⟩
    · exact (Canon.compare b w).1
    · exact Nat.le_trans (by decide : 11 ≤ 12) (Canon.compare r w).1
  · intro ys h d
    obtain ⟨l,t⟩ := a ys h
    obtain ⟨m,y⟩ := t.resolve_left (fun z => d (List.append_subset.mp z).2)
    exact ⟨m,by rw [←split ys]; exact Nat.add_le_add (n _ l) (Canon.compare r y).1⟩

end Basis.Christmas
