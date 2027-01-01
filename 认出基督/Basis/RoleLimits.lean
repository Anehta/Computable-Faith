import Basis.Price101

/-! The price of the individuation rule. Keep the vocabulary independent
of the names for the Holy Spirit and for the helper. -/
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

variable (v : Setting)

def pool (b : Prop) := ∀ p q, p ≠ v.a.father → q ≠ v.a.father →
  (v.a.begotten p ↔ b) → (v.a.begotten q ↔ b) → p = q

def bound := ∀ p, p = v.a.father ∨ p = v.a.jesus ∨ p = v.a.spirit

theorem twoTests (h : v.a.goal .t01) : separates v ↔ pool v True ∧ pool v False := by
  obtain ⟨x,g,_⟩ := h
  constructor
  · intro s
    have t (b) : pool v b := fun p q a d i j =>
      s p q ((g.2.2.2 _).trans (g.2.2.2 _).symm) (iff_of_false a d) (i.trans j.symm)
    exact ⟨t _,t _⟩
  rintro ⟨i,j⟩ p q _ e f
  by_cases u : p = v.a.father
  · exact u.trans (e.mp u).symm
  by_cases w : v.a.begotten p
  · exact i _ _ u (mt e.mpr u) (iff_true_intro w) (iff_true_intro (f.mp w))
  exact j _ _ u (mt e.mpr u) (iff_false_intro w) (iff_false_intro (mt f.mpr w))

theorem family (f : asks v .notBorn) : pool v True ↔ asks v .onlySon := by
  have d (p) (g : v.a.begotten p) : p ≠ v.a.father := fun h => f (h ▸ g)
  exact ⟨fun i p q a b => i p q (d _ a) (d _ b) (iff_true_intro a) (iff_true_intro b),
    fun h p q _ _ a b => h p q (a.mpr trivial) (b.mpr trivial)⟩

theorem otherLimit (j : v.a.goal .t05) (f : v.a.father ≠ v.a.spirit)
    (s : v.a.jesus ≠ v.a.spirit) : pool v False ↔ bound v := by
  constructor
  · intro h p
    by_cases a : p = v.a.father
    · exact .inl a
    by_cases b : v.a.begotten p
    · exact .inr (.inl (j.2.2 p b))
    exact .inr (.inr (h p _ a (Ne.symm f) (iff_false_intro b)
      (iff_false_intro (fun k => s (j.2.2 _ k).symm))))
  · intro h p q f1 f2 a b
    have z (r) (t : r ≠ v.a.father) (g : v.a.begotten r ↔ False) : r = v.a.spirit := by
      rcases h r with w|w|w
      · exact (t w).elim
      · exact (g.mp (w.symm ▸ j.2.1)).elim
      · exact w
    exact (z _ f1 a).trans (z _ f2 b).symm

theorem hidden (h : v.a.goal .t01) (j : v.a.goal .t05) (f : v.a.father ≠ v.a.spirit)
    (s : v.a.jesus ≠ v.a.spirit) : separates v ↔ bound v := by
  rw [twoTests v h,otherLimit v j f s]
  have already : pool v True := fun _ _ _ _ a b =>
    (j.2.2 _ (a.mpr trivial)).trans (j.2.2 _ (b.mpr trivial)).symm
  exact ⟨And.right,fun w => ⟨already,w⟩⟩

theorem full (g : v.a.Full) : separates v :=
  (hidden v (g .t01) (g .t05) (g .t08).1.2.1 (g .t08).1.2.2).mpr (g .t08).2.1

theorem holder (p) (m : v.a.origin v.a.father p) (n : v.a.mission v.a.jesus p)
    (s : v.a.goal .t24) : p = v.a.spirit := by
  obtain ⟨x,_,u⟩ := s.2.2.2
  exact (u p ⟨m,n⟩).trans (u _ ⟨s.2.1,s.2.2.1⟩).symm

theorem partialUse (e : v.a.goal .t08) (a : check v .notOwnSource)
    (b : check v .notOwnSender) (x) (o : v.a.origin v.a.father x)
    (m : v.a.mission v.a.jesus x) : x = v.a.spirit := by
  rcases e.2.1 x with d|d|d
  · exact (a (d ▸ o)).elim
  · exact (b (d ▸ m)).elim
  · exact d

end Basis.Role
