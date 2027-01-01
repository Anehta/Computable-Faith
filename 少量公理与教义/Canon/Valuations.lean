import Canon.Exchange

/-! Every compatible pair of values of R and U is realized in the
original valuation language. Check only 7 × 3 local witnesses and extend. -/
namespace Canon.Exchange
open Logos Logic Joint Support Scope Basis Dual
open Scripture

def skipEvent (i j : Label) : Cut :=
  ⟨[i,j],[0,697,698] ++ (if i = ("R06",2) then [2] else []) ++
    (if j = ("R10",1) then [704] else if j = ("R10",2) then [705] else [])⟩
def skipOrigin (i : Label) : Cut :=
  ⟨[i],if i = ("C01",1) then [3] else [3,125]⟩

def rev : Bool → List Cut
  | true => [⟨[],[]⟩]
  | false => belief.flatMap fun i => testimony.map (skipEvent i)
def made : Bool → List Cut
  | true => [⟨[],[]⟩]
  | false => creation.map skipOrigin

def block (a b : Cut) : Cut := ⟨a.drop ++ b.drop ++ Repair.removed,a.toggled ++ b.toggled⟩
def test (r u : Bool) (a b : Cut) : Bool :=
  let d := block a b
  (d.toggled.all set0.scope.testBit &&
    ((bank set0).all (fun p => decide (p.1 ∈ d.drop) || p.2.test (change d)))) &&
    (change d 0 == r) && ((!change d 3) == u)

theorem checks (r u : Bool) :
    (rev r).all (fun a => (made u).all (test r u a)) = true := by
  set_option maxHeartbeats 4000000 in
    cases r <;> cases u <;> decide

theorem missing {x y : Row} (n : ¬ x ⊆ y) : ∃ i ∈ x, i ∉ y := by
  apply Classical.byContradiction
  exact fun h => n (fun i m => Classical.byContradiction fun z => h ⟨i,m,z⟩)

theorem chooseR (y : Row) (r : Bool) (ok : rises y = true → r = true) :
    ∃ d ∈ rev r, ∀ i ∈ d.drop, i ∉ y := by
  cases r with
  | true => exact ⟨_,List.mem_cons_self _ _,fun _ h => False.elim (List.not_mem_nil _ h)⟩
  | false =>
    obtain ⟨i,hi,out⟩ := missing (x := belief) (y := y)
      (fun all => Bool.false_ne_true (ok (decide_eq_true (Or.inl all))))
    obtain ⟨j,hj,out2⟩ := missing (x := testimony) (y := y)
      (fun all => Bool.false_ne_true (ok (decide_eq_true (Or.inr all))))
    exact ⟨skipEvent i j,List.mem_flatMap.mpr
      ⟨_,hi,List.mem_map_of_mem (skipEvent i) hj⟩,by simp [skipEvent,out,out2]⟩

theorem chooseU (y : Row) (u : Bool) (ok : unmade y = true → u = true) :
    ∃ d ∈ made u, ∀ i ∈ d.drop, i ∉ y := by
  cases u with
  | true => exact ⟨_,List.mem_cons_self _ _,fun _ h => False.elim (List.not_mem_nil _ h)⟩
  | false =>
    obtain ⟨i,mem,out⟩ := missing (x := creation) (y := y)
      (fun all => Bool.false_ne_true (ok (decide_eq_true all)))
    exact ⟨skipOrigin i,List.mem_map_of_mem skipOrigin mem,by simp [skipOrigin,out]⟩

theorem restrict (y : Row) (clean : keep Repair.removed y = true) (R U : Prop) :
    (∃ v, Accepts (exactly y) allLaws v ∧ (Risen v ↔ R) ∧ (¬ v 3 ↔ U)) ↔
      (rises y = true → R) ∧ (unmade y = true → U) := by
  constructor
  · rintro ⟨v,h,e,c⟩
    exact ⟨fun k => e.mp ((anchors y v h).1 k),fun k => c.mp ((anchors y v h).2 k)⟩
  · classical
    rintro ⟨e,c⟩
    obtain ⟨a,ma,sa⟩ := chooseR y (decide R) (fun k => decide_eq_true (e k))
    obtain ⟨b,mb,sb⟩ := chooseU y (decide U) (fun k => decide_eq_true (c k))
    have good := List.all_eq_true.mp (List.all_eq_true.mp (checks _ _) _ ma) _ mb
    simp only [test,Bool.and_eq_true,beq_iff_eq] at good
    obtain ⟨⟨⟨inside,covers⟩,r⟩,u⟩ := good
    let d := block a b
    have sat : Accepts (exactly y) (bank set0) (interpret (change d)) := by
      intro p m k
      rcases (Bool.or_eq_true _ _).mp (List.all_eq_true.mp covers _ m) with skip|h
      · rcases List.mem_append.mp (of_decide_eq_true skip) with xs|gone
        · exact False.elim ((List.mem_append.mp xs).elim (sa _) (sb _) k)
        · exact False.elim ((no_forbidden _ _).mp clean _ k gone)
      · exact (p.2.corresponds _ _ (fun _ => Iff.rfl)).mp h
    refine ⟨_,extend_model passed (List.mem_cons_self _ _) inside _ sat,?_,?_⟩
    · simp [Risen,interpret,d,r]
    · change (¬ change (block a b) 3 = true) ↔ U
      have nu := congrArg (fun k => k = true) u
      simpa using Iff.of_eq nu

end Canon.Exchange
