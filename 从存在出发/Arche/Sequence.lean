import Arche.Coverage

/-! Compare finitely many challenges, an unbounded but sparse family,
and a new challenge in every slot. One life law is held fixed across
the compared interventions. These are not claims about real history. -/
namespace Arche.Sequence
open Transmission History Calendar Cases Relay Relay.Station
universe u v w z
variable {X : Type u} {W : Type v} {V : Type w} {P : Type z}

def Continues (L : Life P) (p : P) (d : Nat) := ∀ n, L p (d+n) ↔ 2 ≤ n
def Repeated (a : System X W V) (d : Nat) :=
  ∀ n, 2 ≤ n → Fresh a (d+n-1) (d+n)

theorem earlier {a : System X W V} {i j k : Nat}
    (le : i ≤ j) (f : Fresh a j k) : Fresh a i k := by
  obtain ⟨x,y,agree,diff⟩ := f
  exact ⟨x,y,fun z => (view_iff _ _).mpr fun t b =>
    (view_iff _ _).mp (agree z) t (Nat.le_trans b le),diff⟩

theorem forever {a : System X W V} {L : Life P} {o : X → P} {r g : X} {d : Nat}
    (core : Transmission.Laws a) (src : Original a r) (line : Channel a r g)
    (past : PastCausal a) (law : InPerson a o L)
    (death : Death L (o g) d) (pause : ¬L (o g) (d+1)) (ask : Repeated a d) :
    Continues L (o g) d ∧ Third L (o g) d ∧ Returns L (o g) := by
  refine ⟨?_,inclusive core src line past law death pause (earlier (by omega) (ask 2 (by decide)))⟩
  intro n
  constructor
  · intro h
    have u : n ≠ 0 := fun z => death.2 (by simpa [z] using h)
    have v : n ≠ 1 := fun z => pause (by simpa [z] using h)
    omega
  · intro late
    obtain ⟨i,lt,le,yes⟩ :=
      living_window core.graph.ends src.1 past line.1.1 law (ask n late)
    have sync : i = d+n := by omega
    exact sync ▸ yes

abbrev Trials := System Node Nat Bool

/-- Trial w uses a single pulse at the selected time k w. A late
response in that trial is compared with a different, later trial. -/
def experiment (k : Nat → Nat) : Trials :=
  ⟨wire J,fun _ _ => True,fun _ i => pulse (k i) true,human,publicEnd⟩

theorem past (k : Nat → Nat) : PastCausal (experiment k) := by
  intro time x dep i j agreement
  cases x with
  | origin => exact False.elim (dep (src J).1)
  | actor _ => exact agreement origin (show (origin : Node) = origin from rfl)
  | terminal _ => exact agreement (actor J) (show actor J = actor J from rfl)

theorem laws (k : Nat → Nat) (one : Inj k) : Transmission.Laws (experiment k) := by
  refine ⟨graph J,fun _ _ _ _ _ => trivial,fun _ => ⟨origin,trivial⟩,causal (past k),
    ⟨terminal J,J,rfl⟩,?_,?_,?_⟩
  · intro i j h
    have eq := congrFun (h (terminal J) ⟨_,rfl⟩) (k i)
    apply one
    apply Classical.byContradiction
    intro ne; simp [experiment,pulse,ne] at eq
  · rintro _ ⟨i,rfl⟩ f
    exact f origin (show (origin : Node) = origin from rfl)
  · intro x hx
    have h := (Ground.unique_primitive (src J) _).mp hx
    subst x; exact Bottleneck.from_gate (gate J)

theorem base (k : Nat → Nat) (one : Inj k) :
    Original (experiment k) origin ∧ Channel (experiment k) origin (actor J) := by
  have law := laws k one
  have full := source_clear law.graph.ends (src J) law.causal law.distinguish
  exact ⟨⟨src J,fun _ => trivial,full⟩,
    ⟨first J,(src J).2 _,(by intro eq; cases eq),full,fun _ => Iff.rfl⟩⟩

theorem voice (k : Nat → Nat) (L : Life Bool) (label : Bool) :
    InPerson (experiment k) (names label) L ↔ ∀ i w, L i (k w) := by
  constructor
  · intro h i w
    exact h _ ⟨i,rfl⟩ _ w (by simp [experiment,pulse])
  · rintro h _ ⟨i,rfl⟩ n w signal
    by_cases here : n = k w
    · subst n; exact h i w
    · exact False.elim (signal (by simp [experiment,pulse,here]))

theorem ask {k : Nat → Nat} (i j : Nat) (later : k i < k j)
    (pos : 0 < k i) : Fresh (experiment k) (k i-1) (k i) := by
  refine ⟨i,j,?_,terminal J,⟨J,rfl⟩,?_⟩
  · intro x
    apply (view_iff _ _).mpr
    intro n h
    have a : n ≠ k i := by omega
    have b : n ≠ k j := by omega
    simp [experiment,pulse,a,b]
  · intro eq
    have bad := (view_iff _ _).mp eq _ (Nat.le_refl _)
    simp [experiment,pulse,Nat.ne_of_lt later] at bad

def dates (i : Nat) := 3+i
def gaps (i : Nat) := 3+2*i

theorem repeated : Repeated (experiment dates) 1 := by
  intro n lt
  have step := ask (k := dates) (n-2) (n-1) (by unfold dates; omega) (by unfold dates; omega)
  rw [show dates (n-2) = 1+n by unfold dates; omega] at step
  exact step

theorem achieved (i : Bool) :
    Transmission.Laws (experiment dates) ∧ Original (experiment dates) origin ∧
    Channel (experiment dates) origin (actor J) ∧ PastCausal (experiment dates) ∧
    InPerson (experiment dates) (names i) (schedule 3) ∧
    Death (schedule 3) J 1 ∧ ¬schedule 3 J 2 ∧ Repeated (experiment dates) 1 := by
  have one : Inj dates := by intro a b h; unfold dates at h; omega
  exact ⟨laws dates one,(base dates one).1,(base dates one).2,past dates,
    (voice _ _ _).mpr (fun _ _ => Or.inr (Or.inr (by unfold dates; omega))),
    dies (by decide),by simp [schedule,J,K],repeated⟩

/-- Replying repeatedly, even with no last reply, need not guarantee
continuous life. Here the reply times are 3, 5, 7, ... -/
def sparse : Life Bool := fun i t => i = K ∨ t = 0 ∨ ∃ n, t = gaps n

theorem intermittence :
    Transmission.Laws (experiment gaps) ∧ Original (experiment gaps) origin ∧
    Channel (experiment gaps) origin (actor J) ∧ PastCausal (experiment gaps) ∧
    InPerson (experiment gaps) (names J) sparse ∧ Death sparse J 1 ∧
    Third sparse J 1 ∧ (∀ n, ∃ t, n < t ∧ Fresh (experiment gaps) (t-1) t) ∧
    ¬ Continues sparse J 1 := by
  have one : Inj gaps := by intro a b h; unfold gaps at h; omega
  have blank (t : Nat) (nz : t ≠ 0) (no : ∀ i, t ≠ gaps i) : ¬sparse J t := by
    rintro (h|h|⟨i,h⟩)
    · exact Bool.noConfusion h
    · exact nz h
    · exact no _ h
  refine ⟨laws gaps one,(base gaps one).1,(base gaps one).2,past gaps,
    (voice _ _ _).mpr (fun _ w => Or.inr (Or.inr ⟨w,rfl⟩)),
    ⟨⟨0,by decide,Or.inr (Or.inl rfl)⟩,blank 1 (by decide) (by unfold gaps; intro i; omega)⟩,
    third_iff.mpr ⟨blank 2 (by decide) (by unfold gaps; intro i; omega),
      Or.inr (Or.inr ⟨0,rfl⟩)⟩,?_,?_⟩
  · intro n
    exact ⟨gaps n,by unfold gaps; omega,ask n (n+1)
      (by unfold gaps; omega) (by unfold gaps; omega)⟩
  · intro c
    exact blank 4 (by decide) (by unfold gaps; intro i; omega) ((c 3).mpr (by decide))

end Arche.Sequence
