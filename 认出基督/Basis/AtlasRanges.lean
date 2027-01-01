import Basis.AtlasScope
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

open Rooted.Local (scope missing6 missing27 fromShare fromGifts)

variable (r p : Bool)

theorem restricted (t) : limited r p t ⊆ route t ∧ (limited r p t).Nodup := by
  unfold limited
  split
  · rename_i u; rw [u.2]; decide
  split
  · rename_i u; rw [u.2]; decide
  split
  · rename_i u; rw [u.2]; decide
  exact ⟨fun _ m => m,(range t).1⟩

theorem restrictedProof (t) (m : t ∈ targets) (v) (d : scope r p v)
    (h : accept v (limited r p t)) : v.a.goal t := by
  unfold limited at h
  split at h
  · rename_i u
    obtain ⟨w⟩ := d.1 u.1
    rw [u.2]
    exact oneWorld v w h
  split at h
  · rename_i u
    obtain ⟨w⟩ := d.1 u.1
    rw [u.2]
    exact reverence v w h
  split at h
  · rename_i u; rw [u.2]
    exact several v (d.2 u.1) h
  exact upper t m v h

theorem exception (t) (m : t ∈ targets) (k) (j : k ∈ limited r p t) :
    ∃ v, scope r p v ∧ apart v k ∧ ¬v.a.goal t := by
  have u := (restricted r p t).1 j
  obtain ⟨v,h,_,z⟩ := boundary k ((range t).2 u)
  have g (y) (a : apart y k) (e : ¬y.a.goal t) (b : scope r p y) :
      ∃ y, scope r p y ∧ apart y k ∧ ¬y.a.goal t := ⟨_,b,a,e⟩
  by_cases b : r = true ∧ k = Key.formerGlory
  · rcases b with ⟨rfl,rfl⟩
    have x : t = .t06 := by
      cases p <;> cases t <;> first | rfl | exact absurd j (by decide)
    subst t
    exact g _ noGloryPass missing6 ⟨fun _ => ⟨false⟩,fun _ => ⟨i0,i1,fun e => Option.noConfusion e⟩⟩
  by_cases c : p = true ∧ k = Key.different
  · rcases c with ⟨rfl,rfl⟩
    have x : t = .t27 := by
      cases r <;> cases t <;> first | rfl | exact absurd j (by decide)
    subst t
    exact g _ alikePass missing27 ⟨fun _ => ⟨false⟩,fun _ => ⟨i0,i1,fun e => Option.noConfusion e⟩⟩
  exact g v h (fun a => (z _ m).mp a u)
    ⟨fun i => fromShare v (h .formerGlory (by decide) (fun e => b ⟨i,e.symm⟩)),
     fun i => fromGifts v (h .different (by decide) (fun e => c ⟨i,e.symm⟩))⟩

def within (t) (xs) := ∀ v, scope r p v → accept v xs → v.a.goal t

theorem localPrice (t xs) (a : xs ⊆ menu) :
    within r p t xs ↔ t ∈ targets ∧ limited r p t ⊆ xs := by
  constructor
  · intro s
    have f : enough t menu := fun v h => s v
      ⟨fun _ => fromShare _ (h _ (by decide : Key.formerGlory ∈ menu)),
       fun _ => fromGifts _ (h _ (by decide : Key.different ∈ menu))⟩ (smaller h a)
    have m := ((exact t _ (fun _ h => h)).mp f).1
    refine ⟨m,?_⟩
    intro k j
    obtain ⟨v,e,b,g⟩ := exception r p t m k j
    exact Classical.byContradiction (fun n => g (s v e (fun u i =>
      b u (a i) (by rintro rfl; exact n i))))
  rintro ⟨m,f⟩ v d s
  exact restrictedProof r p _ m _ d (smaller s f)

def keysFor (ts : List Item) :=
  menu.filter (fun j => ts.any (fun t => decide (j ∈ limited r p t)))
theorem uses (ts k) : k ∈ keysFor r p ts ↔ ∃ t ∈ ts, k ∈ limited r p t := by
  simp only [keysFor,List.mem_filter,List.any_eq_true,decide_eq_true_eq]
  exact ⟨And.right,fun h => ⟨by
    obtain ⟨t,_,j⟩ := h; exact (range t).2 ((restricted r p t).1 j),h⟩⟩

theorem priceOfList (ts xs) (a : xs ⊆ menu) :
    (∀ v, scope r p v → accept v xs → ∀ t ∈ ts, v.a.goal t) ↔
    ts ⊆ targets ∧ keysFor r p ts ⊆ xs := by
  constructor
  · intro h
    have g t m := (localPrice r p t xs a).mp (fun v d u => h _ d u t m)
    refine ⟨fun _ m => (g _ m).1,?_⟩
    intro k u
    obtain ⟨t,m,n⟩ := (uses _ _ _ _).mp u
    exact (g t m).2 n
  rintro ⟨b,c⟩ v d h t u
  exact ((localPrice r p t xs a).mpr ⟨b u,fun k m => c ((uses r p _ k).mpr ⟨t,u,m⟩)⟩) v d h

theorem fullMenu : keysFor r p old = menu := by
  cases r <;> cases p <;> rfl

theorem nodup (ts) : (keysFor r p ts).Nodup ∧ keysFor r p ts ⊆ menu :=
  ⟨size.2.1.filter _,fun _ m => (List.mem_filter.mp m).1⟩

end Basis.Screen.ByQuestion
