import Canon.Conclusion

/-! Relational force of "my Lord". A person can be in the scope
of an authority without personally acknowledging it. Compare Acts 10:42,
2 Timothy 4:1, Romans 14:8-9. We take only limited content from each.
The single final commission and the step from purpose to fulfilment
are additional interpretations. No rule here is textual verification. -/
namespace Canon.Court

structure Hearing where
  P : Type
  I : Type
  jesus : P
  scope : I → Prop
  judges : P → I → Prop
  christ : P → Prop
  aim : P → I → Prop
  right : P → I → Prop
  lord : P → Prop
  assents : I → Prop

inductive Key where
  | called | anointed | sole | purpose | realized | title | included
  deriving DecidableEq, Repr

def office (v : Hearing) (p : v.P) := ∀ i, v.scope i → v.judges p i

def claim (v : Hearing) (i : v.I) : Key → Prop
  | .called => office v v.jesus
  | .anointed => ∃ p, v.christ p ∧ office v p
  | .sole => ∀ p q, office v p → office v q → p = q
  | .purpose => ∀ p, v.christ p → ∀ x, v.scope x → v.aim p x
  | .realized => ∀ p x, v.aim p x → v.right p x
  | .title => ∀ p x, v.right p x → v.lord p
  | .included => v.scope i

def mine (v : Hearing) (i : v.I) := v.christ v.jesus ∧ v.right v.jesus i
def full (v : Hearing) (i : v.I) := mine v i ∧ v.lord v.jesus
def base : List Key := [.anointed,.sole,.purpose,.realized]
def personal : List Key := .called :: .included :: base
def seven : List Key := .title :: personal
def further : List Key := .title :: base

def accepts (v : Hearing) (i : v.I) (xs : List Key) :=
  ∀ k ∈ xs, claim v i k
abbrev Subject := Σ v : Hearing, v.I
def law (x : Subject) := claim x.1 x.2
def goal (x : Subject) := full x.1 x.2
def personalGoal (x : Subject) := mine x.1 x.2

variable {v : Hearing} {i : v.I}

theorem identify (j : claim v i .called) (c : claim v i .anointed)
    (u : claim v i .sole) : v.christ v.jesus := by
  obtain ⟨p,cp,all⟩ := c
  exact Eq.mp (congrArg v.christ (u p _ all j)) cp

theorem howMuch (j : claim v i .called) (u : claim v i .sole) :
    claim v i .anointed ↔ v.christ v.jesus :=
  ⟨fun c => identify j c u,fun c => ⟨_,c,j⟩⟩

theorem applyToMe (j : claim v i .called) (part : claim v i .included)
    (h : accepts v i base) : mine v i := by
  have c := identify j (h _ (by decide)) (h _ (by decide))
  exact ⟨c,h .realized (by decide) _ _ (h .purpose (by decide) _ c _ part)⟩

theorem universal (h : accepts v i personal) :
    ∀ x, v.scope x → mine v x := by
  intro x xIn
  apply applyToMe (show claim v x .called from h .called (by decide)) xIn
  intro k hk
  suffices claim v i k → claim v x k from this (h k ((by decide : base ⊆ personal) hk))
  cases k <;> first | exact id | contradiction

theorem sufficient : Enough law personalGoal personal := by
  rintro ⟨v,i⟩ h
  exact applyToMe (h _ (by decide)) (h _ (by decide))
    (fun k m => h k ((by decide : base ⊆ personal) m))

theorem sufficientSeven : Enough law goal seven := by
  rintro ⟨v,i⟩ h
  have got := sufficient ⟨v,i⟩ (fun k m => h k (List.mem_cons_of_mem _ m))
  exact ⟨got,h .title (by decide) _ _ got.2⟩

def response (v : Hearing) (s : v.I → Prop) := {v with assents := s}

theorem stillFree (h : accepts v i seven) (s : v.I → Prop) :
    accepts (response v s) i seven ∧ full (response v s) i ∧
      ((response v s).assents i ↔ s i) :=
  ⟨h,sufficientSeven ⟨v,i⟩ h,Iff.rfl⟩

/-- For a *fixed* covered case we can replace global uniqueness
by the absence of a rival for that very case. -/
theorem oneCase (part : v.scope i) (j : v.judges v.jesus i)
    (c : ∃ p, v.christ p ∧ v.judges p i)
    (one : ∀ p q, v.judges p i → v.judges q i → p = q)
    (aim : claim v i .purpose) (ok : claim v i .realized) : mine v i := by
  obtain ⟨p,cp,acts⟩ := c
  have known := Eq.mp (congrArg v.christ (one p _ acts j)) cp
  exact ⟨known,ok _ _ (aim _ known _ part)⟩

/-- Let each subordinate judge just one case. Two subjects and two
subordinates already suffice for the quantifier error. -/
def localPanel : Hearing where
  P := Option Bool
  I := Bool
  jesus := none
  scope _ := True
  judges p i := p = none ∨ p = some i
  christ p := p ≠ none
  aim p _ := p ≠ none
  right p _ := p ≠ none
  lord p := p ≠ none
  assents _ := False

theorem eachIsNotOne :
    (∀ i, ∃ p, localPanel.christ p ∧ localPanel.judges p i) ∧
    (∀ k, k ≠ .anointed → claim localPanel true k) ∧
    ¬ localPanel.christ localPanel.jesus := by
  have judge (p : Option Bool) (a : office localPanel p) : p = none := by
    have x := a true trivial
    have y := a false trivial
    change p = none ∨ p = some true at x
    change p = none ∨ p = some false at y
    rcases x with r|r
    · exact r
    rcases y with z|z
    · exact z
    exact False.elim ((by decide : some true ≠ some false) (r.symm.trans z))
  refine ⟨fun i => ⟨some i,by simp [localPanel],Or.inr rfl⟩,?_,fun bad => bad rfl⟩
  intro k n
  cases k with
  | called => exact fun _ _ => Or.inl rfl
  | anointed => contradiction
  | sole => exact fun p q a b => (judge p a).trans (judge q b).symm
  | purpose => exact fun _ h _ _ => h
  | realized | title => exact fun _ _ h => h
  | included => trivial

end Canon.Court
