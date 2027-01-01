import Eidos.Bearer

namespace Eidos.Conjunction
open Bearer
universe u v
variable {X : Type u} {W : Type v} {V : W → X → Prop}

def Small (V : W → X → Prop) (w : W) := ∃ l : List X, ∀ x, V w x → x ∈ l

theorem finite_list (fill : Filled V) (both : Joint V)
    (l : List (X → Prop)) (yes : ∀ p, p ∈ l → Unavoidable V p) :
    Unavoidable V (fun x => ∀ p, p ∈ l → p x) := by
  induction l with
  | nil =>
    intro w
    obtain ⟨x,h⟩ := fill w
    exact ⟨x,h,by simp⟩
  | cons p l ih =>
    have a := yes p (by simp)
    have b := ih fun q h => yes q (by simp [h])
    intro w
    obtain ⟨x,h,r,s⟩ := both _ _ a b w
    refine ⟨x,h,?_⟩
    intro q t
    rcases List.mem_cons.mp t with eq|i
    · exact eq.symm ▸ r
    · exact s _ i

theorem finite_scene (fill : Filled V) (both : Joint V) (w : W)
    (small : Small V w) : ∃ x, V w x ∧ Bears V x := by
  classical
  obtain ⟨l,cov⟩ := small
  apply Classical.byContradiction
  intro never
  let q (x y : X) := V w x → y ≠ x
  have u (x : X) : Unavoidable V (q x) := by
    by_cases a : V w x
    · have h : Unavoidable V (fun y => y ≠ x) :=
        Classical.byContradiction fun no => never
          ⟨x,a,(characterization fill x).mpr ((excludes fill).mp no)⟩
      intro z
      obtain ⟨y,b,d⟩ := h z
      exact ⟨y,b,fun _ => d⟩
    · intro z
      obtain ⟨y,b⟩ := fill z
      exact ⟨y,b,fun c => False.elim (a c)⟩
  have each (p) (h : p ∈ l.map q) : Unavoidable V p := by
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp h
    exact u x
  obtain ⟨x,h,r⟩ := finite_list fill both (l.map q) each w
  exact r _ (List.mem_map.mpr ⟨x,cov _ h,rfl⟩) h rfl

theorem finite_equivalence (fill : Filled V) (small : ∀ w, Small V w) :
    Joint V ↔ Complete V := by
  constructor
  · intro h
    apply (interchange fill).mpr
    intro w
    obtain ⟨x,a,b⟩ := finite_scene fill h w (small w)
    exact ⟨x,a,(characterization fill _).mp b⟩
  · exact conjunction

def Large (p : Nat → Prop) := ∀ b, ∃ n, b ≤ n ∧ p n
abbrev Scene := {p : Nat → Prop // Large p}
def openWorld (w : Scene) (n : Nat) := w.val n

theorem filled : Filled openWorld := by
  intro w
  obtain ⟨x,_,p⟩ := w.property 0
  exact ⟨x,p⟩

theorem eventually (p : Nat → Prop) :
    Unavoidable openWorld p ↔ ∃ b, ∀ n, b ≤ n → p n := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    have big : Large (fun n => ¬ p n) := by
      intro b
      apply Classical.byContradiction
      intro a
      exact no ⟨b,fun n l => Classical.byContradiction fun k => a ⟨n,l,k⟩⟩
    obtain ⟨x,d,r⟩ := h ⟨_,big⟩
    exact d r
  · rintro ⟨b,h⟩ w
    obtain ⟨x,le,v⟩ := w.property b
    exact ⟨x,v,h x le⟩

theorem jointly : Joint openWorld := by
  intro p q u v
  obtain ⟨a,ha⟩ := (eventually p).mp u
  obtain ⟨b,hb⟩ := (eventually q).mp v
  exact (eventually _).mpr ⟨a+b,fun n h => ⟨ha n (by omega),hb n (by omega)⟩⟩

theorem none_all (x) : ¬ Bears openWorld x := by
  intro h
  have p : Unavoidable openWorld (fun n => x < n) :=
    (eventually _).mpr ⟨x+1,fun n a => a⟩
  exact Nat.lt_irrefl _ (h _ p)

theorem finite_only : Joint openWorld ∧ ¬ Complete openWorld := by
  have w : Scene := ⟨fun _ => True,fun b => ⟨b,Nat.le_refl b,trivial⟩⟩
  refine ⟨jointly,fun h => ?_⟩
  obtain ⟨x,_,b⟩ := h (Unavoidable openWorld) (fun _ u => u) w
  exact none_all x b

end Eidos.Conjunction
