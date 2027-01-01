import Minimum144
/-! Counting results with no input assumptions in the cross-implication
test. The additional answers do not make any of the previous 38
indispensable entries dispensable. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Outputs
open Conclusions (agrees consequences small)
open Conclusions.Separate (exampleFor)
noncomputable section

abbrev Question := Sum Claim Topic
abbrev oldQ : Claim → Question := .inl
abbrev newQ : Topic → Question := .inr
def joined (l : List Claim) := l.map oldQ ++ topics.map newQ
def questions := joined consequences
def base := joined small
def result (m : Model) : Question → Prop
  | .inl i => holds m.s i
  | .inr j => answer m.s m.r j
def satisfied (m : Model) (xs : List Question) := ∀ j ∈ xs, result m j
def enough (xs : List Question) := Canon.Enough result counted xs

theorem both (m : Model) (l : List Claim) :
    satisfied m (joined l) ↔ agrees m.s l ∧ eight m := by
  constructor
  · intro h
    exact ⟨fun i u => h (oldQ i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,u,rfl⟩))),
      fun q => h (newQ q) (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨q,topicListed q,rfl⟩)))⟩
  · rintro ⟨h,g⟩ i u
    rcases List.mem_append.mp u with a|a
    · obtain ⟨i,m,rfl⟩ := List.mem_map.mp a
      exact h i m
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp a
    exact g j

theorem exactList (m : Model) : counted m ↔ satisfied m questions := (both _ _).symm

theorem rebuild (m : Model) : counted m ↔ satisfied m base := by
  rw [base,both]
  exact ⟨fun h => ⟨fun j t => h.1 j ((Conclusions.inSmall _).mp t).1,h.2⟩,
    fun h => ⟨Conclusions.restore _ h.1,h.2⟩⟩

theorem counts : questions.length = 49 ∧ questions.Nodup ∧ base.length = 46 ∧ base.Nodup :=
  ⟨rfl,by decide,rfl,by decide⟩

def assign (s : Scene) (q : Option Topic) : Record s where
  rests x := x = name s ∧ q ≠ some .credentials
  covenant _ := True
  call _ := False
  written _ := False
  attends _ _ := q ≠ some .meeting
  changed _ _ := q ≠ some .renewal
  clothed _ _ := q ≠ some .lasting
  belongs _ := False
  adopted _ := q ≠ some .family
  heir _ := True
  pleads _ := q ≠ some .judgement
  condemned _ := False
  serves _ _ := q ≠ some .service
  loves _ _ _ := q ≠ some .charity

/-- In the test of the earliest date, allow an earlier meeting as
well as the one on the appointed date. The new meeting assertion is
then true even when the appointed date is not the earliest. -/
abbrev scene (z : Claim) : Scene :=
  {exampleFor z with x := {(exampleFor z).x with
    personal := fun _ _ t => 4 ≤ t ∨ z = .opening}}

theorem prior (z) (m : z ∈ small) (i) : holds (scene z) i ↔ z ≠ i := by
  have g := Conclusions.Separate.each z (List.mem_append.mpr (.inl m)) i
  cases i <;> try exact g
  case opening =>
    constructor
    · intro a e
      exact (by decide : ¬4 ≤ 3) (a.2 3 ⟨true,trivial,.inr e,fun _ _ =>
        ⟨trivial,fun ⟨_,p⟩ => p⟩⟩)
    · intro e
      refine ⟨⟨true,trivial,.inl (Nat.le_refl _),fun _ _ => ⟨trivial,fun ⟨_,p⟩ => p⟩⟩,?_⟩
      rintro _ ⟨_,_,t,_⟩
      exact t.resolve_right e
  case finalOne =>
    refine ⟨fun _ e => ((Conclusions.inSmall _).mp m).2
      (e ▸ (by decide : Claim.finalOne ∈ Conclusions.redundant)),fun _ => ?_⟩
    refine ⟨Canon.Free.Construct.J,⟨fun _ => ⟨rfl,trivial⟩,5,
      (Conclusions.Separate.time z).2.2,true,trivial,.inl (by decide),?_⟩,?_⟩
    · exact fun _ _ => ⟨trivial,fun ⟨_,g⟩ => g⟩
    · intro p h
      exact Option.some.inj (show some p = some Canon.Free.Construct.J from (h.1 0).1)

theorem compatible (z) (m : z ∈ small) : eight ⟨scene z,assign (scene z) none⟩ := by
  have n : z ≠ .welcome := fun e => (Conclusions.inConsequences _).mp
    ((Conclusions.inSmall _).mp m).1 (e ▸ (by decide : Claim.welcome ∈ Conclusions.omitted))
  intro i
  cases i with
  | credentials => exact fun _ => ⟨fun a => a.1.1,fun e => ⟨⟨e,nofun⟩,trivial⟩⟩
  | meeting => exact ⟨⟨true,n⟩,fun _ _ => ⟨nofun,trivial,.inl (Nat.le_refl _)⟩⟩
  | renewal => exact fun _ _ => ⟨nofun,fun _ _ => trivial⟩
  | lasting | service => exact fun _ _ _ _ => nofun
  | family => exact fun _ _ => ⟨nofun,trivial⟩
  | judgement => exact fun _ _ => ⟨nofun,id⟩
  | charity => exact fun _ _ _ _ _ _ _ => ⟨nofun,nofun⟩

abbrev whole := Trials.scene none false true
abbrev leaveOut (i : Topic) : Model := ⟨whole,assign whole (some i)⟩
theorem allEarlier (i : Topic) : Scope.purpose true (leaveOut i).s :=
  Scope.high true _ (fun j _ => Trials.good none j)

theorem isolate (q i : Topic) :
    answer (leaveOut q).s (leaveOut q).r i ↔ q ≠ i := by
  have u : received whole Variant.i1 := .inl rfl
  have v : received whole Variant.i0 := .inr ⟨rfl,.inl rfl⟩
  have a := (project (high (Trials.exampleAt none) (fun j _ => Trials.twoPeople.1 j))).2
  cases i with
  | credentials =>
    refine ⟨fun h e => ((h (name whole)).mpr rfl).1.2 (congrArg some e),?_⟩
    intro n x
    exact ⟨fun z => z.1.1,fun e => ⟨⟨e,fun k => n (Option.some.inj k)⟩,trivial⟩⟩
  | meeting =>
    exact ⟨fun h e => (h.2 _ u).1 (congrArg some e),fun n =>
      ⟨⟨_,u⟩,fun x y => ⟨fun k => n (Option.some.inj k),((a .meeting).2 x y).2⟩⟩⟩
  | renewal =>
    exact ⟨fun h e => (h _ u).1 (congrArg some e),fun n x y =>
      ⟨fun k => n (Option.some.inj k),(a .renewal x y).2⟩⟩
  | lasting | service =>
    exact ⟨fun h e => h _ u _ (Nat.le_refl _) (congrArg some e),
      fun n _ _ _ _ k => n (Option.some.inj k)⟩
  | family =>
    exact ⟨fun h e => (h _ (.inr u)).1 (congrArg some e),
      fun n _ _ => ⟨fun k => n (Option.some.inj k),trivial⟩⟩
  | judgement =>
    exact ⟨fun h e => (h _ (.inr u)).1 (congrArg some e),
      fun n _ _ => ⟨fun k => n (Option.some.inj k),id⟩⟩
  | charity =>
    exact ⟨fun h e => (h _ _ Trials.n01 v u _ (Nat.le_refl _)).1 (congrArg some e),
      fun n _ _ _ _ _ _ _ => ⟨fun k => n (Option.some.inj k),fun k => n (Option.some.inj k)⟩⟩

theorem alone (z) (m : z ∈ base) :
    ∃ v : Model, ¬result v z ∧ ∀ i, i ≠ z → result v i := by
  rcases List.mem_append.mp m with a|a
  · obtain ⟨i,u,rfl⟩ := List.mem_map.mp a
    refine ⟨⟨scene i,assign (scene i) none⟩,fun b => (prior i u i).mp b rfl,?_⟩
    rintro (j|j) e
    · exact (prior i u j).mpr (fun d => e (congrArg oldQ d.symm))
    exact compatible i u j
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp a
  refine ⟨leaveOut i,fun a => (isolate i i).mp a rfl,?_⟩
  rintro (j|j) e
  · exact (Conclusions.unfoldTarget _).mp (allEarlier i) _ (Conclusions.inList j)
  exact (isolate i j).mpr (fun d => e (congrArg newQ d.symm))

theorem exactly (xs) : enough xs ↔ base ⊆ xs := by
  constructor
  · intro h z m
    apply Classical.byContradiction
    intro d
    obtain ⟨s,g,f⟩ := alone z m
    exact g ((rebuild _).mp (h s (fun i t => f i (by rintro rfl; exact d t))) z m)
  exact fun e s t => (rebuild _).mpr (fun _ m => t _ (e m))

theorem minimum46 : enough base ∧
    ∀ xs, enough xs → 46 ≤ xs.length ∧ (xs.length = 46 → xs.Perm base) := by
  refine ⟨(exactly _).mpr (fun _ t => t),?_⟩
  intro xs t
  have cmp := Canon.compare counts.2.2.2 ((exactly xs).mp t)
  exact ⟨cmp.1,fun e => cmp.2 (Nat.le_of_eq e)⟩

theorem noOldInputs (q : Topic) (xs : List Scope.Ticket) :
    ¬Canon.Enough pay (fun m => answer m.s m.r q) (xs.map old) := by
  intro h
  have g : answer (leaveOut q).s (leaveOut q).r q := h (leaveOut q) (by
    intro j t
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp t
    exact Trials.good none i)
  exact (isolate q q).mp g rfl

end
end Outputs
end Basis.Inventory.Edition
