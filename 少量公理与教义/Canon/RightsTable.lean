import Canon.DoctrineOnly

/-! The part of a minimal choice that concerns titles and authority
has exactly 28 possible forms. The only interface with the old catalog
is whether the old answer to no. 22 has to be supplied. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

open Links (within)
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000
set_option synthInstance.maxSize 4096

structure Cell where
  mode : Policy
  given22 : Bool
  chosen : Pack
  deriving DecidableEq, Repr

def skipEffects (r : Pack) : Pack :=
  (r.1,r.2.1,r.2.2.filter fun k => decide (k ∉ effect))
def aCell (r : Pack) : Cell := ⟨plain,true,r⟩
def uCell (r : Pack) : Cell := ⟨common,false,r⟩
def bCell (r : Pack) : Cell :=
  ⟨natural,decide (Key.title ∉ r.2.2),skipEffects r⟩

def usual := (Links.rows true).map aCell
def passing := ((Links.rows true).filter fun r => decide (Key.title ∈ r.2.2)).map uCell
def grounded := (Links.rows true).map bCell
def cells := usual ++ passing ++ grounded

def weaker (a b : Policy) :=
  (a.share = true → b.share = true) ∧ (a.inherent = true → b.inherent = true)
def fits (c : Cell) (b : Policy) (xs : Selection) (r : Pack) :=
  weaker c.mode b ∧ (c.given22 = true → Choice.item .t22 ∈ xs) ∧ within c.chosen r
def includes (c d : Cell) :=
  weaker c.mode d.mode ∧ (c.given22 = true → d.given22 = true) ∧ within c.chosen d.chosen

instance (a b : Policy) : Decidable (weaker a b) := by unfold weaker;infer_instance
instance (a b : Cell) : Decidable (includes a b) := by unfold includes;infer_instance

theorem breakdown :
    usual.length = 12 ∧ passing.length = 4 ∧ grounded.length = 12 ∧
    cells.length = 28 ∧ cells.Nodup := by decide

theorem checked : ∀ c ∈ cells,
    Links.clean c.chosen ∧ c.chosen.2.2 ⊆ Court.further ∧
    (c.given22 = true ∨ ((c.mode.share = true ∨ c.mode.inherent = true) ∧
      Key.title ∈ c.chosen.2.2)) ∧
    (∃ q ∈ Links.rows true, within q (add c.mode c.chosen)) := by decide

theorem incomparable : ∀ c ∈ cells, ∀ d ∈ cells, includes c d → c = d := by decide

theorem transitive {p q r : Pack} (a : within p q) (b : within q r) : within p r :=
  ⟨List.Subset.trans a.1 b.1,List.Subset.trans a.2.1 b.2.1,List.Subset.trans a.2.2 b.2.2⟩

theorem monotone {a b : Policy} {p q : Pack} (ab : weaker a b)
    (sub : within p q) : within (add a p) (add b q) := by
  obtain ⟨i,j,k⟩ := sub
  by_cases u : a.inherent = true
  · simp only [add,u,ab.2 u,if_true]
    exact ⟨i,j,fun _ x => (List.mem_append.mp x).elim
      (fun e => List.mem_append_left _ e) (fun e => List.mem_append_right _ (k e))⟩
  · rw [add,if_neg u]
    have h := unchanged b q
    exact ⟨by rw [h.1];exact i,by rw [h.2.1];exact j,List.Subset.trans k h.2.2⟩

theorem takeEffect (p r : Pack) (b : Policy) (sub : within p (add b r)) :
    within (skipEffects p) r := by
  unfold add at sub
  split at sub
  · refine ⟨sub.1,sub.2.1,?_⟩
    intro k hk
    obtain ⟨mem,out⟩ := List.mem_filter.mp hk
    exact (List.mem_append.mp (sub.2.2 mem)).resolve_left (of_decide_eq_true out)
  · exact ⟨sub.1,sub.2.1,fun _ hk => sub.2.2 (List.mem_filter.mp hk).1⟩

theorem hasTitle (p : Pack) (h : Aim true p) (title : Key.title ∈ p.2.2) :
    ∃ q ∈ Links.rows true, within q p ∧ Key.title ∈ q.2.2 := by
  obtain ⟨n,listed,w⟩ := (Links.someName p).mpr h.1
  let t : Pack := ([],[],Links.call)
  have mem : t ∈ Links.titles := by decide
  have sub : within t p :=
    ⟨List.nil_subset _,List.nil_subset _,List.cons_subset.mpr ⟨title,h.2.2 rfl⟩⟩
  let z := Links.both (Links.both n t) (Links.extra true)
  have ez : within (Links.extra true) p :=
    ⟨List.nil_subset _,List.nil_subset _,h.2.2 rfl⟩
  have self : within z z := by simp [within]
  have mid := ((Links.meet _ _ _).mp ((Links.meet _ _ _).mp self).1).2.2.2
  exact ⟨z,List.mem_flatMap.mpr ⟨n,listed,List.mem_map_of_mem _ mem⟩,
    (Links.meet _ _ _).mpr ⟨(Links.meet _ _ _).mpr ⟨w,sub⟩,ez⟩,
    mid (by decide)⟩

theorem cellRule (b : Policy) (xs : Selection) (r : Pack) :
    gate b xs r ∧ Aim true (add b r) ↔ ∃ c ∈ cells, fits c b xs r := by
  constructor
  · rintro ⟨g,h⟩
    obtain ⟨q,listed,sub,back⟩ :
        ∃ q ∈ Links.rows true, within q (add b r) ∧
          (Key.title ∉ q.2.2 → Choice.item .t22 ∈ xs) := by
      rcases g with k|⟨_,title⟩
      · obtain ⟨q,l,m⟩ := (Links.rowCriterion true _).mp h
        exact ⟨q,l,m,fun _ => k⟩
      · obtain ⟨q,l,m,t⟩ := hasTitle _ h ((unchanged b r).2.2 title)
        exact ⟨q,l,m,fun e => (e t).elim⟩
    by_cases strong : b.inherent = true
    · refine ⟨bCell q,List.mem_append_right _ (List.mem_map_of_mem _ listed),?_⟩
      exact ⟨⟨fun x => (Bool.false_ne_true x).elim,fun _ => strong⟩,
        fun k => back (of_decide_eq_true k),takeEffect _ _ _ sub⟩
    rw [add,if_neg strong] at sub
    rcases g with k|⟨on,title⟩
    · exact ⟨aCell q,List.mem_append_left _ (List.mem_append_left _ (List.mem_map_of_mem _ listed)),
        ⟨fun x => (Bool.false_ne_true x).elim,fun x => (Bool.false_ne_true x).elim⟩,fun _ => k,sub⟩
    · by_cases take : Key.title ∈ q.2.2
      · have sel : uCell q ∈ passing :=
          List.mem_map_of_mem _ (List.mem_filter.mpr ⟨listed,decide_eq_true take⟩)
        exact ⟨_,List.mem_append_left _ (List.mem_append_right _ sel),
          ⟨fun _ => on.resolve_right strong,fun x => (Bool.false_ne_true x).elim⟩,
          fun x => (Bool.false_ne_true x).elim,sub⟩
      · exact ⟨aCell q,List.mem_append_left _ (List.mem_append_left _ (List.mem_map_of_mem _ listed)),
          ⟨fun x => (Bool.false_ne_true x).elim,fun x => (Bool.false_ne_true x).elim⟩,fun _ => back take,sub⟩
  · rintro ⟨c,l,a,d,h⟩
    obtain ⟨_,_,g,q,i,u⟩ := checked c l
    refine ⟨?_,(Links.rowCriterion _ _).mpr ⟨q,i,transitive u (monotone a h)⟩⟩
    rcases g with k|⟨activeMode,key⟩
    · exact Or.inl (d k)
    exact Or.inr ⟨activeMode.imp a.1 a.2,h.2.2 key⟩

end Canon.Sovereignty
