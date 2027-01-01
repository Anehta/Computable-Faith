import Logos.Requirements

/-!
A generic extension lemma. Given a World with enough raw objects, the
checks about power, image, title, honor and permanence of rule can be varied
without changing its persons, report network, or human timeline.
These are deliberately toy interpretations for logical counterexamples.
-/
namespace Logos.Adaptation
open Articles Creed Requirements Convergence

structure Room (q : World) where
  i : q.I
  j : q.I
  pair : i ≠ j
  w : q.W
  z : q.W
  distinguish : w ≠ z
  x : q.E
  y : q.E
  first : x ≠ q.root
  second : y ≠ q.root
  differ : x ≠ y
  date : Nat
  late : q.third ≤ date
  ongoing : ∀ t, date ≤ t → q.lives q.jesus t

variable {q : World} (r : Room q)

def faculties (able clear : Bool) : PowersOf q where
  Observation := q.W
  Outcome := Unit
  see _ w := w
  offer e _ _ := able = true ∨ e ≠ q.root
  image _ w := if clear then w else r.w

theorem ability (able clear : Bool) :
    Comparison (faculties r able clear) ↔ able = true := by
  rw [article03]
  constructor
  · intro h
    have any : Capacity.Feasible ((faculties r able clear).offer r.x r.i) (fun _ => True) :=
      ⟨(),Or.inr r.first,trivial⟩
    obtain ⟨_,p,_⟩ := h.2 r.x r.i _ any
    exact p.resolve_right (fun f => f rfl)
  · intro yes
    refine ⟨(Attributes.all_answers_iff _).mpr (fun _ _ e => e),?_⟩
    rintro _ _ _ ⟨b,_,g⟩
    exact ⟨b,Or.inl yes,g⟩

theorem image (able clear : Bool) :
    FaithfulImage (faculties r able clear) ↔ clear = true := by
  cases clear
  · exact ⟨fun h => False.elim (r.distinguish (h r.w r.z rfl)),fun h => Bool.false_ne_true h |>.elim⟩
  · exact ⟨fun _ => rfl,fun _ _ _ h => h⟩

def title (q : World) (wide : Bool) (p : q.P) := wide = true ∨ p = q.jesus

def honoring (q : World) (wide : Bool) : Honor q :=
  ⟨fun p => wide = true ∨ p = q.father,fun _ => True,Or.inr rfl,fun _ _ => trivial⟩

theorem honour (q : World) (wide : Bool) :
    ByEssence q (honoring q wide).worship ↔ wide = true := by
  constructor
  · intro h
    exact (by_essence h (honoring q wide).father q.spirit).resolve_right (Ne.symm q.apart.2.1)
  · intro yes
    exact ⟨fun _ => True,fun _ => (propext (iff_true_intro (Or.inl yes))).symm⟩

noncomputable def work : Craft q := by
  classical
  exact {
    made := fun e => e = r.x ∨ e = r.y
    visible := fun e => e = r.x
    first := fun e => e = r.x
    rank := fun e => if e = r.x then 0 else 1
    step := fun v e => v = r.x ∧ e = r.y
    through := fun p e => p = q.word ∧ e ≠ q.root
    stages := by
      rintro v (hx|hy)
      · exact Or.inl hx
      · refine Or.inr ⟨r.x,Or.inl rfl,?_,rfl,hy⟩
        simp [hy,Ne.symm r.differ]
    begun := fun v h => ⟨rfl,h.symm ▸ r.first⟩
    retained := fun _ _ _ h e => ⟨h.1,e.2.symm ▸ r.second⟩
    noSelf := fun p h => h.2 (q.same_bearer p)
    witnessed := ⟨⟨r.x,Or.inl rfl,rfl⟩,r.y,Or.inr rfl,Ne.symm r.differ⟩
  }

def worshipper : Prayer q :=
  ⟨fun _ => q.father,r.i,fun _ _ => True,q.identities.2.1,fun _ => .step .stay trivial,fun _ _ _ => rfl⟩

def before : Prior q :=
  ⟨fun w => w = r.w,fun _ _ => True,fun _ _ _ => trivial,fun _ x y => x = q.father ∧ y = q.word,
    r.w,rfl,rfl,rfl⟩

def commission : Commission q :=
  ⟨fun _ => True,⟨r.i,trivial⟩,fun _ => 1,fun x _ => x = q.word,rfl,fun _ _ h _ => h,
    fun _ _ h => h,fun _ _ h => h⟩

def sent (q : World) : Sending q :=
  ⟨q.spirit,(· ≠ ·),(· ≠ ·),q.apart.2.1,(article08 q).1.2.2,
    fun _ h => h rfl,fun _ h => h rfl⟩

def child (q : World) : Nativity (sent q) :=
  ⟨Unit,Unit,(),fun _ => (),fun _ => some q.jesus,fun _ => q.spirit,
    fun _ => True,fun _ _ => True,(),(),rfl,rfl,trivial,trivial,Eq,fun _ _ h => h,.stay,rfl⟩

def text (q : World) : Narrative q :=
  ⟨Nat,fun _ => some q.jesus,id,(· < ·),fun _ _ _ => rfl,fun _ _ h => h,
    0,1,2,3,(· = 0),(· = 1),(· = 2),(· = 3),rfl,rfl,rfl,rfl,rfl,
    by decide,by decide,by decide⟩

def reading : Exposition (text q) :=
  ⟨q.word,(· = q.jesus),⟨q.jesus,rfl,fun _ h => h⟩,q.identities.1,rfl,
    (· = (text q).expiry),rfl,fun x _ => x = q.word,fun _ => True,
    ⟨r.i,trivial⟩,fun _ _ => rfl⟩

def dayBook (q : World) : Calendar q := ⟨q.died+1,q.died+2,rfl,rfl⟩

def reign (stay : Bool) : Accession (text q) where
  bearer := q.jesus
  ascends p t := p = q.jesus ∧ t = r.date
  seat p t := p = q.jesus ∧ t = r.date
  appears p t := p = q.jesus ∧ t = r.date+1
  throne t := if t = r.date ∨ (stay = true ∧ r.date ≤ t) then some q.jesus else none
  ascent := r.date
  coming := r.date+1
  link := rfl
  ascension := ⟨rfl,rfl⟩
  placed _ _ h := h
  installed := by rintro p t ⟨rfl,rfl⟩; simp
  after := r.late
  later := Nat.lt_succ_self _
  announced _ h := ⟨h.1,rfl⟩

theorem throne (stay : Bool) : Tenure (reign r stay) ↔ stay = true := by
  cases stay
  · have gone : (reign r false).throne (r.date+1) ≠ some q.jesus := by simp [reign]
    constructor
    · intro h
      have bad := h q.jesus r.date (Nat.le_refl _) (article19 (reign r false)).2.2.1 gone
      exact False.elim (bad.elim (fun no => no (r.ongoing _ (Nat.le_refl _)))
        (fun no => no (r.ongoing _ (Nat.le_succ _))))
    · exact fun f => (Bool.false_ne_true f).elim
  · refine ⟨fun _ => rfl,?_⟩
    intro _ p t le current removed
    have ht : r.date ≤ t := le
    have a : (reign r true).throne t = some q.jesus := by simp [reign,ht]
    have b : (reign r true).throne (t+1) = some q.jesus := by simp [reign]; omega
    exact False.elim (removed (b.trans (a.symm.trans current)))

noncomputable def gathering : Summons q := by
  classical
  exact {
    live := fun i => i ≠ r.j
    dead := fun i => i = r.j
    covers := fun i => (Classical.em (i = r.j)).symm
    separate := fun _ h => h
    aliveOne := ⟨r.i,r.pair⟩
    deadOne := ⟨r.j,rfl⟩
    hears := (· = r.j)
    emerges := (· = r.j)
    raised := (· = r.j)
    Address := Nat
    first := 0
    place := fun _ => 1
    extendsTo := (· < ·)
    declared := fun _ => True
    start := trivial
    propagate := fun _ _ _ _ => trivial
    includes := fun _ _ => .step .stay (Nat.lt_succ_self 0)
    response := fun _ h _ => h
    comes := fun _ h => h
    meaning := fun _ h _ => h
  }

noncomputable def judge (stay : Bool) : Judgment (reign r stay) (gathering r) :=
  ⟨fun _ => True,fun p _ => p = q.jesus,fun _ _ => trivial,fun _ _ => trivial,fun _ _ h _ _ => h.1⟩

def hope : Promise (sent q) :=
  ⟨fun x _ => x = q.spirit,⟨r.i,rfl⟩,fun _ y => y = q.jesus,fun _ _ => rfl,
    fun x _ => x = q.father,fun _ _ _ => rfl,
    fun x y _ => x = q.father ∧ y = q.spirit,fun _ _ h g => ⟨h,g⟩⟩

def prophet : Prophecy (sent q) :=
  ⟨Bool,r.i,false,true,fun _ _ => True,.step .stay trivial,fun x _ => x = q.spirit,
   fun i _ => i = r.i,fun x _ => x = q.spirit,rfl,rfl,fun _ _ _ h _ => h,fun _ _ _ _ h => h⟩

def members : Fellowship q :=
  ⟨Unit,q.I,fun _ => True,fun _ => (),id,r.i,fun _ _ => True,trivial,
   fun _ _ => .step .stay trivial,fun _ _ _ => rfl,⟨r.j,trivial,Ne.symm r.pair⟩⟩

def sending : Outreach (members r) :=
  ⟨Unit,(· = r.i),fun _ => True,fun _ _ => True,(),fun _ _ => True,
    fun _ => .step .stay trivial,rfl,fun _ _ => trivial,fun _ _ _ _ => trivial,
    trivial,fun _ _ _ _ _ _ => ⟨r.i,trivial,trivial⟩⟩

def receipt : Washing (members r) :=
  ⟨Unit,fun _ => (),fun _ _ => True,fun _ _ => trivial,fun _ _ _ _ _ => rfl,
    (· = r.j),fun _ p => p = q.jesus,fun _ _ => rfl,(· = r.j),fun _ h _ => h,
    ⟨r.j,trivial,rfl⟩⟩

def afterward (stay : Bool) : Renewal (reign r stay) :=
  ⟨r.date+1,Nat.le_refl _,fun _ => True,fun _ _ => True,fun _ _ => False,
    fun _ _ => False,fun _ _ => False,fun _ _ => True,⟨r.j,trivial⟩,fun _ _ => trivial,
    fun _ _ _ _ => trivial,fun _ _ _ h => h,fun _ _ h => h,fun _ _ h => h,
    fun _ _ => trivial,fun _ _ _ _ => trivial⟩

noncomputable def attach (able clear stay name honor : Bool) : Interpretation where
  q := q
  prayer := worshipper r
  ability := faculties r able clear
  works := work r
  prior := before r
  charge := commission r
  sending := sent q
  birth := child q
  account := text q
  servant := reading r
  days := dayBook q
  crown := reign r stay
  summons := gathering r
  court := judge r stay
  lord := title q name
  promise := hope r
  honor := honoring q honor
  oracle := prophet r
  assembly := members r
  outreach := sending r
  wash := receipt r
  future := afterward r stay

theorem name_iff (a b c d e : Bool) : SharedTitle (attach r a b c d e) ↔ d = true :=
  ⟨fun h => h.1.resolve_right (Ne.symm (article08 q).1.2.2),
    fun yes => ⟨Or.inl yes,q.jesus,(article08 q).1.2.2,Or.inr rfl⟩⟩

end Logos.Adaptation
