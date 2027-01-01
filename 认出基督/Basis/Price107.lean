import Basis.Plain

namespace Basis.Plain
open Variant Cert
set_option maxHeartbeats 4800000
set_option maxRecDepth 4096

theorem carryRest {v : Setting} {k : Key} (a : active k = true)
    (r : Rest v k) (basic : Key.bare ≠ k → Source.basic v)
    (honor : Key.revere ≠ k → Source.esteem v) :
    ∀ j, j ≠ k → use v j := by
  intro j ne
  have h : Weaker.use v j := by
    apply Weaker.cheaper
    intro i m
    apply remaining r
    intro e
    subst i
    rcases Weaker.inside j k m with t|t
    · exact ne t.symm
    · exact Bool.noConfusion ((original a).symm.trans t.1)
  by_cases m : j = .meet
  · subst j
    exact Source.restrict v h
  by_cases b : j = .bare
  · subst j
    exact basic ne
  by_cases p : j = .revere
  · subst j
    exact honor ne
  by_cases q : j = .keepBody
  · subst j
    exact fun i l e _ y => (show asks v .keepBody from h) i l e y
  simpa only [use,m,b,p,q,↓reduceIte] using h

abbrev selfMade : Setting := { model bright False with
  a := { scene bright False with made := fun _ => True, through := fun _ _ => True } }

theorem selfRest : Rest selfMade .selfBan := by
  exact {
    selfBan := .inl rfl
    via := .inr (fun _ _ => trivial)
    jointWork := .inr (fun _ _ _ _ => trivial)
    bare := .inr (fun _ _ n => (n trivial).elim)
    seen := .inr ⟨1,rfl,trivial⟩
    unseen := .inr ⟨2,by decide,trivial⟩
    revere := .inr (fun _ _ _ => trivial) }

theorem absent : Rest w_via .via := by
  exact {
    via := Or.inl rfl
    jointWork := Or.inr fun _ _ _ a => a
    selfBan := Or.inr fun _ _ h => h
    revere := Or.inr fun _ _ _ => trivial }

def loses (k : Key) (i : Canon.Free.Item) :=
  ∃ v : Setting, ¬v.a.goal i ∧ ∀ j, j ≠ k → use v j

theorem key_one : loses .via .t10 :=
  ⟨w_via,fun h => h 1 (by decide : (1:Nat) ≠ 0),
    carryRest (by decide) absent (fun _ _ _ y => y.1) (fun _ _ _ _ => trivial)⟩

theorem key_three : loses .selfBan .t09 :=
  ⟨selfMade,fun h => h.2 trivial,carryRest (by decide) selfRest
    (fun _ _ _ y => y.1) (fun _ _ _ _ => trivial)⟩

theorem carry {k : Key} {i : Canon.Free.Item} (a : active k = true) (no : Lose k i)
    (v : Key.via ≠ k) (s : Key.selfBan ≠ k) : loses k i := by
  obtain ⟨w,t,b⟩ := no
  have works : Key.jointWork ≠ k := by
    rintro rfl
    contradiction
  have through := remaining t .via v
  have all := remaining t .jointWork works
  refine ⟨w,b,carryRest a t (fun h => Source.fundamental _
    (remaining t _ h) through all (remaining t _ s)) ?_⟩
  intro ne p un _
  exact remaining t .revere ne _ un (fun x m => all p x m (through x m))

theorem negative (k : Key) (a : active k = true) :
    ∃ v, ¬v.a.Full ∧ ∀ j, j ≠ k → use v j := by
  have result : ∃ i, loses k i := by
    by_cases m : Key.via = k
    · subst k
      exact ⟨_,key_one⟩
    by_cases p : Key.selfBan = k
    · subst k
      exact ⟨_,key_three⟩
    obtain ⟨i,r⟩ := Saving.indispensable k (Weaker.live (original a))
    exact ⟨i,carry a r m p⟩
  obtain ⟨i,w,no,r⟩ := result
  exact ⟨w,fun f => no (f i),r⟩

def enough (xs : List Key) := ∀ v, accepts v xs → v.a.Full

theorem exact (xs : List Key) : enough xs ↔ plan ⊆ xs := by
  constructor
  · intro h k m
    obtain ⟨v,no,w⟩ := negative k ((mem _).mp m)
    apply Classical.byContradiction
    intro missing
    exact no (h v (fun j n => w j (fun e => missing (e ▸ n))))
  · exact fun inc v h => ready v (fun i m => h i (inc ((mem i).mpr m)))

theorem optimum : enough plan ∧ plan.length = 107 ∧
    (∀ xs, enough xs → 107 ≤ xs.length ∧ (xs.length ≤ 107 → xs.Perm plan)) := by
  refine ⟨(exact plan).mpr (fun _ m => m),bill,?_⟩
  intro xs h
  rw [← bill]
  exact Canon.compare once ((exact xs).mp h)

end Basis.Plain
