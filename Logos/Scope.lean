import Logos.Support

/-! Local counterexamples as global witnesses. Checking a disjoint bit set
for each block avoids reevaluating every one of 605 premises under every
single countermodel. The underlying language is still Nat → Prop. -/
namespace Logos.Scope
open Logic Joint Directory Dual Support

structure Study where
  entry : Entry
  yes : Certificate
  no : Certificate

def proofFor (t : Study) (side : Bool) := if side then t.yes else t.no

structure Block where
  scope : Nat
  cases : List Study

def items (b : Block) := b.cases.map Study.entry
def bank (b : Block) := (items b).flatMap clauses

def inside (m : Nat) : Expr → Bool
  | .atom i => m.testBit i
  | .neg e => inside m e
  | .both x y | .either x y | .arrow x y => inside m x && inside m y

theorem inside_sound (m : Nat) (e : Expr) (covered : inside m e = true) (v w : Meaning)
    (same : ∀ i, m.testBit i = true → v i = w i) : e.holds v ↔ e.holds w := by
  induction e with
  | atom i => exact Iff.of_eq (same _ covered)
  | neg e ih => exact not_congr (ih covered)
  | both x y a b | either x y a b | arrow x y a b =>
    have ok := (Bool.and_eq_true _ _).mp covered
    simp only [Expr.holds,a ok.1,b ok.2]

def separate : List Block → Nat → Bool
  | [],_ => true
  | x::xs,seen => (x.scope &&& seen == 0) && separate xs (seen ||| x.scope)

theorem disjoint_seen {xs : List Block} {m : Nat} (pass : separate xs m = true)
    {x : Block} (mem : x ∈ xs) {i : Nat} (on : x.scope.testBit i = true) :
    m.testBit i = false := by
  induction xs generalizing m with
  | nil => cases mem
  | cons a xs ih =>
    simp only [separate,Bool.and_eq_true,beq_iff_eq] at pass
    rcases List.mem_cons.mp mem with rfl|mem
    · have eq := congrArg (fun n : Nat => n.testBit i) pass.1
      simpa only [Nat.testBit_and,on,Bool.true_and,Nat.zero_testBit] using eq
    · have eq := ih pass.2 mem
      simp only [Nat.testBit_or,Bool.or_eq_false_iff] at eq
      exact eq.1

theorem disjoint {xs : List Block} {m : Nat} (pass : separate xs m = true)
    {x y : Block} (hx : x ∈ xs) (hy : y ∈ xs) (ne : y ≠ x)
    {i : Nat} (xi : x.scope.testBit i = true) (yi : y.scope.testBit i = true) : False := by
  induction xs generalizing m with
  | nil => cases hx
  | cons a xs ih =>
    have step := ((Bool.and_eq_true _ _).mp pass).2
    rcases List.mem_cons.mp hx with rfl|tailX <;> rcases List.mem_cons.mp hy with rfl|tailY
    · exact ne rfl
    · have gone := disjoint_seen step tailY yi
      simp [Nat.testBit_or,xi] at gone
    · have gone := disjoint_seen step tailX xi
      simp [Nat.testBit_or,yi] at gone
    · exact ih step tailX tailY

def located (b : Block) (c : Certificate) :=
  c.alternatives.all fun d => d.toggled.all b.scope.testBit

def checked (b : Block) :=
  (bank b).all (fun p => inside b.scope p.2) &&
  b.cases.all fun t =>
    (check (bank b) (goal t.entry true) t.yes && located b t.yes) &&
    (check (bank b) (goal t.entry false) t.no && located b t.no)

structure Atlas (blocks : List Block) : Prop where
  listing : (blocks.flatMap items).Perm entries
  split : separate blocks 0 = true
  tests : blocks.all checked = true

variable {blocks : List Block} {b : Block} {t : Study}

theorem projected (all : Atlas blocks) (s : Select) (v : Meaning) :
    Accepts s allLaws v ↔ ∀ a ∈ blocks, Accepts s (bank a) v := by
  constructor
  · intro h a ha p hp
    obtain ⟨e,mem,cl⟩ := List.mem_flatMap.mp hp
    have he := all.listing.mem_iff.mp (List.mem_flatMap.mpr ⟨a,ha,mem⟩)
    exact h _ (List.mem_flatMap.mpr ⟨e,he,cl⟩)
  · intro h p hp
    obtain ⟨e,mem,cl⟩ := List.mem_flatMap.mp hp
    obtain ⟨a,ha,he⟩ := List.mem_flatMap.mp (all.listing.mem_iff.mpr mem)
    exact h a ha p (List.mem_flatMap.mpr ⟨e,he,cl⟩)

theorem test_at (all : Atlas blocks) (hb : b ∈ blocks) (ht : t ∈ b.cases) (side : Bool) :
    check (bank b) (goal t.entry side) (proofFor t side) = true ∧
    located b (proofFor t side) = true := by
  have checkB := List.all_eq_true.mp all.tests _ hb
  have passed := List.all_eq_true.mp ((Bool.and_eq_true _ _).mp checkB).2 _ ht
  simp only [Bool.and_eq_true] at passed
  cases side
  · exact passed.2
  · exact passed.1

/-- Only atoms in this block change. The countermodel itself can be
inspected by replaying its explicit list of changes. -/
theorem extend_model (all : Atlas blocks) (hb : b ∈ blocks)
    {d : Cut} (here : d.toggled.all b.scope.testBit = true) (s : Select)
    (fits : Accepts s (bank b) (interpret (change d))) :
    Accepts s allLaws (interpret (change d)) := by
  apply (projected all _ _).mpr
  intro a ha
  by_cases eq : a = b
  · subst a; exact fits
  intro p hp keep
  have within := List.all_eq_true.mp ((Bool.and_eq_true _ _).mp
    (List.all_eq_true.mp all.tests _ ha)).1 p hp
  have same (i) (on : a.scope.testBit i = true) :
      mask affirm i = interpret (change d) i := by
    have out : i ∉ d.toggled := fun h =>
      disjoint all.split hb ha eq (List.all_eq_true.mp here i h) on
    simp [mask,interpret,change,out]
  exact (inside_sound _ _ within _ _ same).mp
    ((projected all s _).mp (all_accepted s) a ha _ hp keep)

def Consequence (e : Entry) (side : Bool) (s : Select) :=
  ∀ v, Accepts s allLaws v → (if side then Survey.conclusion e.binding v
    else ¬ Survey.conclusion e.binding v)

theorem exact (all : Atlas blocks) (hb : b ∈ blocks) (ht : t ∈ b.cases)
    (side : Bool) (s : Select) :
    (Consequence t.entry side s ↔ Supported s (rows (proofFor t side))) ∧
    (¬ Consequence t.entry side s ↔ Supported (absent s) (cuts (proofFor t side))) := by
  obtain ⟨ok,insideB⟩ := test_at all hb ht side
  obtain ⟨pos,neg,complete,_⟩ := certified ok s
  have found (u : Supported s (rows (proofFor t side))) : Consequence t.entry side s := by
    intro v hv
    exact (goal_semantics _ _ _).mp (pos u v ((projected all s v).mp hv _ hb))
  have counter (u : Supported (absent s) (cuts (proofFor t side))) :
      ¬ Consequence t.entry side s := by
    obtain ⟨d,hd,good,no⟩ := neg u
    have full := extend_model all hb (List.all_eq_true.mp insideB _ hd) s good
    exact fun ent => no ((goal_semantics _ _ _).mpr (ent _ full))
  exact ⟨⟨fun h => complete.resolve_right (fun u => counter u h),found⟩,
    ⟨fun h => complete.resolve_left (fun u => h (found u)),counter⟩⟩

def Smallest (property : Select → Prop) (s : Select) :=
  property s ∧ ∀ a, (∀ i, a i → s i) → property a → ∀ i, s i → a i

theorem minimal_sets {rs : Family} {p : Select → Prop} (irr : essential rs = true)
    (eq : ∀ s, p s ↔ Supported s rs) (s : Select) :
    Smallest p s ↔ ∃ row ∈ rs, ∀ i, s i ↔ i ∈ row := by
  constructor
  · rintro ⟨ok,least⟩
    obtain ⟨r,hr,h⟩ := (eq _).mp ok
    have sr := least (exactly r) (fun i hi => h i hi)
      ((eq _).mpr ⟨r,hr,fun _ a => a⟩)
    exact ⟨r,hr,fun i => ⟨sr i,h i⟩⟩
  · rintro ⟨r,hr,ext⟩
    refine ⟨(eq _).mpr ⟨r,hr,fun i => (ext i).mpr⟩,?_⟩
    intro a sub ha i hi
    exact minimal irr hr (fun j h => (ext j).mp (sub j h))
      ((eq _).mp ha) i ((ext i).mp hi)

theorem all_minima (all : Atlas blocks) (hb : b ∈ blocks) (ht : t ∈ b.cases)
    (side : Bool) (s : Select) :
    (Smallest (Consequence t.entry side) s ↔
      ∃ row ∈ rows (proofFor t side), ∀ i, s i ↔ i ∈ row) ∧
    (Smallest (fun d => ¬ Consequence t.entry side (absent d)) s ↔
      ∃ row ∈ cuts (proofFor t side), ∀ i, s i ↔ i ∈ row) := by
  have h := (certified (test_at all hb ht side).1 s).2.2.2
  refine ⟨minimal_sets h.1 (fun w => (exact all hb ht side w).1) _,minimal_sets h.2 ?_ _⟩
  intro d
  have nn : absent (absent d) = d := by
    funext i; simp [absent]
  rw [(exact all hb ht side (absent d)).2,nn]

theorem every_entry (all : Atlas blocks) (e : Entry) (he : e ∈ entries) :
    ∃ b ∈ blocks, ∃ t ∈ b.cases, t.entry = e := by
  obtain ⟨b,hb,mem⟩ := List.mem_flatMap.mp (all.listing.mem_iff.mpr he)
  exact ⟨b,hb,List.mem_map.mp mem⟩

end Logos.Scope
