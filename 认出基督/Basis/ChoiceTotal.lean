import Basis.ChoiceShadow

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

open Canon.Free Previous Logos
open Screen.ByQuestion (keysFor priceOfList fullMenu)
open Rooted.Local (targets scope)

variable (v : Venue) (l : List Line) (ts : List Item) (xs : List Key)
def withTitle :=
  ∀ w f, rulesHold v (read l) (applyTo l) w f → Screen.accept (reg w) xs →
    named w ∧ ∀ t ∈ ts, (reg w).a.goal t

theorem equal (m : xs ⊆ Screen.menu) (h : withTitle v l ts xs) : lines v ⊆ l := by
  rw [← core]
  apply Classical.byContradiction
  intro n
  let w := report v (read l) False
  have g : Screen.base (reg w) := Screen.original _ (fun k _ => Rooted.anchor k)
  exact (h w _ (observed _ _ _ _ n) (fun k e => g k (m e))).1.2

theorem deduction (h : withTitle v l ts xs) (u : Setting)
    (e : scope true false u) (p : Screen.accept u xs) :
    ∀ t ∈ Item.t07 :: ts, u.a.goal t := by
  intro t m
  rcases List.mem_cons.mp m with rfl|m
  · apply challenge v l u
    rintro w f rfl a
    exact (h _ f a p).1
  obtain ⟨z⟩ := e.1 rfl
  exact (h _ _ (safe v l u z) p).2 _ m

theorem joint (m : xs ⊆ Screen.menu) :
    withTitle v l ts xs ↔
    lines v ⊆ l ∧ ts ⊆ targets ∧ keysFor true false (.t07 :: ts) ⊆ xs := by
  constructor
  · intro h
    obtain ⟨a,b⟩ := (priceOfList true false _ _ m).mp (deduction _ _ _ _ h)
    exact ⟨equal _ _ _ _ m h,fun _ i => a (List.mem_cons_of_mem _ i),b⟩
  rintro ⟨a,b,c⟩ w f d h
  have u : scope true false (reg w) := ⟨fun _ => ⟨f.point⟩,fun e => Bool.noConfusion e⟩
  have g := (priceOfList true false (.t07 :: ts) xs m).mpr
    ⟨List.cons_subset.mpr ⟨by decide,b⟩,c⟩ (reg w) u h
  exact ⟨(laws _ _).mpr a _ f (g _ (by simp)) d,
    fun t j => g t (List.mem_cons_of_mem _ j)⟩

theorem just (m : xs ⊆ Screen.menu) :
    withTitle v l [] xs ↔ lines v ⊆ l ∧ Screen.ByQuestion.route .t07 ⊆ xs := by
  rw [joint v l [] xs m]
  exact and_congr Iff.rfl ((and_iff_right (by decide)).trans (by rfl))

theorem all (m : xs ⊆ Screen.menu) :
    withTitle v l old xs ↔ lines v ⊆ l ∧ Screen.menu ⊆ xs := by
  rw [joint v l old xs m]
  exact and_congr Iff.rfl ((and_iff_right (by decide)).trans (by rfl))

theorem minimum (m : xs ⊆ Screen.menu) :
    (withTitle v l [] xs → 23 ≤ l.length + xs.length + 1) ∧
    (withTitle v l old xs → 96 ≤ l.length + xs.length + 1) := by
  have a := count v
  constructor
  · intro h
    obtain ⟨u,t⟩ := (just _ _ _ m).mp h
    have b := (Canon.compare a.2 u).1
    have c : 9 ≤ xs.length := (Canon.compare (Screen.ByQuestion.range .t07).1 t).1
    omega
  intro h
  obtain ⟨u,t⟩ := (all _ _ _ m).mp h
  have b := (Canon.compare a.2 u).1
  have c : 82 ≤ xs.length := (Canon.compare Screen.size.2.1 t).1
  omega

theorem tight :
    withTitle v (lines v) [] (Screen.ByQuestion.route .t07) ∧
    withTitle v (lines v) old Screen.menu ∧
    (lines v).length + (Screen.ByQuestion.route .t07).length + 1 = 23 ∧
    (lines v).length + Screen.menu.length + 1 = 96 := by
  exact ⟨(just _ _ _ (Screen.ByQuestion.range .t07).2).mpr ⟨fun _ m => m,fun _ m => m⟩,
    (all _ _ _ (fun _ m => m)).mpr ⟨fun _ m => m,fun _ m => m⟩,
    by cases v <;> rfl,by cases v <;> rfl⟩

end Basis.Correction
