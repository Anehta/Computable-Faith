import Basis.When

namespace Basis.When
open Canon.Free Variant Short Focus Previous Logos
set_option maxHeartbeats 5200000
set_option maxRecDepth 4096

variable (d gap : Nat) (y : Prop)
abbrev seat := 4+d+gap

/-- The old answers permit any positive delay before life resumes, any
further delay before ascent, and either value of the event marker. -/
abbrev calendar : Setting := {model bright False with
  testimony := fun _ _ => False
  a := {scene bright False with
    livesAs := fun p n t => n = true ∨ (p = J ∧ ((1 ≤ t ∧ t < 3) ∨ 4+d ≤ t))
    event := y
    ascent := seat d gap
    ascends := fun p t => p = J ∧ t = seat d gap
    seat := fun p t => p = J ∧ t = seat d gap
    throne := fun t => if seat d gap ≤ t then some J else none
    appears := fun p t => p = J ∧ t = seat d gap+1
    coming := seat d gap + 1
    beginning := seat d gap + 2
    home := fun i t => i = i0 ∧ seat d gap + 2 ≤ t
    tears := fun _ t => t < seat d gap + 2
    perishes := fun _ t => t < seat d gap + 2
    alive := fun i _ => i = i0 } }

def discard := [Key.report,Key.bodily,Key.permanent,Key.restDay,Key.resurrection,
  Key.afterThird,Key.renew]
theorem kept : Keep (calendar d gap y) discard := by
  exact {
    report := .inl (by decide)
    bodily := .inl (by decide)
    restDay := .inl (by decide)
    resurrection := .inl (by decide)
    permanent := .inl (by decide)
    afterThird := .inl (by decide)
    renew := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [calendar,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    trulyDead := .inr (by
      intro r p m _ h
      change r = 3 at m
      subst r
      have a : (1 ≤ (3:Nat) ∧ (3:Nat) < 3) ∨ 4+d ≤ 3 :=
        (h.resolve_left Bool.false_ne_true).2
      omega)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    ascentRecord := .inr ⟨rfl,rfl⟩
    honor := .inr (fun _ h => h)
    installation := .inr (by
      intro p h
      have e : p = J := h.1
      simp [calendar,model,scene,e])
    returnPledge := .inr (fun _ h => ⟨h.1,rfl⟩)
    arrive := .inr (Nat.le_succ _)
    jurisdiction := .inr (by
      intro p e i _
      have g : J = p := by simpa [calendar,model,scene] using e
      exact .inl ⟨g.symm,rfl⟩)
    succession := .inr (by
      intro p t e _
      by_cases h : seat d gap ≤ t
      · have next : seat d gap ≤ t+1 := Nat.le.step h
        simpa [calendar,model,scene,h,next] using e
      · simp [calendar,model,scene,h] at e)
    afterComing := .inr (Nat.le_succ _)
    entry := .inr (fun _ h => ⟨h,Nat.le_refl _⟩)
    noExile := .inr (fun _ _ g h => ⟨h.1,Nat.le.step g⟩)
    inhabit := .inr (fun _ _ h => h.1)
    noTears := .inr (fun _ _ g _ => Nat.not_lt_of_ge g)
    noDeath := .inr (fun _ _ g _ => Nat.not_lt_of_ge g) }

theorem distinct : ∀ k ∈ discard, k ∈ menu → k = .report ∨ k = .permanent := by
  intro k m
  simp only [discard,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rw [member] <;> decide

theorem chosen : allows (calendar d gap y) menu := by
  intro k m
  by_cases a : k = .revere
  · subst k
    exact fun _ _ => trivial
  by_cases r : k = .report
  · subst k
    exact fun _ => .inr ⟨rfl,.inr (Nat.le_add_right _ _)⟩
  by_cases t : k = .permanent
  · subst k
    intro j h _
    change 4 + d + gap ≤ j at h
    exact .inr ⟨rfl,.inr (by omega : 4 + d ≤ j+1)⟩
  have g := preserved (kept d gap y) k ((member _).mp m).1
    (fun i => (distinct k i m).elim r t)
  simpa only [useAt,a,r,t,↓reduceIte] using g

theorem first : (calendar d gap y).a.Earliest (4+d) := by
  refine ⟨by change 3 < 4+d; omega,.inr ⟨rfl,.inr (Nat.le_refl _)⟩,?_⟩
  intro j h g
  change 3 < j at h
  have e : (1 ≤ j ∧ j < 3) ∨ 4+d ≤ j := (g.resolve_left Bool.false_ne_true).2
  omega

theorem realize :
    ∃ v : Setting, allows v menu ∧ v.a.lives v.a.jesus (v.a.died-1) ∧
      v.a.Earliest (v.a.died+1+d) ∧ v.a.ascent = v.a.died+1+d+gap ∧ (v.a.event ↔ y) ∧
      (v.a.goal .t17 ↔ y ∧ d = 1) := by
  refine ⟨calendar d gap y,chosen _ _ _,.inr ⟨rfl,.inl (by decide : (1 ≤ (2:Nat) ∧ (2:Nat) < 3))⟩,
    first d gap y,rfl,Iff.rfl,?_⟩
  constructor
  · intro h
    have a : 5 = 4+d := earliest_unique _ _ (first d gap y) _ h.2.1
    exact ⟨h.1,by omega⟩
  · rintro ⟨g,rfl⟩
    have f := first 1 gap y
    exact ⟨g,f,_,f,earliest_unique _ _ f⟩

end Basis.When
