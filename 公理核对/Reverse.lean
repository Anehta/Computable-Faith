import Audit

/-!
The reverse question: if the expanded conclusions were already granted,
which additional entries would we need to reconstruct the selected list?
The target intentionally retains the very same predicates as volume V.
-/
namespace Basis.Inventory.Reverse
open Canon.Free JointWitness
open CompleteWork (Cost Further)
open Simeon (HearingRecord)
open LastDay
set_option maxHeartbeats 15000000
set_option maxRecDepth 12000
private def member (i : Cost) : (xs : List Cost) → Decidable (i ∈ xs)
  | [] => isFalse (List.not_mem_nil i)
  | x :: xs =>
    letI : Decidable (i ∈ xs) := member i xs
    decidable_of_iff (i = x ∨ i ∈ xs) List.mem_cons.symm

local instance (i : Cost) (xs : List Cost) : Decidable (i ∈ xs) := member i xs

def accepted (w : HearingRecord) (xs : List Cost) := ∀ i ∈ xs, read w i
def all := order Role.otherMenu
def residue := Role.fewer.map key ++ (bonus .david :: CompleteWork.more.map more)
def context := Role.contexts.map key ++ [bonus .king, bonus .later]

theorem numbers :
    all.length = 113 ∧ residue.length = 31 ∧ context.length = 4 ∧
    residue.Nodup ∧ context.Nodup ∧ residue ⊆ all ∧ context ⊆ all ∧
    (all.filter (fun i : Cost => decide (i ∉ residue ∧ i ∉ context))).length = 78 := by
  refine ⟨rfl,rfl,rfl,by decide,by decide,?_,?_,rfl⟩
  · intro i m
    rcases List.mem_append.mp m with g|g
    · obtain ⟨j,n,rfl⟩ := List.mem_map.mp g
      exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,Role.directCost.2.1 n,rfl⟩))
    rcases List.mem_cons.mp g with rfl|g
    · exact (by decide)
    exact List.mem_append.mpr (.inr (List.mem_append.mpr (.inr g)))
  · simp only [context,Role.contexts,List.map_cons,List.map_nil,List.cons_append,
      List.nil_append,List.cons_subset,List.nil_subset,and_true]
    repeat' first | constructor | decide

/-- Conditional equivalence, making the identification risk explicit. -/
theorem assurance (w : HearingRecord) (f : (reg w).a.Full)
    (a : extra w .david) (b : extra w .king) (c : extra w .later) (d : extra w .death) :
    extra w .assurance ↔ Simeon.goal w ∧ Simeon.prediction w := by
  have o := steady _ _ (Appointment.throne (Appointment.world w.hearing) (f .t21) a)
  exact Simeon.certain w ((classify _ _ _ o).mp ⟨b,c⟩) d

theorem givenBack (w : HearingRecord) (h : target w) :
    extra w .assurance ∧ extra w .death := by
  obtain ⟨d,t,e,l,g⟩ := h.1.2.2
  refine ⟨?_,d,e⟩
  intro n m
  have eq : d = n := Option.some.inj (e.symm.trans m)
  subst n
  exact ⟨_,t,l,g,(h.1.2.1 _).mpr rfl⟩

theorem reign (w : HearingRecord) (h : target w) (d : extra w .david) :
    extra w .king ∧ extra w .later := by
  have o := steady _ _ (Appointment.throne (Appointment.world w.hearing) (h.1.1 .t21) d)
  have a : admits (Appointment.holds (Simeon.previous w)) w.hearing.christ :=
    (classify _ _ _ o).mpr (fun x m => (h.1.2.1 x).mp m)
  exact a

theorem balance (w : HearingRecord) :
    accepted w all ↔ target w ∧ accepted w residue := by
  constructor
  · exact fun h => ⟨Inventory.high _ ((Role.exact _).mp Role.optimum.2.1) w h,
      fun i m => h i (numbers.2.2.2.2.2.1 m)⟩
  rintro ⟨h,r⟩ i m
  rcases List.mem_append.mp m with u|u
  · obtain ⟨k,n,rfl⟩ := List.mem_map.mp u
    exact (Role.readOther _).mpr ⟨h.1.1,fun j l =>
      r (key j) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,l,rfl⟩)))⟩ k n
  rcases List.mem_append.mp u with b|b
  · have d : extra w .david := r (bonus .david) (by decide)
    obtain ⟨k,_,rfl⟩ := List.mem_map.mp b
    cases k with
    | david => exact d
    | king => exact (reign _ h d).1
    | later => exact (reign _ h d).2
    | assurance => exact (givenBack _ h).1
    | death => exact (givenBack _ h).2
  exact r _ (List.mem_append.mpr (.inr (List.mem_cons_of_mem _ b)))

/- Countermodels. One register can carry two differently named thrones
with identical occupants. One service can establish the existential voice
condition even if a specified different service lacks a feature. -/
variable (v : Setting) (i : Cost)

abbrev world : Seven.World where
  b := {
    v := v
    R := Bool
    X := v.a.P
    candidate := v.a.jesus
    m := fun _ => true
    person := id
    other := fun _ _ => some v.a.jesus
    authority := fun p _ => i ≠ more .right ∨ p = v.a.jesus
    reply := fun _ => False }
  david := decide (i ≠ bonus .david)
  song := decide (i ≠ bonus .david ∧ i ≠ more .song)

abbrev duty (n : Nat) :=
  (i ≠ more (.work .initial) ∨ n ≠ v.a.ascent) ∧
  (i ≠ more (.work .tenure) ∨ n ≠ v.a.ascent+1)

abbrev story : Threefold.Record where
  world := world v i
  Service := Bool
  mission := true
  empowered _ m := i ≠ more (.work .strength) ∨ m = false
  mandated _ m := i ≠ more (.work .commission) ∨ m = false
  delivered _ m := i ≠ more (.work .teaching) ∨ m = false
  priest _ := duty v i

abbrev book : HearingRecord :=
  ⟨⟨⟨story v i,fun _ _ => False,fun _ => False⟩,fun p => p = v.a.jesus⟩,some 2,fun _ _ => True⟩

theorem holder (f : v.a.Full) (r : Bool) (t) (m : v.a.ascent ≤ t) :
    Fusion.roll (world v i).b r t = some v.a.jesus := by
  cases r <;> simp [Fusion.roll,world,f .t21 t m]

theorem conclusions (f : v.a.Full) (a : v.a.lord v.a.jesus) : target (book v i) := by
  refine ⟨⟨f,fun _ => Iff.rfl,2,1,rfl,by decide,trivial⟩,
    ⟨⟨false,.inr rfl,.inr rfl,.inr rfl⟩,?_,v.a.ascent,holder v i f _⟩,
    a,fun _ _ => .inr rfl⟩
  refine ⟨v.a.ascent+2,fun n g => ?_⟩
  change v.a.ascent + 2 ≤ n at g
  exact ⟨.inr (by omega),.inr (by omega)⟩

theorem five (f : v.a.Full) (j) (n : i ≠ bonus j) : extra (book v i) j := by
  have e : eligible (Appointment.seat (world v i)) v.a.jesus := by
    apply (criterion _ _).mpr
    intro t
    exact ⟨t+v.a.ascent,by omega,holder v i f _ _ (by omega)⟩
  cases j with
  | david => exact decide_eq_true n
  | king => exact fun p h => (show p = v.a.jesus from h).symm ▸ e.1
  | later => exact fun p h => (show p = v.a.jesus from h).symm ▸ e.2
  | death => exact ⟨2,rfl⟩
  | assurance =>
    intro d h
    have y : 2 = d := Option.some.inj h
    subst d
    exact ⟨v.a.jesus,1,by decide,trivial,rfl⟩

theorem seven (j) (n : i ≠ more j) : CompleteWork.newPay (book v i) j := by
  cases j with
  | song =>
    change decide (i ≠ bonus .david ∧ i ≠ more .song) = decide (i ≠ bonus .david)
    simp [n]
  | right => exact fun _ _ _ _ => .inl n
  | work k =>
    cases k with
    | strength | commission | teaching => exact .inl n
    | initial =>
      exact ⟨.inl n,.inr (Nat.ne_of_lt (Nat.lt_succ_self _))⟩
    | tenure =>
      intro t m _ _
      change v.a.ascent ≤ t at m
      exact ⟨.inr (by omega),.inl n⟩

theorem preserves (f : v.a.Full)
    (c : ∀ k ∈ Role.otherMenu, i ≠ key k → Role.check v k) :
    ∀ j ∈ all, j ≠ i → read (book v i) j := by
  intro j m n
  rcases List.mem_append.mp m with a|a
  · obtain ⟨k,u,rfl⟩ := List.mem_map.mp a
    exact c k u (Ne.symm n)
  rcases List.mem_append.mp a with b|b
  · obtain ⟨k,_,rfl⟩ := List.mem_map.mp b
    exact five _ _ f k (Ne.symm n)
  obtain ⟨k,_,rfl⟩ := List.mem_map.mp b
  exact seven _ _ k (Ne.symm n)

open Variant

/-- The Lordship of Jesus and the Spirit need not entail the general
terminology rule #82. The Father can lack this particular predicate. -/
abbrev limited : Setting := {base with a := {base.a with lord := fun p => p ≠ F}}

theorem limitedFull : limited.a.Full := by
  intro t
  have h := Role.baseTrue t
  cases t <;> try exact h
  refine ⟨(by decide : S ≠ F),(by decide : S ≠ F),(by decide : S ≠ J),?_⟩
  rintro ⟨p,_,u⟩
  exact (by decide : J ≠ S) ((u J (by decide : J ≠ F)).trans (u S (by decide : S ≠ F)).symm)

theorem limitedOther (k) (n : k ≠ Key.lordName) : Role.check limited k := by
  have a := Role.every k
  by_cases t : k = .meet
  · subst k
    intro q j
    apply (show Source.four base from a) q
    cases j with
    | actual r => exact @Source.Test.actual base.a r
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns base.a x y
    | offers x y => exact @Source.Test.offers base.a x y
  cases k <;> rename_i b <;> cases b <;> first | exact a | contradiction

theorem earlier (k) (m : k ∈ Role.fewer) :
    ∃ u : Setting, u.a.Full ∧ u.a.lord u.a.jesus ∧ ¬Role.check u k ∧
      ∀ j ∈ Role.otherMenu, j ≠ k → Role.check u j := by
  by_cases n : k = .lordName
  · subst k
    refine ⟨limited,limitedFull,(by decide : J ≠ F),?_,fun j _ d => limitedOther j d⟩
    intro h
    exact (h F (limitedFull .t25).1.1) rfl
  obtain ⟨u,f,z,c⟩ := Role.missingOther k m
  exact ⟨u,f,c .lordName (by decide) (Ne.symm n) _ (f .t25).2.1.1,z,c⟩

theorem omission (j : Further) : ¬ read (book base (more j)) (more j) := by
  intro h
  cases j with
  | song =>
    exact Bool.false_ne_true h
  | right =>
    have bad := h F (Role.baseTrue .t25).1.1 i1 (.inr rfl)
    exact (by decide : F ≠ J) (bad.resolve_left (fun u => u rfl))
  | work k =>
    cases k with
    | strength | commission | teaching =>
      exact (by decide : true ≠ false) (h.resolve_left (fun u => u rfl))
    | initial => exact h.1.elim (fun u => u rfl) (fun u => u rfl)
    | tenure =>
      have u := h 6 (Nat.le_refl _) ⟨.inl (by decide),.inr (by decide)⟩
        ((Role.baseTrue .t18).2 7 (by decide)).2
      exact u.2.elim (fun a => a rfl) (fun a => a rfl)

theorem counter (k) (m : k ∈ residue) :
    ∃ w, target w ∧ ¬read w k ∧ ∀ j ∈ all, j ≠ k → read w j := by
  rcases List.mem_append.mp m with g|g
  · obtain ⟨i,n,rfl⟩ := List.mem_map.mp g
    obtain ⟨u,f,l,z,c⟩ := earlier i n
    exact ⟨_,conclusions u (key i) f l,z,preserves u (key i) f
      (fun j b t => c j b (by rintro rfl; exact t rfl))⟩
  refine ⟨_,conclusions base k Role.baseTrue trivial,?_,
    preserves base k Role.baseTrue (fun j _ _ => Role.every j)⟩
  rcases List.mem_cons.mp g with rfl|g
  · exact fun h => Bool.false_ne_true h
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp g
  exact omission j

/-- An exact lower bound on the additional information required in
the reverse direction, even if every other selected entry is available. -/
theorem exactReverse (xs) (sub : xs ⊆ all) :
    (∀ w, target w → accepted w xs → accepted w all) ↔ residue ⊆ xs := by
  constructor
  · intro r k m
    obtain ⟨w,g,n,h⟩ := counter k m
    apply Classical.byContradiction
    intro d
    exact n (r w g (fun _ p => h _ (sub p) (by rintro rfl; exact d p)) k
      (numbers.2.2.2.2.2.1 m))
  exact fun p w g h => (balance w).mpr ⟨g,fun _ b => h _ (p b)⟩

theorem lower (xs) (sub : xs ⊆ all)
    (h : ∀ w, target w → accepted w xs → accepted w all) : 31 ≤ xs.length := by
  rw [←numbers.2.1]
  exact (Canon.compare numbers.2.2.2.1 ((exactReverse xs sub).mp h)).1

/-- Each of the 78 unmarked claims really follows from the targets
alone. This is about material implication, not about explanatory order. -/
theorem direct (w : HearingRecord) (h : target w) (k)
    (m : k ∈ all) (a : k ∉ residue) (b : k ∉ context) : read w k := by
  rcases List.mem_append.mp m with e|e
  · obtain ⟨j,n,rfl⟩ := List.mem_map.mp e
    rcases List.mem_cons.mp n with rfl|n
    · exact Role.also _ h.1.1
    obtain ⟨p,q⟩ := (Role.fixedMem _).mp n
    have z : j ∉ Role.extras := fun u =>
      a (List.mem_append.mpr (.inl (List.mem_map.mpr
        ⟨j,List.mem_filter.mpr ⟨u,decide_eq_true q⟩,rfl⟩)))
    have l : j ∉ Role.contexts := fun u =>
      b (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,u,rfl⟩)))
    exact Role.restore j p (by simp [Role.mark,z,l]) _ h.1.1
  rcases List.mem_append.mp e with d|d
  · obtain ⟨j,_,rfl⟩ := List.mem_map.mp d
    cases j with
    | david => exact (a (by decide)).elim
    | king | later => exact (b (by decide)).elim
    | assurance => exact (givenBack _ h).1
    | death => exact (givenBack _ h).2
  exact (a (List.mem_append.mpr (.inr (List.mem_cons_of_mem _ d)))).elim

def old (w : HearingRecord) :=
  ∀ i ∈ CompleteWork.bill true, CompleteWork.pay true w i

theorem previous (w : HearingRecord) (h : old w) :
    Plain.accepts (reg w) Plain.plan :=
  fun i m => h (key i) (List.mem_append.mpr (.inl
    (List.mem_map.mpr ⟨.inl i,List.mem_append.mpr (.inl
      (List.mem_map.mpr ⟨i,m,rfl⟩)),rfl⟩)))

/-- The old 120 scheme implies the new 114 one, not conversely. -/
theorem comparison :
    (∀ w, old w → accepted w all) ∧ ∃ w, accepted w all ∧ ¬old w := by
  constructor
  · intro w p j m
    rcases List.mem_append.mp m with a|a
    · obtain ⟨k,n,rfl⟩ := List.mem_map.mp a
      exact Role.strict.1 _ (Role.before _ (previous w p)) k n
    rcases List.mem_append.mp a with b|b
    · obtain ⟨k,n,rfl⟩ := List.mem_map.mp b
      exact p (bonus k) (List.mem_append.mpr (.inl
        (List.mem_map.mpr ⟨.inr k,List.mem_append.mpr (.inr
          (List.mem_map.mpr ⟨k,n,rfl⟩)),rfl⟩)))
    obtain ⟨k,n,rfl⟩ := List.mem_map.mp b
    exact p (more k) (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨k,n,rfl⟩)))
  obtain ⟨u,s,no⟩ := Role.strictlyWeaker.2
  have r := Role.strict.1 _ s
  refine ⟨book u (key .via),?_,fun p => no (previous _ p)⟩
  intro j m
  by_cases e : j = key .via
  · subst j; exact r .via (by decide)
  exact preserves u (key .via) (Role.optimum.2.1 _ r) (fun i z _ => r i z) _ m e

end Basis.Inventory.Reverse
