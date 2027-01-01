import Basis.Nine

namespace Basis.Nine
open Short Previous Focus Canon.Free Variant Logos
set_option maxHeartbeats 5700000
set_option maxRecDepth 4096

abbrev unlinked (n : Bool → Option Position) (c : Bool) : Setting :=
  { model bright False with
    testimony := fun p t => p = F ∧ t = 5
    a := { scene bright False with
      jesus := F
      named := n
      delivered := c
      image := fun p w => if p = J then w else false
      mission := fun p q => p = F ∧ q = S
      who := fun _ => some F
      livesAs := fun _ a t => a = true ∨ 5 ≤ t } }

theorem unlink (n : Bool → Option Position) (c : Bool) (k : Key)
    (one : Key.namesake = k ∨ n c = some F)
    (same : Key.sameChild = k ∨ false = c)
    (child : Key.childWord = k ∨ n false = some J) : Keep (unlinked n c) [k] := by
  exact {
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [unlinked,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    via := .inr (fun _ h => h)
    selfBan := .inr (fun _ h => (h rfl).elim)
    namesake := one.imp (fun e => List.mem_singleton.mpr e) id
    sameChild := same.imp (fun e => List.mem_singleton.mpr e) id
    childWord := child.imp (fun e => List.mem_singleton.mpr e) id
    icon := .inr (by
      intro p m x y h
      change p = J at m
      subst p
      exact h)
    prisoner := .inr rfl
    sameVictim := .inr (fun _ _ _ => rfl)
    trulyDead := .inr (by
      intro r _ h _
      change r = 3 at h
      subst r
      exact fun q => (by decide : ¬5 ≤ (3:Nat)) (q.resolve_left Bool.false_ne_true))
    benefit := .inr (by
      intro p _ e _ _ a
      have eq : F = p := Option.some.inj e
      subst p
      exact (a.1.elim (by decide : some F ≠ some J) (by decide : some F ≠ none)).elim)
    report := .inr ⟨5,(by decide : 3 < (5:Nat)),Nat.le_refl 5,rfl,rfl⟩
    bodily := .inr (fun _ _ h => .inr (h.2.symm ▸ Nat.le_refl _))
    restDay := .inr (fun h => (by decide : ¬5 ≤ (4:Nat)) (h.resolve_left Bool.false_ne_true))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => Or.inl rfl)
    permanent := .inr (fun _ _ h => .inr (Nat.le.step (h.resolve_left Bool.false_ne_true)))
    succession := .inr (by
      intro p t h _
      by_cases m : 6 ≤ t
      · have g : 6 ≤ t+1 := by omega
        simpa [unlinked,model,scene,bright,g,m] using h
      · simp [unlinked,model,scene,m] at h)
    sendHelp := .inr ⟨rfl,rfl⟩
    notOwnSender := .inr (fun p h => (by decide : F ≠ S) (h.1.symm.trans h.2))
    revere := .inr (fun _ _ _ => trivial) }

theorem absent (n c) : ¬result (unlinked n c) := by
  rintro ⟨t,h⟩
  have sq := h (t+6) (by omega)
  have yes : 6 ≤ t+6 := by omega
  change (if 6 ≤ t+6 ∧ (t+6 = 6 ∨ bright .t21) then some J else none) = some F at sq
  rw [if_pos ⟨yes,.inr rfl⟩] at sq
  contradiction

theorem four (k : Key) (m : k ∈ names) : missing k := by
  simp only [names,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl
  · exact ⟨_,hold (unlink (fun _ => some J) false _ (.inl rfl) (.inr rfl) (.inr rfl))
      {} (by decide),absent _ _⟩
  · exact ⟨_,hold (unlink (fun x => if x then some F else some J) true _
      (.inr rfl) (.inl rfl) (.inr rfl)) {} (by decide),absent _ _⟩
  · exact ⟨_,hold (unlink (fun _ => some F) false _ (.inr rfl) (.inr rfl) (.inl rfl))
      {} (by decide),absent _ _⟩
  · exact ⟨unlifted,hold keep_unlifted {} (by decide),brief_no (fun _ _ => rfl)⟩

theorem missing_all (k) (m : k ∈ list) : missing k := by
  rcases List.mem_append.mp m with a|a
  · exact four k a
  obtain ⟨w,_,h,e⟩ := without_life k a
  exact ⟨w,h,e⟩

theorem exact (xs : List Key) :
    (∀ v, allows v xs → result v) ↔ list ⊆ xs := by
  constructor
  · intro all k m
    obtain ⟨v,h,no⟩ := missing_all k m
    apply Classical.byContradiction
    intro n
    exact no (all v (fun _ l => h _ (by rintro rfl; exact n l)))
  · exact fun i v a => sufficient _ (fun _ h => a _ (i h))

theorem direct (xs : List Key) :
    (∀ v, up v → allows v xs → result v) ↔ life ⊆ xs := by
  constructor
  · intro all k m
    obtain ⟨v,u,h,no⟩ := without_life k m
    apply Classical.byContradiction
    intro n
    exact no (all v u (fun _ l => h _ (by rintro rfl; exact n l)))
  · exact fun i v u a => ⟨_,history _ u (fun _ h => a _ (i h))⟩

end Basis.Nine
