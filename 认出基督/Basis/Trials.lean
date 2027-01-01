import Basis.Nine

/-!
Compare every family of tests for substitution, with all the other
89 inputs unchanged. A test names the needs that must be met by the
same representative. The tests may differ and need not be finite.
-/
namespace Basis.Trials
open Canon.Free Short Previous Focus Variant
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096

abbrev Family := (Nat → Prop) → Prop
def detects (f : Family) := ∀ n m, ∃ s, f s ∧ s 0 ∧ s n ∧ s m
def asksFor (f : Family) (v : Setting) :=
  ∀ s, f s → ∃ x, ∀ i, s i → v.a.Repairs x i
def others (v : Setting) := ∀ k ∈ menu, k ≠ Key.supply → useAt v k

theorem size : (menu.filter (fun i => decide (i ≠ Key.supply))).length = 89 := rfl

theorem word (v) (h : others v) : v.a.goal .t05 := by
  apply small05
  intro k m
  simp only [route,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl
  · exact h .namesake (by rw [member]; decide) (by decide)
  · exact h .sameChild (by rw [member]; decide) (by decide)
  · exact h .onlySon (by rw [member]; decide) (by decide)
  · exact h .childWord (by rw [member]; decide) (by decide)
  · exact h .assumes (by rw [member]; decide) (by decide)
  · exact h .sonAlone (by rw [member]; decide) (by decide)

theorem pass (f) (d : detects f) (v) (h : others v) (a : asksFor f v) :
    v.a.Universal (some v.a.jesus) := by
  obtain ⟨n,no⟩ := (show Finite.outside v from h .finiteAgent
    (by rw [member]; decide) (by decide))
  have l : asks v .license := h .license (by rw [member]; decide) (by decide)
  have e : asks v .embodied := h .embodied (by rw [member]; decide) (by decide)
  have u : asks v .sonAlone := h .sonAlone (by rw [member]; decide) (by decide)
  intro m
  obtain ⟨s,j,p,q,r⟩ := d n m
  obtain ⟨x,ok⟩ := a s j
  cases x with
  | none => exact (no (ok n q)).elim
  | some x =>
    obtain ⟨t,b⟩ := e x (l _ (ok 0 p).1)
    have eq := (word v h).2.2 x (u _ t b)
    exact eq ▸ ok m r

theorem fill (f) (d : detects f) (v) (h : others v) :
    asksFor f v ↔ allows v menu := by
  constructor
  · intro a i m
    by_cases e : i = .supply
    · subst i
      exact fun _ => ⟨_,fun b _ => pass f d v h a b⟩
    · exact h i m e
  · exact fun yes _ _ => ⟨_,fun j _ => (enough _ yes .t14 (by decide)).1 j⟩

/-- Every potential obstruction is realized without altering the other
inputs. The Father cannot take level zero. The outside option has a
gap at n. The candidate has a gap at m. -/
abbrev lack (n m : Nat) : Setting := {model bright False with
  a := {scene bright False with
    authorized := fun x i => (x = some J ∧ i ≠ m) ∨ (x = none ∧ i ≠ n) ∨
      (x = some F ∧ i ≠ 0)
    able := fun _ _ => True } }

theorem holds (n m) : others (lack n m) := by
  have p : Keep (lack n m) [Key.supply] := {
    supply := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [lack,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    finiteAgent := .inr (⟨n,by
      intro a
      rcases a.1 with h|h|h
      · exact (by decide : (none : Option Position) ≠ some J) h.1
      · exact h.2 rfl
      · exact (by decide : (none : Option Position) ≠ some F) h.1⟩)
    license := .inr (by
      intro x a
      rcases a with h|h|h
      · exact .inl ⟨h.1,rfl⟩
      · exact .inr h.1
      · exact (h.2 rfl).elim)
    benefit := .inr (by
      intro x i r _ b _
      exact ⟨(Option.some.inj r).symm,b⟩) }
  intro k b ne
  have z := preserved p k ((member k).mp b).1 (by simpa using ne)
  apply shift _ _ k z
  intro j t
  apply preserved p
  · simp only [spent,out,List.mem_cons,List.not_mem_nil,or_false] at t
    rcases t with rfl|rfl|rfl|rfl|rfl <;> decide
  · intro e
    obtain rfl := List.mem_singleton.mp e
    exact (by unfold spent out; decide : Key.supply ∉ spent) t

theorem misses (n m) : ¬ (lack n m).a.goal .t14 := by
  intro g
  rcases (g.1 m).1 with h|h|h
  · exact h.2 rfl
  · exact (by decide : some J ≠ (none : Option Position)) h.1
  · exact (by decide : some J ≠ some F) h.1

theorem test (f) : (∀ v, others v → asksFor f v → fragment v) ↔ detects f := by
  constructor
  · intro a n m
    apply Classical.byContradiction
    intro no
    apply misses n m
    apply a _ (holds n m) _ _ (by decide)
    intro s h
    by_cases u : s 0
    · by_cases w : s n
      · exact ⟨some J,fun _ j => ⟨.inl ⟨rfl,fun e => no ⟨s,h,u,w,e ▸ j⟩⟩,trivial⟩⟩
      · exact ⟨none,fun _ j => ⟨.inr (.inl ⟨rfl,fun e => w (e ▸ j)⟩),trivial⟩⟩
    · exact ⟨some F,fun _ j => ⟨.inr (.inr ⟨rfl,fun e => u (e ▸ j)⟩),trivial⟩⟩
  · exact fun g v h a => enough _ ((fill _ g v h).mp a)

def pair : Family := fun s => ∃ j k, ∀ i, s i ↔ i = j ∨ i = k
def triple : Family := fun s => ∃ j k, ∀ i, s i ↔ i = 0 ∨ i = j ∨ i = k

theorem three : detects triple :=
  fun n m => ⟨fun i => i = 0 ∨ i = n ∨ i = m,⟨n,m,fun _ => Iff.rfl⟩,
    .inl rfl,.inr (.inl rfl),.inr (.inr rfl)⟩

theorem two : ¬detects pair := by
  intro h
  obtain ⟨s,⟨j,k,e⟩,a,b,c⟩ := h 1 2
  have u := (e _).mp a
  have v := (e _).mp b
  have w := (e _).mp c
  omega

theorem sharp : (∀ v, others v → asksFor triple v → fragment v) ∧
    ∃ v, others v ∧ asksFor pair v ∧ ¬ v.a.goal .t14 := by
  refine ⟨(test _).mpr three,lack 1 2,holds 1 2,?_,misses 1 2⟩
  rintro s ⟨j,k,e⟩
  by_cases a : 0 = j ∨ 0 = k
  · by_cases b : 1 = j ∨ 1 = k
    · refine ⟨some J,?_⟩
      intro i h
      have y := (e _).mp h
      exact ⟨.inl ⟨rfl,by omega⟩,trivial⟩
    · exact ⟨none,fun _ t => ⟨.inr (.inl ⟨rfl,fun u => b ((e 1).mp (u ▸ t))⟩),trivial⟩⟩
  · exact ⟨some F,fun _ t => ⟨.inr (.inr ⟨rfl,fun u => a ((e 0).mp (u ▸ t))⟩),trivial⟩⟩

end Basis.Trials
