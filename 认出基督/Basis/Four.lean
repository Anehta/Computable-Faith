import Basis.Pointed

namespace Basis.Four
open Short Previous Focus Canon.Free Variant Logos
set_option maxHeartbeats 5200000
set_option maxRecDepth 4096

def failure (s : List Key) := ∃ v, Nine.up v ∧ ¬fragment v ∧ ∀ k, k ∉ s → useAt v k

theorem certify {s} {v} (p : Keep v s) (b : Also v) (a : s ⊆ Nine.names)
    (u : Nine.up v) (no : ¬fragment v) : failure s := by
  have r (j) (n : j ∉ s) : Plain.use v j := by
    by_cases e : Plain.active j = true
    · exact preserved p j e n
    · exact outside b j e
  have d : Plain.accepts v spent := by
    intro k m
    apply r k
    intro bad
    have g := a bad
    simp only [Nine.names,List.mem_cons,List.not_mem_nil,or_false] at g
    rcases g with rfl|rfl|rfl|rfl <;> revert m <;> decide
  exact ⟨v,u,no,fun k n => shift _ d _ (r k n)⟩

abbrev shifted (n : Bool → Option Position) : Setting :=
  { model bright False with
    testimony := fun p t => p = F ∧ t = 5
    a := { scene bright False with
      jesus := F
      named := n
      ascends := fun p t => p = F ∧ t = 6
      seat := fun p t => p = F ∧ t = 6
      throne := fun n => if 6 ≤ n then some F else none
      appears := fun p t => p = F ∧ t = 9
      judges := fun p _ => p = F
      image := fun p w => if p = J then w else false
      mission := fun p q => p = F ∧ q = S
      who := fun _ => some F
      livesAs := fun _ a t => a = true ∨ 5 ≤ t } }

theorem moving (n : Bool → Option Position) (k : Key)
    (one : Key.namesake = k ∨ n false = some F)
    (child : Key.childWord = k ∨ n false = some J) : Keep (shifted n) [k,Key.ascentRecord] := by
  exact {
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [shifted,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    via := .inr (fun _ h => h)
    selfBan := .inr (fun _ h => (h rfl).elim)
    namesake := one.imp (fun e => List.mem_cons.mpr (.inl e)) id
    ascentRecord := .inl (by simp)
    honor := .inr (fun _ h => h)
    installation := .inr (fun _ h => congrArg some h.1.symm)
    returnPledge := .inr (fun _ h => ⟨h.1,rfl⟩)
    jurisdiction := .inr (fun _ h _ _ => (Option.some.inj h).symm)
    childWord := child.imp (fun e => List.mem_cons.mpr (.inl e)) id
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
        simpa [shifted,model,scene,bright,g,m] using h
      · simp [shifted,model,scene,m] at h)
    sendHelp := .inr ⟨rfl,rfl⟩
    notOwnSender := .inr (fun p h => (by decide : F ≠ S) (h.1.symm.trans h.2))
    revere := .inr (fun _ _ _ => trivial) }

theorem fail1 : failure [Key.namesake,Key.ascentRecord] :=
  certify (moving (fun _ => some J) _ (.inl rfl) (.inr rfl)) {} (by decide)
    ⟨rfl,rfl⟩ (fun f => (by decide : F ≠ J) (fifth f).1)

theorem fail2 : failure [Key.childWord,Key.ascentRecord] :=
  certify (moving (fun _ => some F) _ (.inr rfl) (.inl rfl)) {} (by decide)
    ⟨rfl,rfl⟩ (fun f => (by decide : F ≠ J) (fifth f).1)

abbrev blank : Setting := {model bright False with
  a := {scene bright False with named := fun _ => none} }

abbrev otherChild : Setting := {model bright False with
  a := {scene bright False with named := fun _ => some J, delivered := true} }

theorem fail3 : failure [Key.namesake,Key.childWord] := by
  have h : Keep blank [Key.namesake,Key.childWord] := {
    namesake := .inl (by decide)
    childWord := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [blank,model,scene,dim,bright] using h
      | offers => exact .inl rfl) }
  refine certify h {} (by decide) ⟨rfl,rfl⟩ ?_
  intro f
  exact (by decide : (none : Option Position) ≠ some J) (f .t12 (by decide)).2.2.2.2

theorem fail4 : failure [Key.sameChild] := by
  have h : Keep otherChild [Key.sameChild] := {
    namesake := .inr rfl
    childWord := .inr rfl
    sameChild := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [otherChild,model,scene,dim,bright] using h
      | offers => exact .inl rfl) }
  exact certify h {} (by decide) ⟨rfl,rfl⟩ (fun f => (by decide : true ≠ false) (f .t12 (by decide)).1)

end Basis.Four
