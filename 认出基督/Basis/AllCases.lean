import Basis.Days

namespace Basis.Diagram
open Seven Fusion Post
variable (r : Bits) (a : Days) (x y z : Prop)

/-- Six dated conditions, seven agreements, and three terminal questions.
The necessary conditions do not assume an injective projection of persons.
The sufficiency construction nevertheless provides one. -/
theorem all_cases :
    (∃ w : World, a.paints w.b.v ∧ result r x y z w) ↔
    a.possible ∧ (a.complete → x) ∧ consistent r x y z := by
  constructor
  · rintro ⟨w,t,m⟩
    obtain ⟨f,h⟩ := a.necessary _ t
    refine ⟨f,?_,check _ _ _ _ m⟩
    intro d
    obtain ⟨n,e⟩ := h d
    apply m.2.1.mp
    exact ⟨n,fun j l => by simp [roll,name,e j l]⟩
  · rintro ⟨t,f,g⟩
    have u : Nine.result (a.draft x) ↔ x :=
      (a.eventual x).trans ⟨fun h => h.elim f id,Or.inr⟩
    exact ⟨_,a.marked x t,realize _ _ _ _ _ (by decide : Variant.J ≠ Variant.F) u g⟩

def reduced (song oath : Bool) : Bits :=
  ⟨false,false,false,false,false,oath,song⟩

def portrait (song oath : Bool) (w : World) := a.paints w.b.v ∧
    (link w .song ↔ song) ∧ (link w .oath ↔ oath)

theorem eight (s o : Bool) :
    (∃ w, portrait a s o w ∧ (Casebook.title w .eighteen ↔ z)) ↔
    a.possible ∧ (a.complete → s = true → o = true → z) := by
  constructor
  · rintro ⟨w,⟨t,c,d⟩,h⟩
    obtain ⟨p,k⟩ := a.necessary _ t
    refine ⟨p,?_⟩
    intro q u v
    obtain ⟨n,e⟩ := k q
    apply h.mp
    have eq : w.song = w.b.m .exalted := Eq.trans (c.mpr u) (d.mpr v)
    change holder w w.song
    rw [eq]
    exact ⟨n,fun j l => by simp [roll,name,e j l]⟩
  · rintro ⟨t,h⟩
    have g : consistent (reduced s o) (a.complete ∨ z) False z := by
      refine ⟨by cases o <;> simp [reduced,legal],?_,?_,?_⟩
      · simp [reduced,path2]
      · intro q
        simp [reduced,path18,crosses] at q
        exact ⟨Or.inr,fun k => k.elim (fun f => h f q.1 q.2) id⟩
      · simp [reduced,same]
    obtain ⟨w,b,d,_,_,e⟩ := (all_cases _ _ _ _ _).mpr ⟨t,Or.inl,g⟩
    exact ⟨w,⟨b,d .song,d .oath⟩,e⟩

theorem freedom (s o : Bool) (p : a.possible)
    (incomplete : ¬(a.complete ∧ s = true ∧ o = true)) :
    ∃ w, portrait a s o w ∧ (Casebook.title w .eighteen ↔ z) :=
  (eight a z s o).mpr ⟨p,fun t f g => (incomplete ⟨t,f,g⟩).elim⟩

theorem necessary (s o : Bool) (p : a.possible) :
    (∀ w, portrait a s o w → Casebook.title w .eighteen) ↔
      a.complete ∧ s = true ∧ o = true := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    obtain ⟨w,f,n⟩ := freedom a False s o p no
    exact n.mp (h w f)
  · rintro ⟨t,u,v⟩ w g
    exact ((eight a (Casebook.title w .eighteen) s o).mp ⟨w,g,Iff.rfl⟩).2 t u v

end Basis.Diagram
