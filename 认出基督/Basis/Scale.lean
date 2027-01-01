import Basis.Gate

namespace Basis.Casebook
open Seven Canon.Existence
set_option maxHeartbeats 5500000
set_option maxRecDepth 4096

def price : Aim → Nat
  | .alone => 6
  | .together => 90
  | .lord => 92

def favorite : Aim → List Fee
  | .alone => pack true Nine.life
  | .together => pack false Short.menu
  | .lord => Fee.right :: Fee.assumption .lordName :: pack false Short.menu

def take (a : Aim) (i : Wish) := favorite a ++ (Seven.first i).map Fee.edge
def bill (a : Aim) (i : Wish) := price a + (Seven.first i).length + 1

theorem sample (a) : favorite a ∈ batches a ∧ (favorite a).length = price a := by
  cases a <;> exact ⟨List.mem_cons_self _ _,rfl⟩

theorem packed_only (p : Bool) (s : List Key) (n : s.Nodup) (no : Key.lordName ∉ s) :
    (pack p s).Nodup ∧ (∀ i, Fee.edge i ∉ pack p s) ∧
      Fee.assumption .lordName ∉ pack p s ∧ Fee.right ∉ pack p s := by
  have h : (s.map Fee.assumption).Nodup := by
    apply List.pairwise_map.mpr
    simpa [List.Nodup] using n
  have g : (s.map Fee.assumption ++ [Fee.point]).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_append]
    refine ⟨h,by decide,?_⟩
    intro i m j b
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp m
    simp at b
    subst j
    intro bad
    contradiction
  cases p <;> simp [pack,g,h,no]

theorem pair_only (s) (h : s ∈ Four.pairs) :
    (Four.fixed ++ s).Nodup ∧ Key.lordName ∉ Four.fixed ++ s ∧ s.length = 2 := by
  have a : s.Nodup ∧ Key.lordName ∉ s ∧ s.length = 2 ∧ s ⊆ Four.changing := by
    simp only [Four.pairs,List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl|rfl <;> decide
  have b : Key.lordName ∉ Four.fixed := by rw [Four.inside,Short.member]; decide
  refine ⟨?_,by simp [b,a.2.1],a.2.2.1⟩
  unfold List.Nodup
  rw [List.pairwise_append]
  exact ⟨Four.card.2,a.1,fun _ p _ q e => ((Four.inside _).mp p).2
    (a.2.2.2 (e.symm ▸ q))⟩

theorem shared_only (s) (h : s ∈ shared) :
    s.Nodup ∧ (∀ i, Fee.edge i ∉ s) ∧ Fee.assumption .lordName ∉ s ∧
      Fee.right ∉ s ∧ s.length = 90 := by
  rcases List.mem_cons.mp h with rfl|k
  · obtain ⟨n,e,l,t⟩ := packed_only false _ Short.size.2 (by rw [Short.member]; decide)
    exact ⟨n,e,l,t,rfl⟩
  · obtain ⟨q,m,rfl⟩ := List.mem_map.mp k
    obtain ⟨d,x,b⟩ := pair_only q m
    obtain ⟨n,e,l,t⟩ := packed_only true _ d x
    exact ⟨n,e,l,t,by simp [pack,Four.card.1,b]⟩

theorem clean (a s) (m : s ∈ batches a) :
    s.Nodup ∧ (∀ i, Fee.edge i ∉ s) ∧ price a ≤ s.length := by
  cases a with
  | alone =>
    change s ∈ solo at m
    simp only [solo,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl
    · obtain ⟨n,e,_⟩ := packed_only true Nine.life (by decide) (by decide)
      exact ⟨n,e,by decide⟩
    · obtain ⟨n,e,_⟩ := packed_only false Nine.list Nine.shape.2.1 (by decide)
      exact ⟨n,e,by decide⟩
  | together =>
    obtain ⟨n,e,_,_,l⟩ := shared_only _ m
    exact ⟨n,e,Nat.le_of_eq l.symm⟩
  | lord =>
    obtain ⟨c,h,rfl⟩ := List.mem_map.mp m
    obtain ⟨n,e,l,t,d⟩ := shared_only _ h
    exact ⟨by simp [l,t,n],fun i => by simp [e i],by simp [d,price]⟩

theorem once (a s) (m : s ∈ batches a) (i t) (r : t ∈ Seven.menu i) :
    (s ++ t.map Fee.edge).Nodup := by
  obtain ⟨n,e,_⟩ := clean _ _ m
  have g : (t.map Fee.edge).Nodup := by
    apply List.pairwise_map.mpr
    simpa [List.Nodup] using (included _ _ r).1
  unfold List.Nodup
  rw [List.pairwise_append]
  refine ⟨n,g,?_⟩
  intro x b z c
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp c
  rintro rfl
  exact e j b

theorem optimal (a i) :
    Canon.Enough pay (goal a i) (take a i) ∧ (take a i).length + 1 = bill a i ∧
    ∀ xs, Canon.Enough pay (goal a i) xs → (take a i).length ≤ xs.length := by
  refine ⟨(routes _ _ _).mpr ⟨_,(sample a).1,_,first_in i,fun _ m => m⟩,
    by simp [take,(sample a).2,bill],?_⟩
  intro xs ok
  obtain ⟨b,m,t,r,h⟩ := (routes _ _ _).mp ok
  have le := (Canon.compare (once _ _ m _ _ r) h).1
  apply Nat.le_trans _ le
  simp only [take,List.length_append,List.length_map,(sample a).2]
  exact Nat.add_le_add (clean _ _ m).2.2 (included _ _ r).2.2.1

theorem counted (a i) :
    Canon.Enough (law pay) (actual (goal a i)) (includeA0 (take a i)) ∧
    (includeA0 (take a i)).length = bill a i ∧
    ∀ xs, Canon.Enough (law pay) (actual (goal a i)) xs → bill a i ≤ xs.length := by
  obtain ⟨ok,eq,lb⟩ := optimal a i
  obtain ⟨yes,d,p⟩ := minimum ok lb
  exact ⟨yes,d.trans eq,fun xs h => eq ▸ p xs h⟩

theorem costs :
    [Aim.alone,.together,.lord].map (fun a =>
      [Wish.two,.eighteen,.both].map (bill a)) =
    [[10,9,11],[94,93,95],[96,95,97]] := by rfl

end Basis.Casebook
