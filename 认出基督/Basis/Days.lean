import Basis.Registrar

/-!
Realize every exact combination of the six calendar inputs and the
eventual holder answer. The one vacuity is reported explicitly. -/
namespace Basis.Diagram
open Variant
noncomputable section
open Classical
set_option maxHeartbeats 5000000

structure Days where
  u : Bool
  b : Bool
  d : Bool
  h : Bool
  i : Bool
  k : Bool
  deriving Repr, DecidableEq

namespace Days
variable (a : Days)

def paints (v : Setting) :=
  (Nine.up v ↔ a.u) ∧ (Short.breath v ↔ a.b) ∧
  (Short.undying v ↔ a.d) ∧ (asks v .honor ↔ a.h) ∧
  (asks v .installation ↔ a.i) ∧ (asks v .succession ↔ a.k)
def possible := a.u = true ∨ a.b = true
def initial := a.u = true ∧ a.h = true ∧ a.i = true
def complete := initial a ∧ a.b = true ∧ a.d = true ∧ a.k = true
def pulse (t : Nat) :=
  (t = 3 ∧ a.b = true) ∨ (3 < t ∧ a.b = true ∧ a.d = true) ∨
  (t = 5 ∧ ¬a.d = true) ∨ 7 ≤ t

variable (x : Prop)
def seats (t : Nat) :=
  (initial a ∧ t = 3) ∨ (4 ≤ t ∧ complete a) ∨ (7 ≤ t ∧ x)
def chair (t : Nat) : Option Position :=
  if t = 0 ∧ ¬a.k = true then some F else if seats a x t then some J else none

abbrev draft : Setting := {model bright False with
  a := {scene bright False with
    ascent := 3
    died := 1
    ascends := fun p _ => (p = J ∧ a.u = true) ∨ (p = F ∧ ¬a.h = true)
    seat := fun p _ => (p = J ∧ a.u = true ∧ a.h = true) ∨ (p = S ∧ ¬a.i = true)
    throne := chair a x
    livesAs := fun p n t => n = true ∨ (p = J ∧ pulse a t) ∨ (p = F ∧ t = 1) } }

theorem lives (t) : (draft a x).a.lives J t ↔ pulse a t := by
  simp [Canon.Free.Data.lives,draft,model,scene,J,F]

theorem rises : Nine.up (draft a x) ↔ a.u := by
  simp [Nine.up,draft,model,scene,J,F]

theorem alive (ok : possible a) : Short.breath (draft a x) ↔ a.b := by
  change (Nine.up (draft a x) → (draft a x).a.lives J 3) ↔ _
  rw [rises,lives]
  have r : pulse a 3 ↔ a.b := by simp [pulse]
  rw [r]
  exact ⟨fun f => ok.elim f id,fun g _ => g⟩

theorem duration : Short.undying (draft a x) ↔ a.d := by
  constructor
  · intro q
    apply Classical.byContradiction
    intro n
    have l := (lives a x 6).mp (q 5 (by decide : 3 ≤ (5:Nat))
      ((lives a x 5).mpr (.inr (.inr (.inl ⟨rfl,n⟩)))))
    simp [pulse,n] at l
  · intro d t _ h
    have e := (lives a x t).mp h
    apply (lives _ _ _).mpr
    rcases e with ⟨rfl,b⟩|⟨l,b,_⟩|⟨_,n⟩|l
    · exact .inr (.inl ⟨by decide,b,d⟩)
    · exact .inr (.inl ⟨by omega,b,d⟩)
    · exact (n d).elim
    · exact .inr (.inr (.inr (by omega)))

theorem honor : asks (draft a x) .honor ↔ a.h := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    have e := g F (.inr ⟨rfl,n⟩)
    exact e.elim (fun h => (by decide : F ≠ J) h.1) (fun h => (by decide : F ≠ S) h.1)
  · intro h p e
    exact e.elim (fun g => .inl ⟨g.1,g.2,h⟩) (fun g => (g.2 h).elim)

theorem install : asks (draft a x) .installation ↔ a.i := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    have e : chair a x 3 = some S := g S (.inr ⟨rfl,n⟩)
    by_cases f : seats a x 3 <;> simp [chair,f,J,S] at e
  · rintro i p (⟨rfl,u,h⟩|⟨_,n⟩)
    · have p : seats a x 3 := .inl ⟨⟨u,h,i⟩,rfl⟩
      change chair a x 3 = some J
      simp [chair,p]
    · exact (n i).elim

theorem keep : asks (draft a x) .succession ↔ a.k := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    have e : chair a x 0 = some F := by simp [chair,n]
    have b : chair a x 1 = some F := g _ _ e (.inr (.inr ⟨rfl,rfl⟩))
    simp [chair,seats] at b
  · intro k p t prior life
    change chair a x t = some p at prior
    change chair a x (t+1) = some p
    have q : seats a x t ∧ J = p := by
      by_cases z : seats a x t
      · exact ⟨z,by simpa [chair,k,z] using prior⟩
      · simp [chair,k,z] at prior
    obtain ⟨e,rfl⟩ := q
    have next : seats a x (t+1) := by
      rcases e with ⟨g,rfl⟩|⟨l,g⟩|⟨l,g⟩
      · have f : a.b = true ∧ a.d = true := by
          simpa [pulse] using (lives a x 4).mp life
        exact .inr (.inl ⟨by decide,g,f.1,f.2,k⟩)
      · exact .inr (.inl ⟨by omega,g⟩)
      · exact .inr (.inr ⟨by omega,g⟩)
    simp [chair,k,next]

theorem marked (g : possible a) : paints a (draft a x) :=
  ⟨rises a x,alive a x g,duration a x,honor a x,install a x,keep a x⟩

theorem eventual : Nine.result (draft a x) ↔ complete a ∨ x := by
  constructor
  · rintro ⟨n,h⟩
    have k : chair a x (n+7) = some J := h _ (Nat.le_add_right n 7)
    have g : seats a x (n+7) := by
      apply Classical.byContradiction
      intro c
      simp [chair,c] at k
    rcases g with ⟨_,e⟩|⟨_,l⟩|⟨_,l⟩
    · omega
    · exact .inl l
    · exact .inr l
  · intro h
    refine ⟨7,?_⟩
    intro t l
    have m : seats a x t := h.elim (fun b => .inr (.inl ⟨by omega,b⟩))
      (fun g => .inr (.inr ⟨l,g⟩))
    change chair a x t = some J
    simp [chair,m,show t ≠ 0 by omega]

theorem necessary (v) (h : paints a v) : possible a ∧ (complete a → Nine.result v) := by
  constructor
  · by_cases q : a.u = true
    · exact .inl q
    · exact .inr (h.2.1.mp (fun o => (q (h.1.mp o)).elim))
  · rintro ⟨⟨u,j,i⟩,b,d,k⟩
    refine ⟨_,Nine.history v (h.1.mpr u) ?_⟩
    intro w l
    simp only [Nine.life,List.mem_cons,List.not_mem_nil,or_false] at l
    rcases l with rfl|rfl|rfl|rfl|rfl
    · exact h.2.1.mpr b
    · exact h.2.2.1.mpr d
    · exact h.2.2.2.1.mpr j
    · exact h.2.2.2.2.1.mpr i
    · exact h.2.2.2.2.2.mpr k

end Days

end
end Basis.Diagram
