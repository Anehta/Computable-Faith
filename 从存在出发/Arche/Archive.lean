import Arche.Calendar

/-!
Public observations are whole logs, possibly infinitely long. If there
is no independently certified time at which the trial was chosen, the
same log can be implemented with an early label and a delayed lookup.
When the set of trials is finite the *label* needs only finitely many
possible values. Arbitrary lookup rules are allowed, not computability
or a claim about the feasibility of a historical forgery. -/
namespace Arche.Archive
open Ground Transmission History Cases Relay Relay.Station
universe u v
variable {W : Type u} {V : Type v}

abbrev Logs (W : Type u) (V : Type v) := W → Stream V
abbrev Device (W : Type u) (V : Type v) := System Node W (Sum W V)

def Before (r : Logs W V) (s : Nat) := ∀ a b n, n < s → r a n = r b n
def Changed (r : Logs W V) (t : Nat) := ∃ a b n, n ≤ t ∧ r a n ≠ r b n

def publish (r : Logs W V) (w : W) : Stream (Sum W V) :=
  fun i => (r w i).map Sum.inr

def key (s : Nat) (w : W) : Stream (Sum W V) :=
  fun i => if i = s then some (.inl w) else none

def setup (r : Logs W V) (s : Nat) : Device W V where
  req := wire J
  present _ _ := True
  state x := match x with
    | terminal _ => publish r
    | _ => key s
  human := human
  observer := publicEnd

variable {r : Logs W V} {s t : Nat} {a b : W}

theorem coding (x y : Option V) :
    x.map (Sum.inr (α := W)) = y.map Sum.inr ↔ x = y := by
  cases x <;> cases y <;> simp

theorem key_read (s : Nat) : Inj (key (V := V) (W := W) s) := by
  intro i j eq
  have h := congrFun eq s
  simpa [key] using h

theorem read (one : Inj r) : Inj (publish r) := by
  intro x y eq
  exact one (funext fun i => (coding (W := W) _ _).mp (congrFun eq i))

theorem key_iff (x : Node) (h : x = origin ∨ x = actor J) :
    View (setup r s).state t x a = View (setup r s).state t x b ↔ t < s ∨ a = b := by
  constructor
  · intro eq
    rcases Nat.lt_or_ge t s with lt|le
    · exact Or.inl lt
    right
    have here := (view_iff _ _).mp eq s le
    rcases h with rfl|rfl <;> simpa [setup,key] using here
  · rintro (early|rfl)
    · apply (view_iff _ _).mpr
      intro i hi
      have ne : i ≠ s := by omega
      rcases h with rfl|rfl <;> simp [setup,key,ne]
    · rfl

theorem causal_iff : PastCausal (setup r s) ↔ Before r s := by
  constructor
  · intro c x y n early
    have eq : View (setup r s).state n (terminal J) x =
        View (setup r s).state n (terminal J) y := by
      apply c n (terminal J)
      · exact fun no => no (actor J) (show actor J = actor J from rfl)
      · intro z step
        change z = actor J at step
        exact (key_iff z (Or.inr step)).mpr (Or.inl early)
    exact (coding (W := W) _ _).mp ((view_iff _ _).mp eq n (Nat.le_refl _))
  · intro prefixEq n x dep i j agree
    cases x with
    | origin => exact False.elim (dep (src J).1)
    | actor _ => exact agree origin (show (origin : Node) = origin from rfl)
    | terminal _ =>
      have eq := agree (actor J) (show actor J = actor J from rfl)
      rcases (key_iff (actor J) (Or.inr rfl)).mp eq with early|same
      · apply (view_iff _ _).mpr
        exact fun k lk => (coding (W := W) _ _).mpr (prefixEq i j k (by omega))
      · rw [same]

theorem laws (one : Inj r) (e : Before r s) : Transmission.Laws (setup r s) := by
  refine ⟨graph J,fun _ _ _ _ _ => trivial,fun _ => ⟨origin,trivial⟩,
    causal (causal_iff.mpr e),⟨terminal J,J,rfl⟩,?_,?_,?_⟩
  · intro i j h; exact read one (h (terminal J) ⟨_,rfl⟩)
  · rintro _ ⟨i,rfl⟩ f
    exact f origin (show (origin : Node) = origin from rfl)
  · intro x hx
    have h := (unique_primitive (src J) _).mp hx
    subst x; exact Bottleneck.from_gate (gate J)

theorem role (r : Logs W V) (s : Nat) :
    Original (setup r s) origin ∧ Channel (setup r s) origin (actor J) := by
  have c := (Info.complete_iff _).mpr (key_read (V := V) (W := W) s)
  exact ⟨⟨src J,fun _ => trivial,c⟩,
    ⟨first J,(src J).2 _,(by intro eq; cases eq),c,fun _ => Iff.rfl⟩⟩

theorem active (L : Life Bool) (h : ∀ i, L i s) :
    InPerson (setup r s) (names J) L := by
  rintro _ ⟨i,rfl⟩ n w v
  by_cases eq : n = s
  · subst n; exact h i
  · exact False.elim (v (by simp [setup,key,eq]))

theorem fresh_iff (ok : Before r s) (day : Nat) :
    Fresh (setup r s) day t ↔ day < s ∧ Changed r t := by
  constructor
  · rintro ⟨x,y,prev,z,⟨i,rfl⟩,later⟩
    have ne : x ≠ y := by rintro rfl; exact later rfl
    refine ⟨((key_iff _ (Or.inl rfl)).mp (prev origin)).resolve_right ne,?_⟩
    apply Classical.byContradiction
    intro no
    apply later
    apply (view_iff _ _).mpr
    exact fun n h => (coding (W := W) _ _).mpr
      (Classical.byContradiction fun miss => no ⟨x,y,n,h,miss⟩)
  · rintro ⟨lt,x,y,n,le,ne⟩
    refine ⟨x,y,?_,terminal J,⟨J,rfl⟩,fun eq =>
      ne ((coding (W := W) _ _).mp ((view_iff _ _).mp eq _ le))⟩
    intro z
    apply (view_iff _ _).mpr
    intro i hi
    have notAt : i ≠ s := by omega
    cases z with
    | terminal _ => exact (coding (W := W) _ _).mpr (ok x y i (by omega))
    | _ => simp [setup,key,notAt]

/-- Reconstruction asks for a personal route, indisputable death,
and exact agreement at every public output for every trial and time. -/
structure Reconstruction (r : Logs W V) (d : Device W V) (L : Life Bool) : Prop where
  core : Transmission.Laws d
  past : PastCausal d
  orig : Original d origin
  route : Channel d origin (actor J)
  duty : InPerson d (names J) L
  death : Death L J 1
  publicSites : d.observer = publicEnd
  exactLog : ∀ i, d.state (terminal i) = publish r

theorem recordable (one : Inj r) (b : Bool) :
    Reconstruction r (setup r 0) (life b) := by
  have ready : Before r 0 := fun _ _ _ h => False.elim (Nat.not_lt_zero _ h)
  exact ⟨laws one ready,causal_iff.mpr ready,(role _ _).1,(role _ _).2,
    active _ (fun _ => Or.inr (Or.inl rfl)),died b,rfl,fun _ => rfl⟩

/-- Universal, not a two-message example. Every full observable log
indexed by distinct outcomes has contrary life-history completions. -/
theorem no_public_test (one : Inj r) :
    ∃ d L L', Reconstruction r d L ∧ Reconstruction r d L' ∧
      Returns L J ∧ ¬Returns L' J ∧ ∀ t, ¬Fresh d 1 t :=
  ⟨_,_,_,recordable one true,recordable one false,(recovered _).mpr rfl,
    fun h => Bool.noConfusion ((recovered _).mp h),
    fun _ u => Nat.not_lt_zero _ ((fresh_iff
      (fun _ _ _ h => False.elim (Nat.not_lt_zero _ h)) _).mp u).1⟩

theorem compatible_live (one : Inj r) (e : Before r 2) (diff : Changed r t) :
    Reconstruction r (setup r 2) (life true) ∧ Fresh (setup r 2) 1 t :=
  ⟨⟨laws one e,causal_iff.mpr e,(role _ _).1,(role _ _).2,
    active _ (fun _ => Or.inr (Or.inr ⟨rfl,Nat.le_refl 2⟩)),died _,rfl,fun _ => rfl⟩,
    (fresh_iff e _).mpr ⟨by decide,diff⟩⟩

/-- Repeated copies of a log add no new observable outcome. Work with
the set of distinct logs, with a surjection from the original trials. -/
theorem remove_duplicates (r : Logs W V) :
    ∃ (I : Type v) (f : W → I) (v : Logs I V), Onto f ∧ Inj v ∧ ∀ w, v (f w) = r w := by
  let I := {s : Stream V // ∃ w, r w = s}
  refine ⟨I,fun w => ⟨r w,w,rfl⟩,fun i => i.val,?_,fun {_ _} h => Subtype.eq h,fun _ => rfl⟩
  rintro ⟨s,w,rfl⟩
  exact ⟨w,rfl⟩

end Arche.Archive

namespace Arche.Archive
open History Cases
universe u v

theorem nobody : ¬∃ p, Returns (life false) p := by
  rintro ⟨p,r⟩
  cases p with
  | true => exact Bool.noConfusion ((recovered _).mp r)
  | false =>
    obtain ⟨_,⟨_,no⟩,_⟩ := r
    exact no (Or.inl rfl)

/-- No chosen name or prior identification is needed for this countermodel.
It excludes EVERY proposed bearer at once. -/
theorem stronger_target {W : Type u} {V : Type v} (r : Logs W V) (one : Inj r)
    (target : Device W V → Life Bool → Prop)
    (requires : ∀ d L, target d L → ∃ p, Returns L p) :
    ¬ ∀ d L, Reconstruction r d L → target d L :=
  fun proof => nobody (requires _ _ (proof _ _ (recordable one false)))

/-- Direct corollary using only existence as an actual premise. No graph
laws, death, words, labels or historical evidence have to be assumed. -/
theorem existence_only (target : (I : Type) → Life I → Prop)
    (requires : ∀ I L, target I L → ∃ p, Returns L p) :
    ¬∀ (I : Type) (L : Life I), Bare.IsThere I → target I L :=
  fun proof => nobody (requires Bool (life false) (proof _ _ ⟨J,rfl⟩))

/-- Even on the very same nonempty domain there are models of both
answers to the weakest purely temporal question. -/
theorem both_signs :
    ¬(∀ (X : Type) (L : Life X), Bare.IsThere X → ∃ i, Returns L i) ∧
    ¬(∀ (X : Type) (L : Life X), Bare.IsThere X → ¬∃ i, Returns L i) :=
  ⟨existence_only (fun _ L => ∃ i, Returns L i) (fun _ _ h => h),
    fun no => no Bool (life true) ⟨J,rfl⟩ ⟨J,(recovered _).mpr rfl⟩⟩

/-- Arbitrary public records, including repetitions. Only the distinction
between hidden tests with identical public outcomes is discarded. -/
theorem all_logs {W : Type u} {V : Type v} (r : Logs W V) :
    ∃ (I : Type v) (f : W → I) (s : Logs I V) (d : Device I V),
       Onto f ∧ Inj s ∧ (∀ w, s (f w) = r w) ∧
       Reconstruction s d (life true) ∧ Reconstruction s d (life false) ∧
       Returns (life true) J ∧ ¬∃ p, Returns (life false) p := by
  obtain ⟨I,f,v,onto,one,h⟩ := remove_duplicates r
  exact ⟨I,f,v,_,onto,one,h,recordable one true,recordable one false,
    (recovered _).mpr rfl,nobody⟩

end Arche.Archive
