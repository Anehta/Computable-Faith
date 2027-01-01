import Basis.Fulfilment
namespace Basis.Hope

/- A family of countermodels parametrised by *any* selection of laws.
Even the countermodels keep three different personal names. -/
namespace Model
open Classical
noncomputable section
inductive Role where
  | parent | child | breath
  deriving DecidableEq, Repr
abbrev SetOf := Step → Prop
variable (k : SetOf) (n : Nat)
def date := if k .death ∧ k .pending then n+1 else 0
def root : Role → Role
  | .parent => .parent
  | .child => if k .oneSon then .parent else .child
  | .breath => if k .oneSpirit then .parent else .breath

def proposed (e : Role) := k .entrusted ∧ k .will ∧ e = .parent
def assured (e : Role) := k .gift ∧ e = root k .breath
def result (e : Role) (t : Nat) :=
  k .faithful ∧ proposed k e ∧ assured k e ∧ t = date k n

def build : World where
  Person := Role
  Human := Unit
  Source := Role
  father := .parent
  son := .child
  spirit := .breath
  essence := root k
  given _ := k .entrusted
  dwells p _ := p = .breath
  mediates p := p = .child ∧ k .mediator
  purpose e _ := proposed k e
  deposit e _ := assured k e
  fulfilled e _ t := result k n e t
  mortality t := ¬k .death ∨ t < date k n
  alive _ _ := k .life
  here _ _ := k .home
  face p _ t := k .meeting ∧ (p = .child ∧ k .mediator) ∧ result k n (root k p) t
  now := 0

theorem sustained (i) (a : k i) : (build k n).rule i := by
  cases i with
  | oneSon => exact if_pos a
  | oneSpirit => exact if_pos a
  | entrusted => exact ⟨(),a,rfl⟩
  | mediator => exact ⟨rfl,a⟩
  | will => exact fun _ g => ⟨g,a,rfl⟩
  | gift => exact fun _ _ => ⟨a,rfl⟩
  | faithful => exact fun _ _ p b => ⟨date k n,a,p,b,rfl⟩
  | death =>
    intro _ _ d h t l m
    have b : date k n ≤ t := h.2.2.2 ▸ l
    exact m.elim (fun u => u a) (Nat.not_lt_of_ge b)
  | life => exact fun _ _ _ _ _ _ => a
  | home => exact fun _ _ _ _ _ _ => a
  | meeting => exact fun _ _ d p g => ⟨d,Nat.le_refl _,a,p,g⟩
  | pending =>
    by_cases u : k .death
    · right
      change 0 < date k n
      rw [date, if_pos ⟨u,a⟩]
      exact Nat.zero_lt_succ _
    exact .inl u

theorem childRoot (h : root k .child = .parent) : k .oneSon := by
  apply Classical.byContradiction
  intro d
  simp [root,d] at h

theorem spiritRoot (h : root k .breath = .parent) : k .oneSpirit := by
  apply Classical.byContradiction
  intro d
  simp [root,d] at h

def pays (a : Aim) := ∀ i ∈ needed a, k i

theorem pledge (e) (x : proposed k e) (y : assured k e) : pays k .promise := by
  have z := spiritRoot k (y.2.symm.trans x.2.2)
  intro i a
  simp [needed,promiseSteps] at a
  rcases a with rfl|rfl|rfl|rfl
  · exact z
  · exact x.1
  · exact x.2.1
  · exact y.1

theorem kept {e t} (h : result k n e t) : pays k .rescue := by
  intro i m
  rcases List.mem_cons.mp m with rfl|m
  · exact h.1
  exact pledge k e h.2.1 h.2.2.1 _ m

theorem visitor {t} (a : (build k n).visible (build k n).son t) :
    pays k .encounter ∧ t = date k n := by
  obtain ⟨_,g,m,med,r⟩ := a
  refine ⟨?_,r.2.2.2⟩
  intro i h
  rcases List.mem_append.mp h with u|u
  · simp at u
    rcases u with rfl|rfl|rfl|rfl
    · exact childRoot k r.2.1.2.2
    · exact med.2
    · exact g
    · exact m
  exact kept k n r _ u

theorem awaits (a : (build k n).future) : pays k .later := by
  obtain ⟨t,l,h⟩ := a
  obtain ⟨b,f⟩ := visitor k n h
  have pos : 0 < date k n := f ▸ l
  have facts : k .death ∧ k .pending := by
    apply Classical.byContradiction
    intro g
    simp [date,g] at pos
  intro i c
  rcases List.mem_append.mp c with u|u
  · simp at u
    rcases u with rfl|rfl
    · exact facts.1
    · exact facts.2
  exact b i u

theorem realized (a : (build k n).finalDay) : pays k .victory := by
  have r := awaits k n ((build k n).forward a)
  obtain ⟨t,_,_,_,_,l⟩ := a
  intro i _
  have which : i = .life ∨ i ∈ timeSteps := by cases i <;> decide
  rcases which with rfl|u
  · exact (l t (Nat.le_refl _)).1
  exact r i u

theorem converse (a : Aim) (h : (build k n).goal a) : pays k a := by
  cases a with
  | promise =>
    obtain ⟨_,p,g⟩ := h
    exact pledge k _ p g
  | rescue =>
    obtain ⟨_,_,g⟩ := h
    exact kept k n g
  | encounter =>
    obtain ⟨_,g⟩ := h
    exact (visitor k n g).1
  | later => exact awaits k n h
  | victory => exact realized k n h

end
end Model
end Basis.Hope
