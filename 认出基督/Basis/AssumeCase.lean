import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev ordinary : Setting := { model bright False with
    testimony := fun p t => p = F ∧ t = 5
    a := { scene bright False with
      word := F
      jesus := F
      mission := fun p q => p = F ∧ q = S
      gloryBefore := fun _ _ _ => True
      image := fun p w => if p = J then w else false
      named := fun _ => some F
      who := fun _ => some F
      livesAs := fun _ n t => n = true ∨ 5 ≤ t
      ascends := fun p _ => p = F
      seat := fun p _ => p = F
      throne := fun _ => some F
      appears := fun _ _ => True
      judges := fun _ _ => True
      heals := fun _ _ => False
      goalLife := fun _ _ => True
      goalRaise := fun _ _ => True } }

theorem keep_ordinary : Keep ordinary [Key.assumes] := by
  exact {
    assumes := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [ordinary,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    prisoner := .inr (rfl)
    sameVictim := .inr (fun _ _ _ => rfl)
    trulyDead := .inr (by
    intro r _ h _
    change r = 3 at h
    subst r
    exact fun q => (by decide : ¬5 ≤ (3:Nat)) (q.resolve_left Bool.false_ne_true))
    report := .inr (⟨5,(by decide : 3 < (5:Nat)),Nat.le_refl 5,rfl,rfl⟩)
    bodily := .inr (fun _ _ h => .inr (h.2.symm ▸ Nat.le_refl _))
    restDay := .inr (fun h => (by decide : ¬5 ≤ (4:Nat)) (h.resolve_left Bool.false_ne_true))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => Or.inl rfl)
    permanent := .inr (fun _ _ h => .inr (Nat.le.step (h.resolve_left Bool.false_ne_true)))
    succession := .inr (fun _ _ h _ => h)
    honor := .inr (fun _ h => h)
    installation := .inr (fun _ h => congrArg some h.symm)
    ascentRecord := .inr (rfl)
    returnPledge := .inr (fun _ _ => trivial)
    jurisdiction := .inr (fun _ _ _ _ => trivial)
    lifeGoal := .inr (fun _ _ => trivial)
    raiseGoal := .inr (fun _ _ _ _ => trivial)
    formerGlory := .inr (⟨false,⟨rfl,rfl⟩,trivial⟩)
    namesake := .inr (rfl)
    childWord := .inr (rfl)
    via := .inr (fun _ h => h)
    revere := .inr (fun _ _ _ => trivial)
    icon := .inr (by
    intro p m x y h
    change p = J at m
    subst p
    exact h)
    benefit := .inr (by
    intro p _ e _ _ a
    have eq : F = p := Option.some.inj e
    subst p
    exact a.1.elim (by decide : some F ≠ some J) (by decide : some F ≠ none))
    sendHelp := .inr (⟨rfl,rfl⟩)
    notOwnSender := .inr (fun p h => (by decide : F ≠ S) (h.1.symm.trans h.2)) }

theorem bad_ordinary : together [Key.assumes] [.t05,.t07,.t08,.t09,.t11,.t14,.t16,.t18] := by
  refine ⟨ordinary,keep_ordinary,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact fun h => (by decide : F ≠ J) h.2.1
  · intro h
    have e := Information.constant_on_fibers (h (· = true)) (show
      ordinary.a.image F true = ordinary.a.image F false from rfl)
    exact Bool.false_ne_true (Eq.mp e rfl)
  · exact fun h => h.1.1 rfl
  · exact fun h => (by decide : F ≠ J) h.1
  · intro h
    exact (by decide : some F ≠ some J) (((h.2 i0 rfl).2.2).1.resolve_right (by decide : some F ≠ none))
  · intro h
    exact (by decide : some F ≠ some J) ((h.1 0).1.resolve_right (by decide : some F ≠ none))
  · rintro ⟨_,_,_,_,_,_,⟨_,n⟩,_⟩
    exact n
  · intro h
    have a := (h.2 _ (Nat.le_refl _)).1
    exact (by decide : F ≠ J) (a.resolve_left Bool.false_ne_true).1

end Basis.Focus
