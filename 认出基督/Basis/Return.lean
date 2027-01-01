import Basis.Price107

namespace Basis.Plain
open Audit Cert Variant
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

def lost (k : Key) := ∃ v, assumeAll v ∧ ¬asks v k ∧ ∀ j, j ≠ k → asks v j

theorem cheaper (v : Setting) (f : v.a.Full) (basic : Source.basic v)
    (k : Key) (old : k ≠ .bare → k ≠ .keepBody → Weaker.use v k) : use v k := by
  by_cases b : k = .bare
  · subst k
    exact basic
  by_cases m : k = .meet
  · subst k
    exact Source.from_test _ f
  by_cases o : k = .revere
  · subst k
    exact Source.from_praise _ f
  by_cases d : k = .keepBody
  · subst k
    exact Source.from_fellowship _ f
  simpa only [use,m,b,o,d,↓reduceIte] using old b d

theorem adapt (v : Setting) (f : v.a.Full) (basic : Source.basic v) (k : Key)
    (h : Rest v k) (a : Weaker.active k = true)
    (ok : k = .bare ∨ k = .jointWork) : assumeAll v := by
  intro i mi
  apply cheaper _ f basic
  intro notBare _
  apply Weaker.cheaper
  intro j m
  apply remaining h
  rintro rfl
  rcases Weaker.inside _ _ m with e|e
  · subst i
    rcases ok with z|z
    · exact notBare z
    · subst j
      contradiction
  · exact Bool.noConfusion (a.symm.trans e.1)

theorem loosenBare : lost .bare := by
  have r : Rest alt_bare .bare := by
    exact {
      bare := Or.inl rfl
      via := Or.inr (by
        intro e m
        exact Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.zero_lt_succ 1) m))
      jointWork := Or.inr (fun _ _ _ h => h)
      selfBan := Or.inr (fun _ h => ((by decide : ¬2 ≤ (0:Nat)) h).elim)
      seen := Or.inr ⟨2,rfl,by decide⟩
      unseen := Or.inr ⟨3,by decide,by decide⟩
      revere := Or.inr (fun _ _ _ => trivial) }
  have g : Ends alt_bare := by
    exact {
      t04 := (by
        refine ⟨?_,⟨2,rfl,by decide,by decide⟩,⟨3,by decide,by decide,by decide⟩⟩
        intro i m
        have n := Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.zero_lt_succ 1) m)
        exact ⟨⟨rfl,Or.inl n⟩,Ne.symm n⟩)
      t09 := ⟨rfl,by decide⟩
      t10 := (fun i m => Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.zero_lt_succ 1) m)) }
  exact ⟨_,adapt _ (all g) (fun _ _ h => h.1) _ r (by decide) (.inl rfl),
    fun h => (by decide : (0:Nat) ≠ 1) (h 0 1 (by decide) ⟨rfl,.inl (by decide)⟩),remaining r⟩

theorem loosenWork : lost .jointWork := by
  have r : Rest alt_jointWork .jointWork := by
    exact {
      jointWork := Or.inl rfl
      via := Or.inr (fun _ h => ⟨h,rfl⟩)
      selfBan := Or.inr (fun _ h => (h rfl).elim)
      revere := Or.inr (fun _ _ _ => trivial) }
  have g : Ends alt_jointWork := by
    exact {
      t04 := (⟨(ordinary .t04).1,⟨1,rfl,by decide,by decide,rfl⟩,⟨2,by decide,by decide,by decide,rfl⟩⟩)
      t10 := (fun _ a => ⟨a,rfl⟩) }
  exact ⟨_,adapt _ (all g) (fun _ _ h => h.1) _ r (by decide) (.inr rfl),
    fun h => (by decide : F ≠ J) (h F 1 (by decide) ⟨by decide,rfl⟩).2,remaining r⟩

theorem basic_if (v : Setting) (f : v.a.Full) (b : asks v .bare) (j : asks v .jointWork) :
    Source.basic v :=
  Source.fundamental _ b (from_via _ f) j (from_selfBan _ f)

theorem loosenBody :
    ∃ v, assumeAll v ∧ ¬asks v .keepBody ∧ asks v .bare ∧ asks v .jointWork := by
  obtain ⟨v,f,no,rest⟩ := Recheck.extraBody
  have b : asks v .bare := rest .bare (by decide) (by decide)
  have j : asks v .jointWork := rest .jointWork (by decide) (by decide)
  exact ⟨v,fun i m => cheaper _ f (basic_if _ f b j) i
    (fun _ ne => rest i (original m) ne),no,b,j⟩

def priceBack := Weaker.cost ++ [Key.bare,Key.jointWork]

theorem countBack : priceBack.length = 11 ∧ priceBack.Nodup := by decide

theorem pay (v : Setting) : Saving.small v ↔ assumeAll v ∧ Accept v priceBack := by
  constructor
  · intro p
    have old := (Weaker.account v).mp p
    refine ⟨weaker _ old.1,?_⟩
    intro i m
    rcases List.mem_append.mp m with f|f
    · exact old.2 _ f
    · simp at f
      rcases f with rfl|rfl <;> apply p <;> decide
  · rintro ⟨p,h⟩
    have sub : Accept v Weaker.cost := fun i m => h i (List.mem_append_left _ m)
    refine (Weaker.account _).mpr ⟨(return_cost _).mpr ⟨p,?_⟩,sub⟩
    intro i m
    simp [restore] at m
    rcases m with rfl|rfl|rfl
    · exact h _ (by decide)
    · exact h _ (by decide)
    · intro a b sent member
      exact (show Source.internal v from p .keepBody (by decide)) _ _ sent
        (sub .parentMember (by decide) a b sent member) member

theorem certificate (k : Key) (m : k ∈ priceBack) : lost k := by
  rcases List.mem_append.mp m with f|f
  · obtain ⟨v,w,no,r⟩ := Weaker.strict k f
    exact ⟨v,weaker _ w,no,r⟩
  · simp at f
    rcases f with rfl|rfl
    · exact loosenBare
    · exact loosenWork

theorem cost (xs : List Key) :
    (∀ v, assumeAll v → Accept v xs → Saving.small v) ↔ priceBack ⊆ xs := by
  constructor
  · intro h i m
    obtain ⟨v,new,no,rest⟩ := certificate i m
    apply Classical.byContradiction
    intro missing
    have old := h v new (fun j a => rest j (fun eq => missing (eq ▸ a)))
    exact no (((pay v).mp old).2 i m)
  · exact fun h v new e => (pay v).mpr ⟨new,fun i m => e i (h m)⟩

end Basis.Plain
