import Canon.Readings

/-! Adapt the example constructors of Logos.Adaptation to an arbitrary
timeline. We retain room for the actors but deliberately remove Room.ongoing.
Otherwise this helper would already exclude all no-event histories. -/
namespace Canon
open Logos Articles Creed
open Logos.Adaptation (sent text)
structure Space (q : World) where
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

namespace Space
variable {q : World} (r : Space q)

def forget (x : Adaptation.Room q) : Space q :=
  ⟨x.i,x.j,x.pair,x.w,x.z,x.distinguish,x.x,x.y,x.first,x.second,x.differ,x.date,x.late⟩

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

def reading : Exposition (text q) :=
  ⟨q.word,(· = q.jesus),⟨q.jesus,rfl,fun _ h => h⟩,q.identities.1,rfl,
    (· = (text q).expiry),rfl,fun x _ => x = q.word,fun _ => True,
    ⟨r.i,trivial⟩,fun _ _ => rfl⟩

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

end Space
end Canon
