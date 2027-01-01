import Basis.AllCases

/-!
A direct question on a date stipulated independently of whether
the reported ascent occurred. This avoids the one vacuity in the
conditional breath item. When the ascent is acknowledged there is no
difference in the cost of the two readings.
-/
namespace Basis.Diagram
open Seven Post Fusion
set_option maxHeartbeats 5000000

variable (r : Bits) (a : Days) (x y z : Prop)

def awake (v : Setting) := v.a.lives v.a.jesus v.a.ascent
def dated (v : Setting) :=
  (Nine.up v ↔ a.u) ∧ (awake v ↔ a.b) ∧
  (Short.undying v ↔ a.d) ∧ (asks v .honor ↔ a.h) ∧
  (asks v .installation ↔ a.i) ∧ (asks v .succession ↔ a.k)

theorem same_cost (v : Setting) (u : Nine.up v) : awake v ↔ Short.breath v :=
  ⟨fun h _ => h,fun b => b u⟩

theorem agreement (v : Setting) (u : Nine.up v) : dated a v ↔ a.paints v := by
  simp only [dated,Days.paints,same_cost v u]

theorem drawing : dated a (a.draft x) := by
  refine ⟨a.rises x,?_,a.duration x,a.honor x,a.install x,a.keep x⟩
  change (a.draft x).a.lives Variant.J 3 ↔ _
  rw [a.lives]
  simp [Days.pulse]

theorem demand (v : Setting) (h : dated a v) (c : a.complete) : Nine.result v := by
  have u := h.1.mpr c.1.1
  exact (a.necessary v ((agreement _ v u).mp h)).2 c

theorem truth :
    (∃ w : World, dated a w.b.v ∧ result r x y z w) ↔
    (a.complete → x) ∧ consistent r x y z := by
  constructor
  · rintro ⟨w,t,m⟩
    refine ⟨?_,check _ _ _ _ m⟩
    intro d
    obtain ⟨n,e⟩ := demand _ _ t d
    apply m.2.1.mp
    exact ⟨n,fun j l => by simp [roll,name,e j l]⟩
  · rintro ⟨f,g⟩
    have u : Nine.result (a.draft x) ↔ x :=
      (a.eventual x).trans ⟨fun h => h.elim f id,Or.inr⟩
    exact ⟨_,drawing a x,realize _ _ _ _ _ (by decide : Variant.J ≠ Variant.F) u g⟩

def profile (song oath : Bool) (w : World) := dated a w.b.v ∧
    (link w .song ↔ song) ∧ (link w .oath ↔ oath)

theorem independent (s o : Bool) :
    (∃ w, profile a s o w ∧ (Casebook.title w .eighteen ↔ z)) ↔
    (a.complete → s = true → o = true → z) := by
  constructor
  · rintro ⟨w,⟨t,c,d⟩,h⟩ q u v
    obtain ⟨n,e⟩ := demand _ _ t q
    apply h.mp
    have eq : w.song = w.b.m .exalted := Eq.trans (c.mpr u) (d.mpr v)
    change holder w w.song
    rw [eq]
    exact ⟨n,fun j l => by simp [roll,name,e j l]⟩
  · intro h
    have g : consistent (reduced s o) (a.complete ∨ z) False z := by
      refine ⟨by cases o <;> simp [reduced,legal],?_,?_,?_⟩
      · simp [reduced,path2]
      · intro q
        simp [reduced,path18,crosses] at q
        exact ⟨Or.inr,fun k => k.elim (fun f => h f q.1 q.2) id⟩
      · simp [reduced,same]
    obtain ⟨w,b,d,_,_,e⟩ := (truth _ _ _ _ _).mpr ⟨Or.inl,g⟩
    exact ⟨w,⟨b,d .song,d .oath⟩,e⟩

theorem both_answers (s o : Bool) (m : ¬(a.complete ∧ s = true ∧ o = true)) :
    (∃ w, profile a s o w ∧ Casebook.title w .eighteen) ∧
    (∃ w, profile a s o w ∧ ¬Casebook.title w .eighteen) := by
  obtain ⟨w,h,c⟩ := (independent a True s o).mpr (fun _ _ _ => trivial)
  obtain ⟨u,i,j⟩ := (independent a False s o).mpr (fun p q r => m ⟨p,q,r⟩)
  exact ⟨⟨w,h,c.mpr trivial⟩,⟨u,i,j.mp⟩⟩

end Basis.Diagram
