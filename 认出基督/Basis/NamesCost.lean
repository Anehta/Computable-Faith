import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000

/-! On the same three positions let the public name denote F and the Word J.
Vary each of the three name links separately. Every remaining member of
the active set is respected. -/

abbrev renamed (n : Bool → Option Position) (c : Bool) : Setting :=
  { model bright False with
    testimony := fun p t => p = F ∧ t = 5
    a := { scene bright False with
      jesus := F
      named := n
      delivered := c
      image := fun p w => if p = J then w else false
      through := fun p e => p = J ∧ e ≠ 0
      mission := fun p q => p = F ∧ q = S
      who := fun _ => some F
      livesAs := fun _ a t => a = true ∨ 5 ≤ t } }

theorem nameCost (n : Bool → Option Position) (c : Bool) (k : Key)
    (one : Key.namesake = k ∨ n c = some F)
    (same : Key.sameChild = k ∨ false = c)
    (child : Key.childWord = k ∨ n false = some J) : Keep (renamed n c) [k] := by
  exact {
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [renamed,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    via := .inr (fun _ h => ⟨rfl,h⟩)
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
        simpa [renamed,model,scene,bright,g,m] using h
      · simp [renamed,model,scene,m] at h)
    sendHelp := .inr ⟨rfl,rfl⟩
    notOwnSender := .inr (fun p h => (by decide : F ≠ S) (h.1.symm.trans h.2))
    revere := .inr (fun _ _ _ => trivial) }

def brokenNames : List Item := [.t04,.t05,.t06,.t07,.t08,.t09,.t10,.t11,.t13,.t14,.t15,.t16,.t18,.t19,.t20,.t21]

theorem notNamed (n : Bool → Option Position) (c : Bool) :
    ∀ i ∈ brokenNames, ¬(renamed n c).a.goal i := by
  intro i m
  simp only [brokenNames,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · rintro ⟨_,⟨_,_,_,a⟩,_⟩
    exact (by decide : F ≠ J) a.1
  · exact fun a => (by decide : F ≠ J) a.1
  · rintro ⟨_,⟨_,_,_,_,g⟩,_⟩
    exact (by decide : F ≠ J) g.2.2
  · intro h
    have e := Information.constant_on_fibers (h (· = true)) (show
      (renamed n c).a.image F true = (renamed n c).a.image F false from rfl)
    exact Bool.false_ne_true (Eq.mp e rfl)
  · exact fun h => h.1.1 rfl
  · exact fun h => (by decide : F ≠ J) h.1
  · exact fun h => (by decide : F ≠ J) (h 1 (by decide : (1:Nat) ≠ 0)).1
  · rintro ⟨⟨_,_,q⟩,_⟩
    exact (by decide : F ≠ J) q.1
  · exact fun h => (by decide : J ≠ F) h.1.1
  · intro h
    exact (by decide : some F ≠ some J) ((h.1 0).1.resolve_right (by decide : some F ≠ none))
  · exact fun h => (by decide : F ≠ J) (Option.some.inj h.1.1.2)
  · rintro ⟨_,rfl,g,_⟩
    exact (by decide : F ≠ J) (Option.some.inj g)
  · intro h
    have a := (h.2 _ (Nat.le_refl _)).1
    exact (by decide : F ≠ J) (a.resolve_left Bool.false_ne_true).1
  · exact fun h => (by decide : F ≠ J) h.1.1
  · intro h
    exact (by decide : F ≠ J) ((h.1 i0).elim (fun k => k.1) (fun k => k.2.elim))
  · exact fun h => (by decide : J ≠ F) (Option.some.inj (h _ (Nat.le_refl _)))

theorem noName : together [Key.namesake] brokenNames :=
  ⟨_,nameCost (fun _ => some J) false _ (.inl rfl) (.inr rfl) (.inr rfl),notNamed _ _⟩

theorem noChild : together [Key.childWord] brokenNames :=
  ⟨_,nameCost (fun _ => some F) false _ (.inr rfl) (.inr rfl) (.inl rfl),notNamed _ _⟩

theorem noSame : together [Key.sameChild] brokenNames :=
  ⟨_,nameCost (fun x => if x then some F else some J) true _
    (.inr rfl) (.inl rfl) (.inr rfl),notNamed _ _⟩

theorem childBorn : needs .t12 .childWord := by
  apply stop (nameCost (fun _ => some F) false _ (.inr rfl) (.inr rfl) (.inl rfl))
  exact fun h => (by decide : F ≠ J) (Option.some.inj h.2.2.2.2)

end Basis.Focus
