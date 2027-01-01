import Basis.Short

namespace Basis.Short
open Previous Canon.Free Variant
set_option maxHeartbeats 5600000
set_option maxRecDepth 4096

variable (v : Setting)
def spent := Key.permanent :: out
def restore := Key.report :: spent

theorem prior_worship (a : Plain.use v .via) (z : Plain.use v .selfBan)
    (r : Plain.use v .revere) : worthy v := by
  intro p h
  have e := h.2.2.2 v.a.word
  have un : ¬ v.a.made (v.a.essence p) := by
    intro m
    have g : v.a.made (v.a.essence v.a.word) := e.symm ▸ m
    exact z _ g (a _ g)
  exact r _ un ⟨_,e,a⟩

theorem prior_life (r : Plain.use v .report) (a : Plain.use v .bodily)
    (d : Plain.use v .afterThird) (u : Plain.use v .permanent) : breath v := by
  intro _
  obtain ⟨t,g,h,e⟩ := r
  exact Derive.forever (v.a.lives v.a.jesus) (a _ _ e)
    (fun j l => u _ (Nat.lt_of_lt_of_le g l)) _ (Nat.le_trans h d)

theorem prior_later (d : Plain.use v .afterThird) (u : Plain.use v .permanent) :
    undying v := by
  intro t l
  change v.a.died + 2 ≤ v.a.ascent at d
  exact u t (by omega)

theorem shift (s : Plain.accepts v spent) (k) (a : Plain.use v k) : useAt v k := by
  by_cases q : k = .revere
  · subst k
    exact prior_worship _ (s .via (by decide)) (s .selfBan (by decide)) a
  by_cases r : k = .report
  · subst k
    exact prior_life _ a (s .bodily (by decide)) (s .afterThird (by decide))
      (s .permanent (by decide))
  by_cases u : k = .permanent
  · subst k
    exact prior_later _ (s .afterThird (by decide)) a
  simpa only [useAt,q,r,u,↓reduceIte] using a

theorem cheaper (s : Plain.accepts v budget) : allows v menu := by
  have a : spent ⊆ budget := by
    simp only [spent,out,List.cons_subset,List.nil_subset,and_true,entry]
    decide
  exact fun k m => shift v (fun _ e => s _ (a e)) k (s k ((mem _).mp m).1)

theorem backward (h : allows v menu) (d : Plain.accepts v restore) :
    Plain.accepts v budget := by
  intro k m
  by_cases p : k ∈ restore
  · exact d k p
  have x : k ∉ out := fun e => p (by simp only [restore,spent,List.mem_cons]; exact .inr (.inr e))
  have a := h _ ((mem _).mpr ⟨m,x⟩)
  by_cases u : k = .revere
  · subst k
    exact fun p _ _ => worship v (enough v h .t01 (by decide)) a p
  have r : k ≠ .report := by rintro rfl; exact p (by decide)
  have b : k ≠ .permanent := by rintro rfl; exact p (by decide)
  simpa only [useAt,u,r,b,↓reduceIte] using a

theorem account : Plain.accepts v budget ↔ allows v menu ∧ Plain.accepts v restore := by
  have a : restore ⊆ budget := by
    simp only [restore,spent,out,List.cons_subset,List.nil_subset,and_true,entry]
    decide
  exact ⟨fun h => ⟨cheaper v h,fun _ m => h _ (a m)⟩,fun g => backward _ g.1 g.2⟩

def adequate (xs : List Key) := ∀ w, allows w xs → fragment w

theorem away (xs) (h : adequate xs) : budget ⊆ xs ++ spent := by
  apply Previous.lower
  intro w a
  exact h w (fun k m => shift w (fun _ e => a _ (List.mem_append.mpr (.inr e))) k
    (a _ (List.mem_append.mpr (.inl m))))

/-- He is alive and installed at 6, but no longer in office at 7. -/
abbrev brief : Setting := {model bright False with
  a := {scene bright False with
    livesAs := fun _ n t => n = true ∨ t = 5 ∨ t = 6
    throne := fun t => if t = 6 then some J else none
    judges := fun _ _ => False } }

theorem kept : Cert.Rest brief .permanent := by
  exact {
    permanent := .inl rfl
    trulyDead := .inr (by
      intro r _ h _ k
      change r = 3 at h
      subst r
      exact (by decide : ¬(false = true ∨ (3:Nat) = 5 ∨ (3:Nat) = 6)) k)
    bodily := .inr (fun _ _ h => .inr (.inl h.2))
    restDay := .inr (by exact (by decide : ¬(false = true ∨ (4:Nat) = 5 ∨ (4:Nat) = 6)))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    installation := .inr (fun _ e => by rw [e.1]; rfl)
    jurisdiction := .inr (fun _ h => by cases h)
    succession := .inr (by
      intro p t e l
      have a : t+1 = 5 ∨ t+1 = 6 := l.resolve_left Bool.false_ne_true
      have b : t ≠ 6 := by omega
      simp [brief,model,scene,b] at e) }

theorem last (xs) (h : adequate xs) : Key.permanent ∈ xs := by
  have a : ∀ i, i ≠ Key.permanent → Plain.use brief i := Plain.carryRest
    (by decide) kept (fun _ _ _ z => z.1) (fun _ _ _ _ => trivial)
  apply Classical.byContradiction
  intro no
  have w : allows brief xs := by
    intro k m
    have ne : k ≠ Key.permanent := by rintro rfl; exact no m
    by_cases q : k = .report
    · subst k
      exact fun _ => .inr (.inr rfl)
    by_cases r : k = .revere
    · subst k
      exact fun _ _ => trivial
    simpa only [useAt,ne,q,r,↓reduceIte] using a k ne
  exact (by decide : (none : Option Position) ≠ some J)
    (h _ w .t21 (by decide) 7 (by decide : 6 ≤ (7:Nat)))

theorem exact (xs) : adequate xs ↔ menu ⊆ xs := by
  constructor
  · intro h k m
    have o := (mem k).mp m
    rcases List.mem_append.mp (away xs h o.1) with present|paid
    · exact present
    rcases List.mem_cons.mp paid with rfl|e
    · exact last _ h
    · exact (o.2 e).elim
  · exact fun s w h => enough _ (fun _ m => h _ (s m))

theorem optimal :
    adequate menu ∧ ∀ xs, adequate xs → 90 ≤ xs.length ∧ (xs.length ≤ 90 → xs.Perm menu) := by
  refine ⟨enough,?_⟩
  intro xs h
  rw [← size.1]
  exact Canon.compare size.2 ((exact _).mp h)

end Basis.Short
