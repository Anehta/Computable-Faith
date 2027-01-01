import Basis.Threefold

/-!
The same name and day are used in all three parts. No identification of
an earlier Hebrew person with a later Greek-speaking person is assumed.
The extra mission and dates show why the proofs have no converse.
-/
namespace Basis.Threefold
open Seven Fusion Post Diagram
noncomputable section
open Classical
set_option maxRecDepth 5000
set_option maxHeartbeats 5900000

variable (a : Days) (s o : Bool) (b : Five) (m p k : Prop)

def serving (t : Nat) := (b.entry = true ∧ t = 3) ∨
    (4 ≤ t ∧ uninterrupted a b) ∨ (t = 7 ∧ ¬b.keep = true) ∨ (9 ≤ t ∧ p)

abbrev draft : Record where
  world := sceneOf (reduced s o) False (enthroned a s o ∨ k) (a.draft k)
  Service := Bool
  mission := true
  empowered _ f := (f = true ∧ b.power = true) ∨ (f = false ∧ m)
  mandated _ f := (f = true ∧ b.order = true) ∨ (f = false ∧ m)
  delivered _ f := (f = true ∧ b.sent = true) ∨ (f = false ∧ m)
  priest _ := serving a b p

theorem register : profile a s o (draft a s o b m p k).world ∧
    (king (draft a s o b m p k) (jesus (draft a s o b m p k)) ↔ enthroned a s o ∨ k) := by
  have q : consistent (reduced s o) (a.complete ∨ k) False (enthroned a s o ∨ k) := by
    refine ⟨by cases o <;> simp [reduced,legal],?_,?_,?_⟩
    · simp [reduced,path2]
    · intro j
      simp [reduced,path18,crosses] at j
      exact ⟨fun e => e.imp_left And.left,fun e => e.imp_left (fun x => ⟨x,j⟩)⟩
    · simp [reduced,same]
  obtain ⟨l,_,_,u⟩ := realize _ _ _ _ _ (by decide : Variant.J ≠ Variant.F) (a.eventual k) q
  exact ⟨⟨drawing _ _,l .song,l .oath⟩,u⟩

theorem message :
    voice (draft a s o b m p k) (jesus (draft a s o b m p k)) ↔ preaching b ∨ m := by
  constructor
  · rintro ⟨u,x,y,z⟩
    cases u
    · exact .inr (x.resolve_left (fun h => Bool.false_ne_true h.1)).2
    · exact .inl ⟨(x.resolve_right (fun h => Bool.false_ne_true h.1.symm)).2,
        (y.resolve_right (fun h => Bool.false_ne_true h.1.symm)).2,
        (z.resolve_right (fun h => Bool.false_ne_true h.1.symm)).2⟩
  · rintro (⟨x,y,z⟩|g)
    · exact ⟨true,.inl ⟨rfl,x⟩,.inl ⟨rfl,y⟩,.inl ⟨rfl,z⟩⟩
    · exact ⟨false,.inr ⟨rfl,g⟩,.inr ⟨rfl,g⟩,.inr ⟨rfl,g⟩⟩

theorem continuous : stays (draft a s o b m p k) ↔ b.keep := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    have f : serving a b p 8 := h 7 (by decide : (3:Nat) ≤ 7)
      (.inr (.inr (.inl ⟨rfl,no⟩))) ((a.lives k 8).mpr (.inr (.inr (.inr (by decide)))))
    simp [serving,uninterrupted,no] at f
  · intro r t _ u l
    change serving a b p t at u
    change serving a b p (t+1)
    rcases u with ⟨i,rfl⟩|⟨j,z⟩|⟨_,n⟩|⟨j,g⟩
    · have e : a.b = true ∧ a.d = true :=
        by simpa [Days.pulse] using (a.lives k 4).mp l
      exact .inr (.inl ⟨by decide,e.1,e.2,i,r⟩)
    · exact .inr (.inl ⟨by omega,z⟩)
    · exact (n r).elim
    · exact .inr (.inr (.inr ⟨by omega,g⟩))

theorem picture : five (draft a s o b m p k) b := by
  refine ⟨?_,?_,?_,?_,(continuous _ _ _ _ _ _ _)⟩
  · simp [draft]
  · simp [draft]
  · simp [draft]
  · change serving a b p 3 ↔ _
    simp [serving]

theorem continuing :
    office (draft a s o b m p k) (jesus (draft a s o b m p k)) ↔ uninterrupted a b ∨ p := by
  constructor
  · rintro ⟨t,h⟩
    have u : serving a b p (t+9) := h _ (Nat.le_add_right t 9)
    rcases u with ⟨_,j⟩|⟨_,z⟩|⟨j,_⟩|⟨_,e⟩
    · omega
    · exact .inl z
    · omega
    · exact .inr e
  · rintro (z|e)
    · exact ⟨4,fun _ u => .inr (.inl ⟨u,z⟩)⟩
    · exact ⟨9,fun _ u => .inr (.inr (.inr ⟨u,e⟩))⟩

theorem tuple :
    (∃ w, depicted w a s o b ∧ (voice w (jesus w) ↔ m) ∧ (office w (jesus w) ↔ p) ∧
      (king w (jesus w) ↔ k)) ↔
    (preaching b → m) ∧ (uninterrupted a b → p) ∧ (enthroned a s o → k) := by
  constructor
  · rintro ⟨w,⟨d,f⟩,g,h,l⟩
    exact ⟨fun u => g.mp (by_word _ _ f u),fun u => h.mp ⟨_,by_life _ _ _ f d.1 u⟩,
      fun u => l.mp (by_office _ _ _ _ d u)⟩
  · rintro ⟨i,j,l⟩
    have q := register a s o b m p k
    exact ⟨draft a s o b m p k,⟨q.1,picture _ _ _ _ _ _ _⟩,
      (message _ _ _ _ _ _ _).trans ⟨fun h => h.elim i id,Or.inr⟩,
      (continuing _ _ _ _ _ _ _).trans ⟨fun h => h.elim j id,Or.inr⟩,
      q.2.trans ⟨fun h => h.elim l id,Or.inr⟩⟩

theorem possibilities (answer : Prop) :
    (∃ w, depicted w a s o b ∧ (found w ↔ answer)) ↔ (all a s o b → answer) := by
  constructor
  · rintro ⟨w,d,c⟩ q
    exact c.mp (sufficient _ _ _ _ _ d q)
  · intro h
    obtain ⟨w,d,y,z,r⟩ := (tuple a s o b (preaching b ∨ answer)
      (uninterrupted a b ∨ answer) (enthroned a s o ∨ answer)).mpr ⟨Or.inl,Or.inl,Or.inl⟩
    refine ⟨w,d,?_,fun t => ⟨y.mpr (.inr t),z.mpr (.inr t),r.mpr (.inr t)⟩⟩
    intro g
    by_cases t : answer
    · exact t
    exact h ⟨(y.mp g.1).resolve_right t,(z.mp g.2.1).resolve_right t,
      (r.mp g.2.2).resolve_right t⟩

end
end Basis.Threefold
