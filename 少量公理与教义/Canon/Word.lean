import Canon.Free

/-! Reading "through him" as a role in giving existence, not as a bare
chronological precedence. Three different roles are named independently.
No term below presupposes that Jesus is identical with the Word or that
the Word has the Father's essence. We do posit a strong creator/creature
distinction when invoking .other. -/
namespace Canon.Word
open Free

inductive Term where
  | via | noSelf | other | word | jesus | only | visible | invisible | order
  deriving DecidableEq, Repr

def law (a : Data) : Term → Prop
  | .via => ∀ x, a.made x → a.through a.word x
  | .noSelf => ∀ p, a.made (a.essence p) → ¬ a.through p (a.essence p)
  | .other => ∀ x, x ≠ a.root → a.made x
  | .word => a.begotten a.word
  | .jesus => a.begotten a.jesus
  | .only => ∀ p q, a.begotten p → a.begotten q → p = q
  | .visible => ∃ x, a.visible x ∧ a.made x
  | .invisible => ∃ x, ¬ a.visible x ∧ a.made x
  | .order => ∀ p x, a.made x → a.through p x → a.before (a.essence p) x

def Sole (a : Data) :=
  a.essence a.word = a.root ∧ ∀ x, ¬ a.made x ↔ x = a.root

variable (a : Data)
theorem uncreated (via : law a .via) (no : law a .noSelf) :
    ¬ a.made (a.essence a.word) := fun m => no _ m (via _ m)

theorem cost_of_other :
    law a .other ↔ ∀ x, ¬ a.made x → x = a.root :=
  ⟨fun h x n => Classical.byContradiction (fun e => n (h x e)),
   fun h x e => Classical.byContradiction (fun n => e (h x n))⟩

theorem one_source (via : law a .via) (no : law a .noSelf) (split : law a .other) :
    Sole a := by
  have free := uncreated a via no
  have price := (cost_of_other a).mp split
  have id := price _ free
  exact ⟨id,fun x => ⟨price x,fun h => (id.trans h.symm) ▸ free⟩⟩

theorem bearer (w : law a .word) (j : law a .jesus) (u : law a .only) : a.goal .t05 :=
  ⟨u _ _ j w,j,fun p h => u p _ h j⟩

theorem all_made (via : law a .via) (name : a.goal .t05) : a.goal .t10 := by
  intro x mx
  rw [name.1]
  exact via _ mx

/-- This route to item 09 explicitly avoids appealing to .other. -/
theorem not_made (via : law a .via) (no : law a .noSelf) (name : a.goal .t05) :
    a.goal .t09 := ⟨name.2.1,fun h => no _ h (all_made a via name _ h)⟩

theorem worlds (via : law a .via) (no : law a .noSelf) (split : law a .other)
    (name : a.goal .t05) (seen : law a .visible) (hidden : law a .invisible)
    (step : law a .order) : a.goal .t04 := by
  obtain ⟨x,s,g⟩ := seen
  obtain ⟨y,n,h⟩ := hidden
  have all := all_made a via name
  have same := one_source a via no split
  refine ⟨fun t m => ?_,⟨x,s,g,all x g⟩,⟨y,n,h,all y h⟩⟩
  exact ⟨same.1 ▸ step _ _ m (via t m),fun e => (same.2 t).mpr e.symm m⟩

inductive Aim where
  | unmade | sole | son | creation | through | divine | group
  deriving DecidableEq, Repr

def target : Aim → Data → Prop
  | .unmade,v => ¬ v.made (v.essence v.word)
  | .sole,v => Sole v
  | .son,v => v.goal .t05
  | .creation,v => v.goal .t04
  | .through,v => v.goal .t10
  | .divine,v => v.goal .t09
  | .group,v => v.goal .t04 ∧ v.goal .t05 ∧ v.goal .t09 ∧ v.goal .t10

def need : Aim → List Term
  | .unmade => [.via,.noSelf]
  | .sole => [.via,.noSelf,.other]
  | .son => [.word,.jesus,.only]
  | .through => [.via,.word,.jesus,.only]
  | .divine => [.via,.noSelf,.word,.jesus,.only]
  | .creation | .group => [.via,.noSelf,.other,.word,.jesus,.only,.visible,.invisible,.order]

def AllTerms := ∀ i, law a i

theorem all (h : AllTerms a) : target .group a :=
  let named := bearer a (h .word) (h .jesus) (h .only)
  ⟨worlds a (h .via) (h .noSelf) (h .other) named (h .visible) (h .invisible) (h .order),
    named,not_made a (h .via) (h .noSelf) named,all_made a (h .via) named⟩

theorem sufficient (k : Aim) : Enough law (target k) (need k) := by
  intro v h
  cases k with
  | unmade => exact uncreated v (h _ (by decide)) (h _ (by decide))
  | sole => exact one_source v (h _ (by decide)) (h _ (by decide)) (h _ (by decide))
  | son => exact bearer v (h _ (by decide)) (h _ (by decide)) (h _ (by decide))
  | through => exact all_made v (h _ (by decide)) (bearer v (h _ (by decide)) (h _ (by decide)) (h _ (by decide)))
  | divine => exact not_made v (h _ (by decide)) (h _ (by decide)) (bearer v (h _ (by decide)) (h _ (by decide)) (h _ (by decide)))
  | creation => exact (all v (fun i => h i (by cases i <;> decide))).1
  | group => exact all v (fun i => h i (by cases i <;> decide))

end Canon.Word
