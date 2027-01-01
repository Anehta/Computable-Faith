import Arche.Lists
import Arche.Archive
import Logos.Creed

/-!
Deliberately outside Arche. Only this comparison imports the previous
study. It checks the exact existing expression in study item 17 and
projects all 31 to a *single* shared coordinate, daily human life from
death onward. No other semantics or evidence are equated. -/
namespace Comparison
open Arche.History Arche.Cases Arche.Calendar Arche.Relay Arche.Relay.Station
open Logos.Articles Logos.Creed

/-- An explicit calibration of clocks and reference, not an inference. -/
def Align (q : World) (L : Life Bool) :=
  ∀ n, L J (1+n) ↔ q.lives q.jesus (q.died+n)

def Pattern (L : Life Bool) := ∀ n, L J (1+n) ↔ 2 ≤ n

def Fits17 (L : Life Bool) :=
  ∃ m, Align m.q L ∧ Conclusion m .t17

def Fits31 (L : Life Bool) :=
  ∃ m, Align m.q L ∧ Conforms m

/-- In the old semantics a third-day first return implies the event by
the given interpretation of the event proposition, then uniqueness. -/
theorem exact17 (m : Interpretation) :
    Conclusion m .t17 ↔ Third m.q.lives m.q.jesus m.q.died := by
  constructor
  · intro a; exact a.2.1
  · intro t
    have f : Earliest m.q (m.q.died+2) := t
    exact ⟨m.q.h.interpretation.mpr ⟨_,f.1,f.2.1⟩,f,_,f,fun _ e => at_first_unique e f⟩

theorem transport17 {m : Interpretation} {L : Life Bool} (eq : Align m.q L) :
    Conclusion m .t17 ↔ Third L J 1 := by
  rw [exact17,third_iff,third_iff,eq 1,eq 2]

/-- The older World type already imposes persistence after a return. -/
theorem pattern17 {m : Interpretation} (h : Conclusion m .t17) (n : Nat) :
    m.q.lives m.q.jesus (m.q.died+n) ↔ 2 ≤ n := by
  have f : Earliest m.q (m.q.died+2) := h.2.1
  constructor
  · intro alive
    by_cases z : n = 0
    · subst n; exact False.elim (m.q.h.mortal alive)
    have k := f.2.2 _ (by omega : m.q.died < m.q.died + n) alive
    omega
  · intro le
    exact permanent f.1 f.2.1 _ (by omega)

/-- Exact characterization of compatibility along this one projection.
The reverse direction uses an existing full example and proves no
other article from the time line. -/
theorem projection : ∀ L, (Fits31 L ↔ Pattern L) ∧ (Fits17 L ↔ Pattern L) := by
  intro L
  have from31 : Fits31 L → Fits17 L := by
    rintro ⟨m,a,p⟩; exact ⟨m,a,p.2.2 .t17⟩
  have toP : Fits17 L → Pattern L := by
    rintro ⟨m,a,h⟩ n; exact (a n).trans (pattern17 h n)
  have to31 : Pattern L → Fits31 L := by
    intro v
    obtain ⟨m,h,s,g⟩ := Logos.Creed.inhabited
    exact ⟨m,fun n => (v n).trans (pattern17 (g .t17) n).symm,h,s,g⟩
  exact ⟨⟨fun v => toP (from31 v),to31⟩,⟨toP,fun v => from31 (to31 v)⟩⟩

theorem instantiates : Fits31 (schedule 3) := by
  apply (projection _).1.mpr
  intro n
  simp [schedule,J,K]; omega

theorem never : ¬ Fits17 (life false) := by
  intro h
  exact still 3 (by decide) (((projection _).2.mp h 2).mpr (by decide))

theorem old_independent :
    ∃ d o L L', Test d o L ∧ Test d o L' ∧ o origin = o (actor J) ∧
      Fits31 L ∧ ¬Fits17 L' := by
  have positive : Test delayed (names J) (schedule 3) :=
    ⟨(old J true).law,(old J true).caus,(old J true).base,(old J true).gate,
      rfl,(involved _ _ _ _ _).mpr (fun _ => Or.inr (Or.inl rfl)),dies (by decide)⟩
  exact ⟨_,_,_,_,positive,old J false,rfl,instantiates,never⟩

/-- Fix even the new question, the fresh response, the name, the
shared bearer and the later return. The earliest day is still free. -/
theorem fresh_independent :
    ∃ d o L L', Test d o L ∧ Test d o L' ∧ o origin = o (actor J) ∧
      Fresh d 1 3 ∧ Returns L J ∧ Returns L' J ∧ Fits31 L ∧ ¬Fits17 L' := by
  obtain ⟨a,h,p⟩ := any_time 3 3 (by decide) (by decide)
  obtain ⟨b,_,q⟩ := any_time 2 3 (by decide) (by decide)
  refine ⟨_,_,_,_,a,b,rfl,h,⟨1,a.death,3,p.1,p.2.1⟩,⟨1,b.death,2,q.1,q.2.1⟩,
    instantiates,?_⟩
  intro f
  have bad : 2 ≤ 1 := ((projection _).2.mp f 1).mp q.2.1
  omega

/-- The two missing bounds are explicit. A gap together with a newly
differing response and a calibrated older world implies item 17 without
using its former witness-count premises. The alignment, however, is
substantial and is not supplied by the empty vocabulary. -/
theorem alternative {d : Board} {o : Node → Bool} {L : Life Bool}
    (t : Test d o L) (m : Interpretation) (a : Align m.q L)
    (rest : ¬ L J 2) (challenge : Fresh d 1 3) : Conclusion m .t17 := by
  have death : Death L (o (actor J)) 1 := t.same.symm ▸ t.death
  have wait : ¬ L (o (actor J)) (1+1) := t.same.symm ▸ rest
  have h := (inclusive t.law t.base t.gate t.caus t.personal death wait challenge).1
  rw [t.same] at h
  exact (transport17 a).mpr h

theorem nonvacuous :
    ∃ d o L m, Test d o L ∧ Align m.q L ∧ ¬L J 2 ∧ Fresh d 1 3 ∧ Conclusion m .t17 := by
  obtain ⟨a,h,p⟩ := any_time 3 3 (by decide) (by decide)
  obtain ⟨m,b,_⟩ := instantiates
  have rest := (third_iff (d := 1)).mp p |>.1
  exact ⟨_,_,_,_,a,b,rest,h,alternative a m b rest h⟩

/-- With a genuinely new intervention in every future slot, the
projected time series has an extension to a full older example.
Its other coordinates are free here and come from the older model. -/
theorem complete_time {d : Arche.Sequence.Trials} {o : Node → Bool} {L : Life Bool}
    (core : Arche.Transmission.Laws d) (src : Arche.Transmission.Original d origin)
    (line : Arche.Transmission.Channel d origin (actor J)) (past : PastCausal d)
    (same : o (actor J) = J) (law : InPerson d o L) (dead : Death L J 1)
    (pause : ¬L J 2) (fresh : Arche.Sequence.Repeated d 1) : Fits31 L := by
  have dd : Death L (o (actor J)) 1 := same.symm ▸ dead
  have wait : ¬L (o (actor J)) (1+1) := same.symm ▸ pause
  have h := (Arche.Sequence.forever core src line past law dd wait fresh).1
  rw [same] at h
  exact (projection _).1.mpr h

theorem gaps_matter : Third Arche.Sequence.sparse J 1 ∧ ¬Fits17 Arche.Sequence.sparse :=
  ⟨Arche.Sequence.intermittence.2.2.2.2.2.2.1,fun h =>
    Arche.Sequence.intermittence.2.2.2.2.2.2.2.2 ((projection _).2.mp h)⟩

open Arche.Lists Arche.Choices.Three

/-- To connect a specified interpretation to an experiment we explicitly
state whose clock is being compared. This is not historical evidence. -/
def MatchDay {I : Type} (q : World) (lifeOf : Life I) (i : I) (day : Nat) :=
  ∀ n, lifeOf i (day+n) ↔ q.lives q.jesus (q.died+n)

theorem read_day {I : Type} (m : Interpretation) {lifeOf : Life I} {i : I} {day : Nat}
    (eq : MatchDay m.q lifeOf i day) : Conclusion m .t17 ↔ Third lifeOf i day := by
  rw [exact17,third_iff,third_iff,eq 1,eq 2]

/-- A version that does not assume that a particular channel wins.
The role and its bearer are inferred from the graph and the rosters.
The last calibration with the older Jesus coordinate remains explicit. -/
theorem named_route {X W V I : Type} {d : System X W V} {o : X → I}
    {L : Life I} {r : Arche.Identification.Roster I} {day k : Nat} {i : I}
    (core : Arche.Transmission.Laws d) (past : PastCausal d)
    (access : Arche.Identification.Restricted d o r) (voice : InPerson d o L)
    (early : Fresh d (day+1) (day+2)) (next : Fresh d k (k+1))
    (narrow : ∀ j, r j (day+2) → r j (k+1) → j = i)
    (dead : Death L i day) (gap : ¬L i (day+1))
    (m : Interpretation) (clock : MatchDay m.q L i day) : Conclusion m .t17 :=
  (read_day m clock).mpr (Arche.Identification.named_date core past access voice
    early next narrow dead gap).2.1

theorem three_people :
    ∃ m : Interpretation, MatchDay m.q living b 1 ∧ Conclusion m .t17 := by
  obtain ⟨m,_,_,all⟩ := Logos.Creed.inhabited
  have eq : MatchDay m.q living b 1 :=
    fun n => (continued.1 n).trans (pattern17 (all .t17) n).symm
  exact ⟨m,eq,named_route (day := 1) (k := 3) Arche.Lists.laws past access personal
    (repeated 2 (by decide)) (repeated 3 (by decide)) overlap before.1 before.2 m eq⟩

/-- A single history in which nobody has returned suffices even if we
allow the claimed person and date to be chosen AFTER seeing the data. -/
theorem no_name_rescues :
    ¬∃ (m : Interpretation) (p : Bool) (n : Nat), MatchDay m.q (life false) p n ∧
      Death (life false) p n ∧ Conclusion m .t17 := by
  rintro ⟨m,p,n,eq,dd,h⟩
  have t := (read_day m eq).mp h
  exact Arche.Archive.nobody ⟨p,n,dd,n+2,t.1,t.2.1⟩

/-- Compatibility on the death-and-life coordinate only. Stronger
interpretations of the same named event need at least this much. -/
def Possible17 (I : Type) (L : Life I) :=
  ∃ m i day, MatchDay m.q L i day ∧ Death L i day ∧ Conclusion m .t17

def Possible31 (I : Type) (L : Life I) :=
  ∃ m i day, MatchDay m.q L i day ∧ Death L i day ∧ Conforms m

theorem necessary_part {I : Type} {L : Life I} (a : Possible31 I L) : Possible17 I L := by
  obtain ⟨m,i,t,c,d,h⟩ := a
  exact ⟨m,i,t,c,d,h.2.2 .t17⟩

def earlierOnly (I : Type) : Life I := fun _ t => t = 0
def returnOf {I : Type} (i : I) : Life I := fun p t => t = 0 ∨ p = i ∧ 3 ≤ t

/-- On ANY nonempty domain and for ANY prior choice of a name i, construct
two calendars. The past through the second day is literally identical.
One matches the daily coordinate of an existing full 31-item model.
The other admits no match to 17 for ANY bearer or ANY chosen day. -/
theorem arbitrary_name {I : Type} (i : I) :
    (∀ p t, t ≤ 2 → (returnOf i p t ↔ earlierOnly I p t)) ∧
    Possible31 I (returnOf i) ∧ ¬Possible17 I (earlierOnly I) := by
  obtain ⟨m,p,q,g⟩ := Logos.Creed.inhabited
  refine ⟨?_,⟨m,i,1,?_,?_,p,q,g⟩,?_⟩
  · intro x t le
    unfold returnOf earlierOnly
    exact ⟨fun h => h.elim id (fun v => False.elim (by omega)),Or.inl⟩
  · intro n
    rw [pattern17 (g .t17)]
    simp [returnOf]; omega
  · exact ⟨⟨0,by decide,Or.inl rfl⟩,by simp [returnOf]⟩
  · rintro ⟨s,j,d,eq,_,yes⟩
    have absurdDay : d+2 = 0 := ((read_day s eq).mp yes).2.1
    omega

/-- Any background theory that leaves the calendar free keeps both
extensions. A premise that does constrain the calendar requires a
separate check and is explicitly outside this quantifier. -/
theorem free_background (B : Type) (I : B → Type) (law : B → Prop) (b : B)
    (ok : law b) (there : Arche.Bare.IsThere (I b)) :
    ¬ (∀ a, law a → ∀ L, Possible17 (I a) L) ∧
    ¬ (∀ a, law a → ∀ L, ¬Possible31 (I a) L) := by
  obtain ⟨i,_⟩ := there
  have h := arbitrary_name i
  exact ⟨fun force => h.2.2 (force b ok _),fun no => no b ok _ h.2.1⟩

theorem from_bare_existence :
    ¬(∀ I, Arche.Bare.IsThere I → ∀ L, Possible17 I L) ∧
    ¬(∀ I, Arche.Bare.IsThere I → ∀ L, ¬Possible31 I L) := by
  have h := arbitrary_name ()
  exact ⟨fun force => h.2.2 (force Unit ⟨(),rfl⟩ _),
    fun no => no Unit ⟨(),rfl⟩ _ h.2.1⟩

end Comparison

#print axioms Comparison.projection
#print axioms Comparison.fresh_independent
#print axioms Comparison.alternative
#print axioms Comparison.nonvacuous

#print axioms Comparison.complete_time
#print axioms Comparison.gaps_matter

#print axioms Comparison.named_route
#print axioms Comparison.three_people
#print axioms Comparison.no_name_rescues

#print axioms Comparison.arbitrary_name
#print axioms Comparison.free_background
#print axioms Comparison.from_bare_existence
