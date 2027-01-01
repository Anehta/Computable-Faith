import Basis.SonGoals

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

def ten := extras.erase .embodied

theorem index : ten.length = 10 ∧ ten ⊆ Rooted.extras ∧
    (∀ k ∈ ten, k ∉ altered) ∧ (∀ k ∈ Rooted.extras, k ∉ altered → k ∈ ten) ∧
    (∀ k ∈ extras, k = Key.embodied ∨ k ∈ ten) := by decide

variable (scale : Scale) (v : Setting)
theorem different (f : fragment v) (a : available scale v)
    (k) (m : k ∈ altered) : test scale v k := by
  have b := Canon.Free.fifth _ (f .t06 (by decide)) (f .t13 (by decide))
  have med := f .t14 (by decide)
  simp [altered] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl
  · exact (show v.a.begotten v.a.word from b.1 ▸ b.2.1)
  · exact b.2.1
  · change batch scale v
    cases scale
    · exact fun n m => ⟨_,med.1 0,med.1 n,med.1 m⟩
    · exact fun _ => ⟨_,fun n _ => med.1 n⟩
  · change bridge v
    exact fun p t _ => (b.2.2 _ t).symm ▸ med.2.2.1
  · exact a
  · change rank v
    exact fun p t => (Option.some.inj (med.2.1 _ t)).symm ▸ b.2.1

theorem remainder (f : fragment v) (e : Rooted.accept v ten) (k)
    (m : k ∈ Rooted.menu) (d : k ∉ altered) : Rooted.check v k := by
  cases b : Rooted.mark k with
  | contained => exact Rooted.restore _ _ m b f
  | extra => exact e _ (index.2.2.2.1 k ((Rooted.contains k).mpr ⟨m,b⟩) d)
  | context =>
    have t := Rooted.which k b
    obtain ⟨i,_,_,mi,_⟩ := (f .t27 (by decide)).2
    have p : Rooted.network v := e .earlier (by decide)
    have u := (f .t28 (by decide)).1 _ (Rooted.initial _ p i mi)
    simp [Rooted.contexts] at t
    rcases t with rfl|rfl|rfl
    · exact (d (by decide)).elim
    · exact u.2
    · exact u.1

theorem balance : base scale v ↔ fragment v ∧ assumptions scale v := by
  constructor
  · intro s
    refine ⟨all scale v s,?_,s .embodied (by decide)⟩
    intro k m
    rw [← ordinary scale v k (index.2.2.1 k m)]
    exact s k ((by decide : ten ⊆ menu) m)
  rintro ⟨f,e,u⟩ k g
  by_cases a : k ∈ altered
  · exact different scale v f u _ a
  rw [ordinary _ _ k a]
  exact remainder v f e k ((List.mem_cons.mp g).resolve_left (by
    intro b; exact a (b.symm ▸ (by decide : Key.son ∈ altered)))) a

theorem toTwo (u : Rooted.check v .onlySon)
    (a : Rooted.check v .embodied) (y : Rooted.check v .sonAlone)
    (j : v.a.begotten v.a.jesus) : two v.a.Repairs := by
  refine ⟨none,some v.a.jesus,?_⟩
  intro x h
  cases x with
  | none => exact .inl rfl
  | some p =>
    obtain ⟨t,k⟩ := a p h
    exact .inr (congrArg some (u _ _ (y p t k) j))

theorem pass (p : two v.a.Repairs) : available scale v := by
  cases scale
  · exact p
  · exact limited _ p

theorem earlier (h : Rooted.accept v Rooted.menu) : base scale v := by
  have a : Rooted.accept v Rooted.extras := ((Rooted.balance _).mp h).2
  exact (balance _ _).mpr ⟨Rooted.all v h,Rooted.Local.smaller a index.2.1,
    pass scale _ (toTwo _ (h .onlySon (by decide)) (h .embodied (by decide))
      (h .sonAlone (by decide)) (Rooted.child _ h).2.1)⟩

theorem larger (h : base .pair v) : base .finite v := by
  obtain ⟨e,g,u⟩ := (balance _ _).mp h
  exact (balance _ _).mpr ⟨e,g,limited _ u⟩

theorem coverage (i) : (∀ w, base scale w → w.a.goal i) ↔
    i ∈ old ∨ i = .t05 :=
  ⟨fun h => (Rooted.coverage i).mp (fun w a => h w (earlier _ w a)),fun g w s =>
    g.elim (all _ w s i) (fun e => e.symm ▸ names _ w s)⟩

end Basis.Sonship
