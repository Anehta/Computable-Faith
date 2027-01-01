import Arche.Dependence

/-! Remove each assumption separately. The no-termination model is acyclic.
A fourth model has a root and arbitrarily long, even infinite, unsuccessful
alternative searches. Termination is a sufficient strategy, not a necessity. -/
namespace Arche.Forks
open Ground

def apart (_ _ : Bool) : Prop := False

theorem without_contact :
    Nonempty Bool ∧ Ends apart ∧ Local apart ∧ ¬ Connected apart ∧
    ¬∃ r, Source apart r := by
  have no : ¬ Connected apart := by
    intro h
    have p := h false true
    cases p with
    | go f _ => exact f.elim id id
  exact ⟨⟨false⟩,rank (ρ := fun _ => 0) (fun _ _ a => False.elim a),
    fun _ _ _ f => False.elim f,no,fun ⟨_,s⟩ => no (conditions s).1⟩

inductive V where
  | left | top | right
  deriving DecidableEq

def split (x y : V) := x = .top ∧ y ≠ .top

theorem without_join :
    Nonempty V ∧ Ends split ∧ Connected split ∧ ¬Local split ∧ ¬∃ r, Source split r := by
  have step : ∀ x : V, Path split .top x := by
    intro x
    by_cases t : x = V.top
    · subst x; exact .stay _
    · exact Path.one ⟨rfl,t⟩
  have contact : Connected split :=
    fun x y => (near_backward (step x)).append (near_forward (step y))
  have no : ¬ Local split := by
    intro join
    obtain ⟨z,l,r⟩ := join .top .left .right ⟨rfl,by decide⟩ ⟨rfl,by decide⟩
    have a := pinned (fun _ k => V.noConfusion k.1) l
    have b := pinned (fun _ k => V.noConfusion k.1) r
    exact V.noConfusion (a.trans b.symm)
  have ends : Ends split := by
    apply rank (ρ := fun a => if a = .top then 1 else 0)
    rintro x y ⟨rfl,n⟩
    simp [n]
  exact ⟨⟨.top⟩,ends,contact,no,fun ⟨_,s⟩ => no (conditions s).2⟩

def regress (x y : Nat) := x < y

theorem without_stop :
    Nonempty Nat ∧ Connected regress ∧ Local regress ∧ ¬Ends regress ∧
    (∀ n, ¬Path regress (n+1) n) ∧ ¬∃ r, Source regress r := by
  have forward (i j : Nat) (h : i ≤ j) : Path regress i j := by
    rcases Nat.eq_or_lt_of_le h with eq | lt
    · subst j; exact .stay _
    · exact Path.one lt
  have connected : Connected regress := by
    intro x y
    rcases Nat.le_total x y with h|h
    · exact near_forward (forward x y h)
    · exact near_backward (forward y x h)
  have join : Local regress := fun _ a b _ _ =>
    ⟨max a b,forward _ _ (Nat.le_max_left _ _),forward _ _ (Nat.le_max_right _ _)⟩
  have never (a : Nat) : ¬Free regress a := fun f => f (a+1) (Nat.lt_succ_self _)
  refine ⟨⟨0⟩,connected,join,?_,?_,fun ⟨_,s⟩ => never _ s.1⟩
  · intro h
    obtain ⟨r,_,f⟩ := bound h 0
    exact never r f
  · intro n p
    exact Nat.not_succ_le_self n (p.along (p := fun j => n+1 ≤ j)
      (fun _ _ h l => Nat.le_trans l (Nat.le_of_lt h)) (Nat.le_refl _))

def exitEdge (x y : Nat) := 0 < x ∧ (y = 0 ∨ y = x+1)

theorem termination_not_required :
    Unique (Source exitEdge) ∧ ¬ Ends exitEdge := by
  have h : Source exitEdge 0 := by
    refine ⟨fun _ e => Nat.lt_irrefl 0 e.1,?_⟩
    intro x
    cases x with
    | zero => exact .stay _
    | succ x => exact Path.one ⟨Nat.succ_pos _,Or.inl rfl⟩
  refine ⟨⟨0,h,fun i hi => pinned hi.1 (h.2 i)⟩,?_⟩
  intro stop
  have bad (i : Nat) : 0 < i → False := by
    induction i using stop.induction with
    | h x ih => exact fun p => ih (x+1) ⟨p,Or.inr rfl⟩ (Nat.succ_pos x)
  exact bad 1 (by decide)

end Arche.Forks
