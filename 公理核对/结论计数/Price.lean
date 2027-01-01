import Tally

/-! Price of the 41 projected questions.
The dropped past constraint still has a job to do for judgment at the
appointed date. Its place can be taken by the old timing constraint.
All cardinality results have the same finite vocabulary and A0 convention
as Scope.positive. -/
namespace Basis.Inventory.Conclusions.Costs
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene pay)
open Scope (k f Ticket)
open Hope Hope.History Variant
set_option maxHeartbeats 26000000
set_option maxRecDepth 18000

abbrev priceOf (xs : List Claim) :=
  Canon.Enough (law pay) (actual (fun s => agrees s xs))
abbrev shortInputs := includeA0 (Scope.menu false)

theorem exceptLast (s : Scene) (w : Waiting.goal s) (i : Claim)
    (diff : i ≠ .welcome) : holds s i := by
  rcases w with ⟨⟨⟨a,b,c⟩,⟨d,e,f⟩,g,h⟩,j,k,l,m,n⟩
  cases i with
  | original i => exact a i
  | christ => exact b
  | seen => exact c
  | voice => exact d
  | priest => exact e
  | king => exact f
  | lord => exact g
  | authority => exact h
  | past => exact j
  | future => exact k
  | opening => exact l
  | appears => exact m
  | finalOne => exact n
  | welcome => contradiction

theorem short : priceOf consequences shortInputs := by
  intro w a
  obtain ⟨z,h⟩ := Scope.literal.1 w a
  refine ⟨z,fun i m => exceptLast _ h i ?_⟩
  rintro rfl
  exact (by decide : Claim.welcome ∉ consequences) m

theorem complete (s : Scene) (h : agrees s consequences) (p : holds s .past) :
    Waiting.goal s := by
  have a (i) : holds s (.original i) :=
    h _ ((inConsequences _).mpr (by simp [omitted]))
  exact ⟨⟨⟨a,h .christ (by decide),h .seen (by decide)⟩,
    ⟨h .voice (by decide),h .priest (by decide),h .king (by decide)⟩,
    h .lord (by decide),h .authority (by decide)⟩,p,h .future (by decide),
    h .opening (by decide),(references s).2.2 (a .t19),h .finalOne (by decide)⟩

theorem upgrade {xs} (h : Canon.Enough pay (fun s => agrees s consequences) xs) :
    Scope.enough false (f .past :: xs) := by
  intro s u
  exact ⟨complete s (h s (fun _ m => u _ (List.mem_cons_of_mem _ m)))
    (u _ (List.mem_cons_self _ _)),nofun⟩

abbrev z := f .past
abbrev v : Setting := { Scope.Cases.v z with a := { (Scope.Cases.v z).a with
  ascent := 10
  ascends := fun p _ => p = J
  seat := fun p _ => p = J
  throne := fun t => if 10 ≤ t then some J else none
  judges := fun _ _ => False }}

theorem seatV : occupied v := ⟨J,10,fun _ h => if_pos h⟩

theorem old (j) (q : j ≠ Key.arrive) : Role.check v j := by
  have r := Scope.Cases.earlier z j (by simp [z,f,k]) (fun _ => by decide)
  by_cases t : j = .meet
  · subst j
    intro w m
    apply (show Source.four (Scope.Cases.v z) from r) w
    cases m with
    | actual a => exact @Source.Test.actual (Scope.Cases.v z).a a
    | positive _ l => exact .positive _ l
    | discerns x y => exact @Source.Test.discerns (Scope.Cases.v z).a x y
    | offers x y => exact @Source.Test.offers (Scope.Cases.v z).a x y
  by_cases h1 : j = .ascentRecord
  · subst j; exact rfl
  by_cases h2 : j = .honor
  · subst j; exact id
  by_cases h3 : j = .installation
  · subst j; exact fun _ => rfl
  by_cases h4 : j = .returnPledge
  · subst j; exact fun _ => (by decide : z ≠ f .observation)
  by_cases h5 : j = .jurisdiction
  · subst j; intro p e; change none = some p at e; contradiction
  by_cases h6 : j = .afterThird
  · subst j; exact (by decide : 5 ≤ 10)
  by_cases h7 : j = .succession
  · subst j
    intro p t d e _
    change 10 ≤ t at d
    change (if 10 ≤ t then some J else none) = some p at e
    rw [if_pos d] at e
    exact (if_pos (Nat.le.step d)).trans e
  cases j <;> rename_i u <;> cases u <;> first | exact r | contradiction

theorem later (j) (m : j ≠ Waiting.Add.past) :
    Waiting.asks v (Scope.Cases.x z) j := by
  have a := Scope.Cases.later z j (by simp [z,f,Ne.symm m])
  cases j <;> first | exact a | contradiction

theorem counter :
    ∃ s, ¬holds s (.original .t20) ∧ ∀ i, i ≠ k .arrive → i ≠ f .past → pay s i := by
  have go (u : Setting) (x : Extra u.a) (w : occupied u) (bad : ¬u.a.goal .t20)
      (a : ∀ j, j ≠ Key.arrive → Role.check u j)
      (d : ∀ j, j ≠ Waiting.Add.past → Waiting.asks u x j) :
      ∃ s, ¬holds s (.original .t20) ∧ ∀ i, i ≠ k .arrive → i ≠ f .past → pay s i := by
    obtain ⟨r,e,_,o⟩ := occupant u w
    subst u
    refine ⟨⟨CompleteWork.add r,x⟩,bad,?_⟩
    intro i h g
    rcases i with ((j|j)|j)|j
    · exact a j (fun y => h (congrArg k y))
    · exact (CompleteWork.preserved _ j).mpr (o j)
    · exact CompleteWork.other r j
    · exact d j (fun y => g (congrArg f y))
  exact go v _ seatV (fun g => g.1 i0) old later

theorem needed {xs} (h : Canon.Enough pay (fun s => agrees s consequences) xs) :
    k .arrive ∈ xs ∨ f .past ∈ xs := by
  apply Classical.byContradiction
  intro n
  obtain ⟨s,t,u⟩ := counter
  apply t
  apply h s _ _ (by decide : Claim.original .t20 ∈ consequences)
  intro i m
  exact u i (by rintro rfl; exact n (.inl m)) (by rintro rfl; exact n (.inr m))

private def byEquality {α : Type} [DecidableEq α] (x : α) (ys : List α) :
    Decidable (x ∈ ys) := inferInstance
local instance memTicket (x : Ticket) (ys : List Ticket) :
    Decidable (x ∈ ys) := byEquality x ys

theorem floorBound (p : Bool) (xs)
    (h : Canon.Enough pay (fun s => agrees s consequences) xs)
    (a : Scope.enough p (f .past :: xs)) :
    (Scope.menu p).length ≤ xs.length := by
  apply Nat.le_of_not_lt
  intro lt
  have g := (Canon.compare (Scope.sizes p).2.1 (Scope.allNeeded a)).2
    (by rw [List.length_map,List.length_cons]; exact lt)
  rw [List.map_cons] at g
  rcases needed h with r|r
  · have a : k .arrive ∈ (f .past :: xs.map Scope.normalized) :=
      List.mem_cons_of_mem _ (List.mem_map.mpr ⟨k .arrive,r,rfl⟩)
    exact (by cases p <;> decide : k .arrive ∉ Scope.menu p) (g.mem_iff.mp a)
  · have b := g.nodup_iff.mpr (Scope.sizes p).2.1
    exact (List.nodup_cons.mp b).1 (List.mem_map.mpr ⟨f .past,r,rfl⟩)

theorem lower (xs) (h : Canon.Enough pay (fun s => agrees s consequences) xs) :
    (Scope.menu false).length ≤ xs.length := floorBound false xs h (upgrade h)

theorem minimumInputs :
    shortInputs.length = 121 ∧ priceOf consequences shortInputs ∧
    ∀ xs, priceOf consequences xs → 121 ≤ xs.length := by
  exact ⟨rfl,short,(minimum ((normal _ _ _).mp short) lower).2.2⟩

theorem drop113 : inputs.erase (some (k .received)) = shortInputs := by rfl

theorem eachSmaller (i : Claim) :
    ∃ xs, List.length xs < 122 ∧ xs ⊆ inputs ∧
      Canon.Enough (law pay) (actual (fun s => holds s i)) xs := by
  by_cases t : i = .welcome
  · subst i
    refine ⟨includeA0 [k .received],by decide,?_,(normal _ _ _).mpr (fun _ a =>
        a _ (List.mem_cons_self _ _))⟩
    intro j m
    simp [includeA0] at m
    rcases m with rfl|rfl
    · exact List.mem_cons_self _ _
    exact List.mem_cons_of_mem _ (List.mem_map.mpr ⟨k .received,by decide,rfl⟩)
  refine ⟨shortInputs,by decide,?_,?_⟩
  · rw [← drop113]
    exact (List.erase_sublist _ _).subset
  intro w a
  obtain ⟨z,h⟩ := Scope.literal.1 w a
  exact ⟨z,exceptLast _ h i t⟩

theorem minimumFor38 (xs) : priceOf small xs ↔ priceOf consequences xs := by
  constructor
  · intro p w a
    obtain ⟨z,h⟩ := p w a
    exact ⟨z,restore _ h⟩
  · intro p w a
    obtain ⟨z,h⟩ := p w a
    exact ⟨z,fun i m => h i ((inSmall _).mp m).1⟩

/-- T31 gives a conditional promise. Asking that it actually apply to
at least one welcomed person uses the extra premise. This application
is not an additional item in the original list of questions. -/
def beneficiary (s : Scene) : Prop :=
  ∃ i, (data s).welcomed i ∧
    ∀ t, (data s).beginning ≤ t → (data s).Future i t

def withBeneficiary (s : Scene) := agrees s consequences ∧ beneficiary s

theorem witnessIff (s) (a : agrees s consequences) :
    beneficiary s ↔ holds s .welcome := by
  refine ⟨fun ⟨i,t,_⟩ => ⟨i,t⟩,?_⟩
  rintro ⟨i,r⟩
  exact ⟨i,r,(a (.original .t31) (by decide)).2.1 i r⟩

theorem gap : ∃ s, Scope.paid s (Scope.menu false) ∧
    agrees s consequences ∧ ¬beneficiary s := by
  obtain ⟨s,a,u,b⟩ := Scope.Cases.noWelcome
  have q := ((normal _ _ _).mp short) s a
  exact ⟨s,a,q,fun e => b ((witnessIff s q).mp e)⟩

theorem witnessPrice :
    Canon.Enough (law pay) (actual withBeneficiary) inputs ∧
    ∀ xs, Canon.Enough (law pay) (actual withBeneficiary) xs → 122 ≤ xs.length := by
  have a : Canon.Enough pay withBeneficiary (Scope.menu true) := by
    intro s h
    exact ⟨((normal _ _ _).mp substance.1) s h,Scope.welcomed s (Scope.high true s h)⟩
  have d (xs) (t : Canon.Enough pay withBeneficiary xs) :
      (Scope.menu true).length ≤ xs.length := by
    have b : Canon.Enough pay (fun s => agrees s consequences) xs := fun s g => (t s g).1
    apply floorBound true xs b
    intro s u
    have q := t s (fun _ m => u _ (List.mem_cons_of_mem _ m))
    exact ⟨complete s q.1 (u _ (List.mem_cons_self _ _)),fun _ => (witnessIff s q.1).mp q.2⟩
  exact ⟨(minimum a d).1,(minimum a d).2.2⟩

end Basis.Inventory.Conclusions.Costs
