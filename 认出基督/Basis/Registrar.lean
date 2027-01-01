import Basis.Diagram

/-! Truth values of the two recognition claims for a completely specified
set of seven links. Allow a person to hold two offices. We even allow another
universal judge, keeping the previous H3 true while testing H4 separately. -/
namespace Basis.Diagram
open Seven Fusion Post Chain
noncomputable section
open Classical
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

variable (r : Bits) (x y z : Prop)
def consistent := legal r ∧ (path2 r → (y ↔ x)) ∧ (path18 r → (z ↔ x)) ∧ (same r → (y ↔ z))

def holder (w : World) (t : w.b.R) := finalHolder (roll w.b) t (name w.b)
def result (w : World) := draws r w ∧ (holder w (w.b.m .exalted) ↔ x) ∧
    (thesis w.b ↔ y) ∧ (thesis (other w) ↔ z)

theorem check {w} (h : result r x y z w) : consistent r x y z := by
  obtain ⟨d,l,f,g⟩ := h
  change holder w (w.b.m .anointed) ↔ y at f
  change holder w w.song ↔ z at g
  obtain ⟨a,b,c⟩ := paths r w d
  exact ⟨must _ _ d,fun p => f.symm.trans (by rw [a p]; exact l),
    fun p => g.symm.trans (by rw [b p]; exact l),fun p => f.symm.trans (by rw [c p]; exact g)⟩

def assign (t : Nat) := (t = poem2 r ∧ y) ∨ (t = poem18 r ∧ z)
def sceneOf (v : Setting) : World where
  b := {
    v := v
    R := Nat
    m := chart r
    X := Option v.a.P
    person := some
    candidate := some v.a.jesus
    other := fun t _ => some (some (if assign r y z t then v.a.jesus else v.a.father))
    authority := fun _ _ => True
    reply := fun _ => False }
  song := poem18 r
  david := house r

variable (v : Setting)

theorem realizes (m : legal r) : draws r (sceneOf r y z v) := by
  obtain ⟨k,a,b,c,h,o,s,_⟩ := codes r m
  intro j
  cases j with
  | old i =>
    cases i with
    | king => exact k
    | office => exact a
    | speaker => exact b
    | seat => exact c
  | house => exact h
  | oath => exact o
  | song => exact s

theorem center : holder (sceneOf r y z v) (endSeat r) ↔ Nine.result v := by
  change Warrant.tenure (roll _ _) _ ↔ _
  unfold Nine.result Warrant.tenure
  simp [roll,sceneOf,name,chart]

theorem side (ne : v.a.jesus ≠ v.a.father) (t : Nat) (m : t ≠ endSeat r) :
    holder (sceneOf r y z v) t ↔ assign r y z t := by
  constructor
  · rintro ⟨n,f⟩
    have a := f n (Nat.le_refl n)
    apply Classical.byContradiction
    intro nope
    simp [roll,name,sceneOf,chart,m,nope,Ne.symm ne] at a
  · intro h
    exact ⟨0,fun t _ => by simp [roll,name,sceneOf,chart,m,h]⟩

theorem realize (ne : v.a.jesus ≠ v.a.father) (u : Nine.result v ↔ x)
    (g : consistent r x y z) : result r x y z (sceneOf r y z v) := by
  obtain ⟨m,a,b,c⟩ := g
  obtain ⟨_,_,_,_,_,_,_,i,j,k⟩ := codes r m
  have mid := (center r y z v).trans u
  refine ⟨realizes _ _ _ _ m,mid,?_,?_⟩
  · change holder (sceneOf r y z v) (poem2 r) ↔ y
    by_cases e : poem2 r = endSeat r
    · rw [e,mid]
      exact (a (i.mp e)).symm
    rw [side _ _ _ _ ne _ e]
    exact ⟨fun h => h.elim And.right (fun q => (c (k.mp q.1)).mpr q.2),fun p => .inl ⟨rfl,p⟩⟩
  · change holder (sceneOf r y z v) (poem18 r) ↔ z
    by_cases e : poem18 r = endSeat r
    · rw [e,mid]
      exact (b (j.mp e)).symm
    rw [side _ _ _ _ ne _ e]
    exact ⟨fun h => h.elim (fun q => (c (k.mp q.1.symm)).mp q.2) And.right,fun p => .inr ⟨rfl,p⟩⟩

abbrev full := sceneOf r y z (Variant.model Variant.bright True)
theorem ready : background (full r y z).b :=
  ⟨fun k _ => Price113.already _ (Test.witness True) k,fun _ _ _ _ => trivial⟩

theorem still : oldH3 (full r y z).b ∧ ¬oldH4 (full r y z).b := by
  refine ⟨?_,Join.no_sole True⟩
  by_cases e : poem2 r = endSeat r
  · apply Join.old_H3_follows
    exact (Post.fixed _ (ready r y z)).mpr e _
  let q := if assign r y z (poem2 r) then Variant.J else Variant.F
  refine ⟨q,⟨0,?_⟩,?_⟩
  · intro t _
    change roll (full r y z).b (poem2 r) t = some (some q)
    simp [roll,full,sceneOf,chart,e,q,Variant.model,Variant.scene]
  · intro _ _
    unfold q
    split
    · exact .inl ⟨rfl,rfl⟩
    · exact .inr ⟨rfl,trivial⟩

theorem possible :
    (∃ w, background w.b ∧ Service.sacred w.b ∧ oldH3 w.b ∧ ¬oldH4 w.b ∧
        draws r w ∧ (goal w.b ↔ y) ∧ (goal (other w) ↔ z)) ↔ consistent r True y z := by
  constructor
  · rintro ⟨w,b,_,_,_,d,a,c⟩
    exact check _ _ _ _ (w := w) ⟨d,iff_true_intro (crown _ b),
      (reduce w.b b).symm.trans a,(reduce (other w) b).symm.trans c⟩
  · intro h
    have a : Nine.result (Variant.model Variant.bright True) := ⟨_,
      Plain.ready _ (ready r y z).1 .t21⟩
    obtain ⟨d,_,g,m⟩ := realize r _ _ _ _ (by decide : Variant.J ≠ Variant.F)
      (iff_true_intro a) h
    have b := ready r y z
    exact ⟨full r y z,b,fun _ _ _ _ => trivial,(still r y z).1,(still r y z).2,
      d,(reduce _ b).trans g,(reduce (other (full r y z)) b).trans m⟩

end
end Basis.Diagram
