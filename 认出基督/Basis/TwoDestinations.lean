import Basis.HomeTrials
namespace Basis.Hope.Examples
open Canon.Free Logos Basis.Screen Variant History
set_option maxRecDepth 9500
set_option maxHeartbeats 10000000
variable (land meet : Prop)

def other (k : Step) (a : Data) (x : Extra a) :=
  (∀ i, a.goalRaise a.jesus i → x.plan a.root i) ∧
  (∀ j, j ≠ k → (applyTo a x).rule j) ∧
  observed a x ∧ calendar a x ∧ a.ascent < x.today

def comparison (k : Step) (v : Setting) (x : Extra v.a) :=
  kept v ∧ (∀ i, i ≠ .t19 → v.a.goal i) ∧ other k v.a x ∧
  (applyTo v.a x).achieved ∧ (∀ d, 9 ≤ d → ¬(applyTo v.a x).mortality d) ∧
  ¬(applyTo v.a x).future ∧ (∀ d, ¬ v.a.appears v.a.jesus d)

theorem split (k : Step) (a : k = .home ∨ land)
    (b : k = .meeting ∨ meet) (c : ¬(land ∧ meet)) :
    comparison k (edit land meet 9) (sceneAt land meet 9) := by
  have never (d) : ¬(edit land meet 9).a.appears J d := fun m => c m.2.2
  refine ⟨preserved _ _ _,background _ _ _,⟨fun _ h => pledged _ _ _ h,?_,
    transparent _ _ _,calendar9 _ _,(by decide : 6 < 8)⟩,⟨i0,9,rfl,rfl,rfl⟩,?_,?_,never⟩
  · intro j ne
    exact laws land meet 9 (Nat.le_refl 9) j
      (fun p => a.elim (fun q => (ne (p.trans q.symm)).elim) id)
      (fun p => b.elim (fun q => (ne (p.trans q.symm)).elim) id)
  · rintro d h ⟨_,_,t⟩
    exact Nat.not_lt_of_ge h t
  · rintro ⟨d,_,z⟩
    exact never d (transparent _ _ _ _ _ z)

theorem remote :
    ∃ v, ∃ x : Extra v.a, comparison .meeting v x ∧
      ∃ i, (∀ d, 9 ≤ d → x.land i d ∧ v.a.alive i d) ∧ ∀ d, ¬x.personal v.a.jesus i d :=
  ⟨_,_,split True False .meeting (.inr trivial) (.inl rfl) (fun h => h.2),
   i0,fun _ d => ⟨⟨rfl,d,trivial⟩,.inl rfl⟩,fun _ h => h.2.2.2⟩

theorem elsewhere :
    ∃ v, ∃ x : Extra v.a, comparison .home v x ∧
      ∃ i d, x.today < d ∧ v.a.alive i d ∧ x.personal v.a.jesus i d ∧ ¬x.land i d :=
  ⟨_,_,split False True .home (.inl rfl) (.inr trivial) (fun h => h.1),
   i0,9,(by decide : 8 < 9),.inl rfl,⟨rfl,rfl,rfl,trivial⟩,fun h => h.2.2⟩

theorem possible : ∃ v, ∃ x : Extra v.a, kept v ∧ v.a.Full ∧
    missing v.a x ∧ observed v.a x ∧ calendar v.a x ∧ v.a.ascent < x.today ∧
    x.today < v.a.coming ∧ (applyTo v.a x).finalAt v.a.jesus v.a.coming := by
  have k := preserved True True 9
  have s := full 9 (Nat.le_refl _)
  have c := calendar9 True True
  have o := transparent True True 9
  obtain ⟨l,b⟩ := restore _ _ k s o c
  obtain ⟨_,_,_,f⟩ := dated _ _ (required _ k) s o
  refine ⟨_,_,k,?_,s,o,c,(by decide : 6 < 8),l,?_⟩
  · intro i
    by_cases e : i = .t19
    · subst i
      exact Screen.all _ b _ (by decide)
    exact background _ _ _ i e
  · exact (c _ f).symm ▸ f.1

theorem wrongDate : ∃ v, ∃ x : Extra v.a, kept v ∧ missing v.a x ∧ observed v.a x ∧
    (applyTo v.a x).finalDay ∧ v.a.ascent < x.today ∧ x.today < v.a.coming ∧
    ¬calendar v.a x ∧ ¬v.a.goal .t19 := by
  have k := preserved True True 10
  have s := full 10 (by decide)
  have o := transparent True True 10
  have d := (story True True 10).victory (connect _ _ (required _ k) s)
  have no : ¬(edit True True 10).a.goal .t19 :=
    fun u => (by decide : (9:Nat) ≠ 10) u.2.2.2.2.1
  exact ⟨_,_,k,s,o,d,(by decide : 6 < 8),(by decide : 8 < 9),
    fun c => no (originalQuestions _ _ k s o c).1,no⟩

theorem notEveryone : ∃ v, ∃ x : Extra v.a, kept v ∧ missing v.a x ∧
    observed v.a x ∧ calendar v.a x ∧ (applyTo v.a x).finalDay ∧
    (∃ i, ∀ d, ¬ x.personal v.a.jesus i d) ∧
    (∀ d, ¬v.a.appears v.a.father d ∧ ¬v.a.appears v.a.spirit d) := by
  have k := preserved True True 9
  have s := full 9 (Nat.le_refl _)
  exact ⟨_,_,k,s,transparent _ _ _,calendar9 _ _,
    (story True True 9).victory (connect _ _ (required _ k) s),
    ⟨i1,fun _ z => (by decide : i1 ≠ i0) z.2.1⟩,fun _ =>
      ⟨fun z => (by decide : F ≠ J) z.1,fun z => (by decide : S ≠ J) z.1⟩⟩

end Basis.Hope.Examples
