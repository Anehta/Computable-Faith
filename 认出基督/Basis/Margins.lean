import Basis.Editorial
import Basis.Gate

namespace Basis.Passion
open Canon.Free Short Previous Focus Variant Logos
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

def external (k : Key) := k ∉ sceneKeys
def allExcept (v) := ∀ k, external k → ask v k

theorem base : allExcept good :=
  fun k _ => (old_pass _ (fun _ _ => Casebook.allKeys _) k).mp (Casebook.allKeys k)

def changed := [Key.deathIndex,Key.trulyDead,Key.report,Key.permanent]

theorem keep {v} (p : Keep v changed) (a : Also v) (w : worthy v)
    (b : Short.breath v) (u : Short.undying v) (e : effect v) : allExcept v := by
  intro i n
  by_cases z : i = .benefit
  · subst i
    exact e
  by_cases f : i = .revere
  · subst i
    exact w
  by_cases g : i = .report
  · subst i
    exact b
  by_cases l : i = .permanent
  · subst i
    exact u
  have r : Plain.use v i := by
    by_cases d : Plain.active i = true
    · apply preserved p i d
      intro m
      simp only [changed,List.mem_cons,List.not_mem_nil,or_false] at m
      rcases m with rfl|rfl|rfl|rfl
      · exact n (by decide)
      · exact n (by decide)
      · exact g rfl
      · exact l rfl
    · exact outside a i d
  simpa only [ask,useAt,z,f,g,l,↓reduceIte] using r

abbrev early : Setting := {model bright False with
  a := {Variant.scene bright False with
    start := 0
    died := 0
    bears := fun p n _ => n = true ∨ p = J
    livesAs := fun _ n t => n = true ∨ 2 ≤ t } }

abbrev alive : Setting := {model bright False with
  a := {Variant.scene bright False with
    livesAs := fun _ n t => n = true ∨ t ≠ 4 } }

theorem preserved_early : allExcept early := by
  have p : Keep early changed := {
    deathIndex := .inl (by decide)
    trulyDead := .inl (by decide)
    report := .inl (by decide)
    permanent := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [early,model,Variant.scene,dim,bright] using h
      | offers => exact .inl rfl)
    divineBearer := .inr (fun _ _ _ => .inl rfl)
    assumes := .inr (fun _ _ => .inr rfl)
    twoKinds := .inr (by intro _ n _ _; cases n <;> simp [early,model,Variant.scene])
    embodied := .inr (by
      intro p h
      have e : p = J := Option.some.inj (h.resolve_right (by simp : some p ≠ none)).1
      exact ⟨0,.inr e⟩)
    sonAlone := .inr (fun _ _ h => h.resolve_left Bool.false_ne_true)
    divinity := .inr (fun _ _ _ => by simp [early,model,Variant.scene])
    alreadyBorn := .inr (Nat.le_refl _)
    afterThird := .inr (by exact (by decide : 2 ≤ (6:Nat)))
    bodily := .inr (fun _ _ h => .inr (h.2.symm ▸ (by decide : 2 ≤ (5:Nat))))
    restDay := .inr (fun h => h.elim Bool.false_ne_true (by decide : ¬2 ≤ (1:Nat)))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    succession := .inr (by
      intro p t g _
      by_cases h : 6 ≤ t
      · have a : 6 ≤ t+1 := Nat.le.step h
        simpa [early,model,Variant.scene,bright,h,a] using g
      · simp [early,model,Variant.scene,h] at g) }
  refine keep p {} (fun _ _ => trivial) (fun _ => .inr (by decide)) ?_
    (base .benefit (by unfold external; decide))
  intro t j _
  change 6 ≤ t at j
  exact .inr (by change 2 ≤ t+1; omega)

theorem preserved_alive : allExcept alive := by
  have p : Keep alive changed := {
    deathIndex := .inl (by decide)
    trulyDead := .inl (by decide)
    report := .inl (by decide)
    permanent := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [alive,model,Variant.scene,dim,bright] using h
      | offers => exact .inl rfl)
    bodily := .inr (fun _ _ h => .inr (h.2.symm ▸ (by decide : (5:Nat) ≠ 4)))
    restDay := .inr (fun h => h.elim Bool.false_ne_true (fun n => n rfl))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    succession := .inr (by
      intro p t g _
      by_cases h : 6 ≤ t
      · have a : 6 ≤ t+1 := Nat.le.step h
        simpa [alive,model,Variant.scene,bright,h,a] using g
      · simp [alive,model,Variant.scene,h] at g) }
  refine keep p {} (fun _ _ => trivial) (fun _ => .inr (by decide)) ?_
    (base .benefit (by unfold external; decide))
  intro t j _
  change 6 ≤ t at j
  exact .inr (by change t+1 ≠ 4; omega)

theorem too_early : death early ∧ ¬fragment (page early accepted) := by
  refine ⟨fun h => h.elim Bool.false_ne_true (by decide : ¬2 ≤ (0:Nat)),?_⟩
  intro f
  exact (Nat.lt_irrefl 0) (f .t15 (by decide)).2.2.1

theorem still_alive : clock alive ∧ ¬fragment (page alive accepted) := by
  refine ⟨by unfold clock; decide,?_⟩
  intro f
  exact (f .t15 (by decide)).2.2.2.2.2 (.inr (by decide : (3:Nat) ≠ 4))

end Basis.Passion
