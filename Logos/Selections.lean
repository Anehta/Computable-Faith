import Logos.Refinement

/-!
Select any subset of the 32 typed readings. The rest keep their earlier
meaning in the propositional model. A selected bridge constrains one
answer. It does not add a new historical fact to the proof environment.
-/
namespace Logos.Selections
open Logic Joint Survey Profiles ReadingSpace Bits Refinement

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

abbrev Selection := String → Bool

def typed : List String :=
  ["H09","R13","B04","N04","N11","D10","F03","F10","Q20","J06","J17","A15",
   "M04","K08","Q16","J11","B11","N02"]
def additions : List String :=
  ["R07","C05","C08","V09","P10","T01","T07","D04","L03","A06","A18"]
def undecided : List String := ["W04","G12","D13"]
def positive : List String := ["R07","C08","T01"]
def none (_ : String) := false
def logicOnly (k : String) := decide (k ∈ typed)
def all (_ : String) := true

def fixedAt (s : Selection) (k : String) := s k && decide (k ∉ undecided)
def answer (k : String) := decide (k ∈ positive)
def remaining (s : Selection) := free.filter fun k => !fixedAt s k
def code (s : Selection) (w : Sheet) := (remaining s).map w

def Interpreted (s : Selection) (w : Sheet) :=
  ∃ (v : Meaning) (c : Bridges.Collection) (o : OpenCases),
  Support.Accepts Repair.main Support.allLaws v ∧ Named (fun k => w k = true) v ∧
  ∀ p ∈ rows c o, s p.1 = true → (w p.1 = true ↔ p.2)

def table (a b d : Bool) : Sheet := fun i =>
  if i = "W04" then a else if i = "G12" then b else if i = "D13" then d else answer i

theorem listing (a b d : Bool) : free.map (table a b d) = layout a b d := rfl

theorem pointwise (c : Bridges.Collection) (o : OpenCases)
    (p : String × Prop) (m : p ∈ rows c o) :
    bit p.2 = table (bit (W04 o.answer)) (bit (G12 o.invitation)) (bit (D13 o.archive)) p.1 := by
  have h := translation c o
  rw [← listing,← list_matches c o,List.map_map] at h
  exact List.map_inj_left.mp h p m

theorem criterion (s : Selection) (w : Sheet) :
    Interpreted s w ↔ Realized enabled w ∧
      ∀ k ∈ free, fixedAt s k = true → w k = answer k := by
  constructor
  · rintro ⟨v,c,o,h,nm,ag⟩
    refine ⟨⟨v,(Contexts.main_iff _).mp h,nm⟩,?_⟩
    intro k mem lock
    rw [← list_matches c o] at mem
    obtain ⟨p,m,rfl⟩ := List.mem_map.mp mem
    obtain ⟨take,other⟩ := Bool.and_eq_true _ _ |>.mp lock
    have ok := (of_decide_eq_true other : p.1 ∉ undecided)
    simp only [undecided,List.mem_cons,List.not_mem_nil,or_false,not_or] at ok
    have eq : w p.1 = bit p.2 :=
      Bool.eq_iff_iff.mpr ((ag p m take).trans (bit_spec _).symm)
    rw [eq,pointwise c o p m]
    simp [table,ok.1,ok.2.1,ok.2.2]
  · rintro ⟨⟨v,h,nm⟩,locked⟩
    let o := sample (w "W04") (w "G12") (w "D13")
    refine ⟨v,Bridges.sample,o,(Contexts.main_iff _).mpr h,nm,?_⟩
    intro p hp take
    have inList : p.1 ∈ free := by
      rw [← list_matches Bridges.sample o]; exact List.mem_map.mpr ⟨p,hp,rfl⟩
    have eq : bit p.2 = table (w "W04") (w "G12") (w "D13") p.1 := by
      have hh := any_three (w "W04") (w "G12") (w "D13") Bridges.sample
      rw [← listing,← list_matches Bridges.sample o,List.map_map] at hh
      exact List.map_inj_left.mp hh p hp
    rw [← bit_spec p.2,eq]
    by_cases x : p.1 = "W04"
    · simp [table,x]
    by_cases y : p.1 = "G12"
    · simp [table,y]
    by_cases z : p.1 = "D13"
    · simp [table,z]
    have same := locked _ inList (by simp [fixedAt,take,undecided,x,y,z])
    simp [table,x,y,z,same]

theorem foreground (w : Sheet) : Interpreted none w ↔ Realized enabled w := by
  simp [criterion,fixedAt,none]

theorem complete (w : Sheet) : Interpreted all w ↔ Real w := by
  simp only [Interpreted,all,Real,Match,true_implies]

theorem same {s : Selection} {x y : Sheet}
    (a : Interpreted s x) (b : Interpreted s y) :
    record x = record y ↔ code s x = code s y := by
  obtain ⟨hx,fx⟩ := (criterion s _).mp a
  obtain ⟨hy,fy⟩ := (criterion s _).mp b
  rw [key_exact hx hy, suffix hx, suffix hy]
  constructor
  · intro eq
    have h : free.map x = free.map y := List.append_inj_left eq (by simp)
    exact List.map_inj_left.mpr (fun i m => List.map_inj_left.mp h i (List.mem_filter.mp m).1)
  · intro eq
    have h : free.map x = free.map y := by
      apply List.map_inj_left.mpr
      intro k mem
      cases e : fixedAt s k with
      | true => exact (fx _ mem e).trans (fy _ mem e).symm
      | false => exact List.map_inj_left.mp eq k (List.mem_filter.mpr ⟨mem,by rw [e];rfl⟩)
    rw [h]

theorem any_word (s : Selection) (t : Word) :
    (∃ w, Interpreted s w ∧ code s w = t) ↔ t.length = (remaining s).length := by
  constructor
  · rintro ⟨w,_,rfl⟩
    exact List.length_map _ _
  · intro h
    have nd : free.Nodup := by decide
    have sub : (remaining s).Nodup := nd.filter _
    obtain ⟨f,eq⟩ := prescribe sub h.symm
    let target := fun i => if fixedAt s i then answer i else f i
    obtain ⟨w,hw,agree⟩ := prescribe_answers enabled (free.map target) (List.length_map _ _)
      true true (.head _)
    have m : free.map w = free.map target := List.append_inj_left agree (by simp)
    refine ⟨w,(criterion _ _).mpr ⟨hw,?_⟩,?_⟩
    · intro k mem l
      rw [List.map_inj_left.mp m k mem]
      simp [target,l]
    · rw [← eq]
      apply List.map_inj_left.mpr
      intro k mem
      obtain ⟨i,j⟩ := List.mem_filter.mp mem
      rw [List.map_inj_left.mp m k i]
      simp only [Bool.not_eq_true'] at j
      simp [target,j]

theorem number (s : Selection) :
    let words := fill [[]] (remaining s).length
    words.Nodup ∧ words.length = 2 ^ (remaining s).length ∧
    ∀ t, t ∈ words ↔ ∃ w, Interpreted s w ∧ code s w = t := by
  exact ⟨no_repeat (by simp) _,by simp [size],fun t =>
    (arbitrary _ _).trans (any_word s t).symm⟩

def assignments (s : Selection) : List (String × Option Bool) :=
  fixed.map (fun i => (i,some true)) ++
  free.map (fun i => (i,if fixedAt s i then some (answer i) else Option.none)) ++
  [("R06",some true),("R08",some true),("R10",some true),("T05",some false),("R09",some true)]

theorem indices (s : Selection) :
    ((assignments s).map Prod.fst).Perm names := by
  unfold assignments
  simp only [List.map_append,List.map_map,Function.comp_def,List.map_id_fun']
  exact permutation

theorem classification {s : Selection} {w : Sheet} (h : Interpreted s w) :
    ∀ p ∈ assignments s, ∀ a, p.2 = some a → w p.1 = a := by
  obtain ⟨ok,pin⟩ := (criterion _ _).mp h
  obtain ⟨fixedOK,t,f,g,i,l⟩ := (real_iff _ _).mp ok
  have y := f rfl
  intro p m a eq
  rcases List.mem_append.mp m with m|last
  · rcases List.mem_append.mp m with left|right
    · obtain ⟨k,hk,rfl⟩ := List.mem_map.mp left
      exact (fixedOK _ hk).trans (Option.some.inj eq)
    · obtain ⟨k,hk,rfl⟩ := List.mem_map.mp right
      cases e : fixedAt s k with
      | true =>
        simp only [e,if_true,Option.some.injEq] at eq
        exact (pin _ hk e).trans eq
      | false => simp [e] at eq
  · simp only [List.mem_cons,List.not_mem_nil,or_false] at last
    rcases last with rfl|rfl|rfl|rfl|rfl <;> simp only [Option.some.injEq] at eq <;>
      simp only [g,i,l y,t,y,eq]

theorem open_values (s : Selection) (a : Bool) :
    ∃ w, Interpreted s w ∧ ∀ p ∈ assignments s, p.2 = Option.none → w p.1 = a := by
  obtain ⟨w,h,eq⟩ := (any_word s ((remaining s).map (fun _ => a))).mpr (List.length_map _ _)
  refine ⟨w,h,?_⟩
  intro p m freeOf
  rcases List.mem_append.mp m with m|last
  · rcases List.mem_append.mp m with left|right
    · obtain ⟨k,_,rfl⟩ := List.mem_map.mp left
      contradiction
    · obtain ⟨k,hk,rfl⟩ := List.mem_map.mp right
      cases e : fixedAt s k with
      | true => simp [e] at freeOf
      | false => exact List.map_inj_left.mp eq _ (List.mem_filter.mpr ⟨hk,by simp [e]⟩)
  · simp only [List.mem_cons,List.not_mem_nil,or_false] at last
    rcases last with rfl|rfl|rfl|rfl|rfl <;> contradiction

def tally (s : Selection) :=
  [some true,some false,Option.none].map fun val =>
    ((assignments s).filter (fun p => p.2 == val)).length

theorem tallies : tally none = [232,1,32] ∧ tally logicOnly = [232,19,14] ∧
    tally all = [235,27,3] ∧ remaining all = undecided ∧
    2 ^ (remaining logicOnly).length = 16384 ∧ 2 ^ (remaining all).length = 8 := by decide

theorem partition :
    typed.length = 18 ∧ additions.length = 11 ∧ undecided.length = 3 ∧
    (typed ++ additions ++ undecided).Nodup ∧
    free.all (fun k => decide (k ∈ typed ++ additions ++ undecided)) = true := by decide

/-- Three fixed-length bits suffice at the final stage, fourteen at the
middle stage. More generally this is optimal for EVERY selection even
when the computation used for decoding is unlimited. -/
def Sufficient (s : Selection) (n : Nat) :=
  ∃ read : Word → Word, ∀ w, Interpreted s w →
    ∃ msg, msg.length = n ∧ read msg = record w

theorem optimal (s : Selection) :
    Sufficient s (remaining s).length ∧ ∀ n, Sufficient s n → (remaining s).length ≤ n := by
  let x : {w // Interpreted s w} → Word := fun w => code s w.val
  let y : {w // Interpreted s w} → Word := fun w => record w.val
  obtain ⟨expand,works⟩ := (Information.identifiable_iff x y []).mpr
    (fun i j e => (same i.property j.property).mpr e)
  obtain ⟨compress,takes⟩ := (Information.identifiable_iff y x []).mpr
    (fun i j e => (same i.property j.property).mp e)
  refine ⟨⟨expand,fun w h => ⟨code s w,List.length_map _ _,works ⟨w,h⟩⟩⟩,?_⟩
  rintro n ⟨decoder,allAnswers⟩
  obtain ⟨uniqueWords,total,meaning⟩ := number s
  have ineq := capacity (n := n) uniqueWords (fun t => compress (decoder t)) (by
    intro z hz
    obtain ⟨w,ok,eq⟩ := (meaning _).mp hz
    obtain ⟨msg,k,h⟩ := allAnswers w ok
    exact ⟨msg,k,(congrArg compress h).trans ((takes ⟨w,ok⟩).trans eq)⟩)
  rw [total] at ineq
  apply Classical.byContradiction
  intro smaller
  have more := Nat.pow_le_pow_right (by decide : 0 < 2)
    (show n+1 ≤ (remaining s).length by omega)
  have pos : 0 < 2 ^ n := Nat.pow_pos (by decide)
  rw [Nat.pow_succ] at more
  omega

end Logos.Selections
