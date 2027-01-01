import Logos.Reconciliation
import Logos.Witness

/-!
A distinction between what a text asserts, compatible states of affairs,
and constraints from evidence. Arbitrarily many claims, positive and
negative assertions, shared error patterns, and correlated reports are
allowed. The criterion is exact within this semantics of primitive facts.
-/
namespace Logos.ArchiveProof

universe u v w z
variable {I : Type u} {Q : Type v} {R : Type w} {S : Type z}

/-- One assertion per index. A quotation that someone said p is generally
a different topic from p. Topic selection is part of the interpretation. -/
structure Text (I : Type u) (Q : Type v) where
  about : I → Q
  yes : I → Prop

def TrueIn (t : Text I Q) (world : Q → Prop) :=
  ∀ i, world (t.about i) ↔ t.yes i

def Consistent (t : Text I Q) :=
  ∀ i j, t.about i = t.about j → (t.yes i ↔ t.yes j)

theorem jointly_true (t : Text I Q) :
    (∃ world, TrueIn t world) ↔ Consistent t := by
  constructor
  · rintro ⟨x,h⟩ i j same
    rw [← h i,same,h j]
  · intro h
    refine ⟨fun q => ∃ i, t.about i = q ∧ t.yes i,?_⟩
    intro j
    exact ⟨fun ⟨i,e,p⟩ => (h i j e).mp p,fun p => ⟨j,rfl,p⟩⟩

/-- Even an unlimited number of quotation-level statements is unable to
fill an unrelated, unconstrained topic in this language. -/
theorem absent {t : Text I Q} (h : Consistent t) {q : Q}
    (out : ∀ i, t.about i ≠ q) (a : Prop) :
    ∃ x, TrueIn t x ∧ (x q ↔ a) := by
  classical
  obtain ⟨x,trueIn⟩ := (jointly_true _).mpr h
  exact ⟨fun k => if k = q then a else x k,
    fun i => by simp [out i,trueIn i],by simp⟩

/-- A fault on one stage may invalidate reports about many topics. A
surviving report constrains the truth value. A hit need not cause an error. -/
structure Network (Q : Type v) (R : Type w) (S : Type z) where
  report : Text R Q
  path : R → S → Prop
  allows : (S → Prop) → Prop

def Survives (n : Network Q R S) (bad : S → Prop) (r : R) :=
  ∀ s, n.path r s → ¬ bad s

def Fits (n : Network Q R S) (bad : S → Prop) (x : Q → Prop) :=
  n.allows bad ∧ ∀ r, Survives n bad r → (x (n.report.about r) ↔ n.report.yes r)

def Viable (n : Network Q R S) (bad : S → Prop) :=
  n.allows bad ∧ ∀ a b, Survives n bad a → Survives n bad b →
    n.report.about a = n.report.about b → (n.report.yes a ↔ n.report.yes b)

def Covered (n : Network Q R S) (bad : S → Prop) (q : Q) (claim : Prop) :=
  ∃ r, Survives n bad r ∧ n.report.about r = q ∧ (n.report.yes r ↔ claim)

def extend (n : Network Q R S) (bad : S → Prop) (other : Q → Prop) (q : Q) :=
  Covered n bad q True ∨ ((¬ ∃ r, Survives n bad r ∧ n.report.about r = q) ∧ other q)

variable {n : Network Q R S} {bad : S → Prop}

theorem extension (h : Viable n bad) (other : Q → Prop) :
    Fits n bad (extend n bad other) := by
  refine ⟨h.1,?_⟩
  intro r live
  constructor
  · rintro (⟨k,hk,eq,p⟩ | ⟨no,_⟩)
    · exact (h.2 k r hk live eq).mp (p.mpr trivial)
    · exact (no ⟨r,live,rfl⟩).elim
  · intro p
    exact .inl ⟨r,live,rfl,iff_true_intro p⟩

theorem viable_iff (n : Network Q R S) (bad : S → Prop) :
    Viable n bad ↔ ∃ x, Fits n bad x := by
  constructor
  · intro h
    exact ⟨_,extension h (fun _ => False)⟩
  · rintro ⟨x,ok,g⟩
    exact ⟨ok,fun i j a b eq => (g i a).symm.trans ((iff_of_eq (congrArg x eq)).trans (g j b))⟩

theorem one_claim (h : Viable n bad) (q : Q) (p : Prop) :
    (∀ x, Fits n bad x → (x q ↔ p)) ↔ Covered n bad q p := by
  constructor
  · intro every
    by_cases seen : ∃ r, Survives n bad r ∧ n.report.about r = q
    · obtain ⟨i,live,rfl⟩ := seen
      obtain ⟨x,f⟩ := (viable_iff _ _).mp h
      exact ⟨i,live,rfl,(f.2 i live).symm.trans (every x f)⟩
    · have first := every _ (extension h (fun _ => True))
      have second := every _ (extension h (fun _ => False))
      have all := second.mpr (first.mp (.inr ⟨seen,trivial⟩))
      rcases all with ⟨i,live,m,_⟩|⟨_,impossible⟩
      · exact (seen ⟨i,live,m⟩).elim
      · contradiction
  · rintro ⟨i,live,rfl,eq⟩ x f
    exact (f.2 i live).trans eq

def Established (n : Network Q R S) (t : Text I Q) :=
  (∃ b x, Fits n b x) ∧ ∀ b x, Fits n b x → TrueIn t x

/-- Deliberately requires at least one admissible state. Contradictory
evidence must not make every assertion count as established. -/
theorem whole (n : Network Q R S) (t : Text I Q) :
    Established n t ↔
      (∃ b, Viable n b) ∧
      ∀ b, Viable n b → ∀ i, Covered n b (t.about i) (t.yes i) := by
  constructor
  · rintro ⟨⟨b,x,f⟩,ok⟩
    exact ⟨⟨b,(viable_iff _ _).mpr ⟨x,f⟩⟩,
      fun k h i => (one_claim h _ _).mp (fun _ truth => ok k _ truth i)⟩
  · rintro ⟨⟨b,h⟩,all⟩
    obtain ⟨x,f⟩ := (viable_iff _ _).mp h
    refine ⟨⟨b,x,f⟩,?_⟩
    intro k y g i
    have v := (viable_iff _ _).mpr ⟨y,g⟩
    exact (one_claim v _ _).mpr (all k v i) y g

theorem requires_consistency {t : Text I Q} (h : Established n t) : Consistent t := by
  obtain ⟨⟨b,x,f⟩,every⟩ := h
  exact (jointly_true _).mp ⟨x,every b x f⟩

theorem common_failure {s : S} (stage : ∀ r, n.path r s)
    (permitted : n.allows (fun t => t = s)) (t : Text I Q) (i : I) :
    ¬ Established n t := by
  intro yes
  have nowhere : ∀ r, ¬ Survives n (fun t => t = s) r := fun r h => h s (stage r) rfl
  have ok : Viable n (fun t => t = s) := ⟨permitted,fun a _ h => (nowhere a h).elim⟩
  obtain ⟨r,live,_⟩ := ((whole _ _).mp yes).2 _ ok i
  exact nowhere r live

/-- With no possible failure, a line-by-line pairing to a separate
reliable report corpus is sufficient. Textual agreement alone does not
justify such a fault model. -/
def perfect (r : Text R Q) : Network Q R R :=
  ⟨r,(· = ·),fun b => ∀ i, ¬ b i⟩

theorem perfect_iff (r : Text R Q) (t : Text I Q) :
    Established (perfect r) t ↔ Consistent r ∧
    ∀ i, ∃ j, r.about j = t.about i ∧ (r.yes j ↔ t.yes i) := by
  rw [whole]
  constructor
  · rintro ⟨⟨b,h⟩,coverage⟩
    have live : ∀ j, Survives (perfect r) b j := fun _ _ _ => h.1 _
    refine ⟨fun i j => h.2 i j (live _) (live _),?_⟩
    intro i
    obtain ⟨j,_,e,m⟩ := coverage b h i
    exact ⟨j,e,m⟩
  · rintro ⟨ok,cover⟩
    refine ⟨⟨fun _ => False,fun _ h => h,fun a b _ _ => ok a b⟩,?_⟩
    intro b h i
    obtain ⟨j,e,v⟩ := cover i
    exact ⟨j,fun _ _ => h.1 _,e,v⟩

/-- One-world numerical interpretation. Literal conflicting exact
readings of ONE quantity cannot both be satisfied, independent of the
amount of supporting material about other quantities. -/
theorem exact_reading_obstruction {a b : Nat} (h : (a,b) ∈ Reconciliation.readings)
    (i j : I) (t : Text I Q)
    (decode : (Q → Prop) → Nat)
    (first : ∀ x pattern, Fits n pattern x → (x (t.about i) ↔ t.yes i) → decode x = a)
    (second : ∀ x pattern, Fits n pattern x → (x (t.about j) ↔ t.yes j) → decode x = b) : ¬ Established n t := by
  rintro ⟨⟨k,x,f⟩,ok⟩
  apply Reconciliation.no_exact_identification a b h
  rw [Reconciliation.exact_iff,← first x k f (ok k x f i),← second x k f (ok k x f j)]

end Logos.ArchiveProof
