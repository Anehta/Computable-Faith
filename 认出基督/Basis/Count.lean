import Basis.Closure

/-! Count the image without generating two billion rows. The last seven
columns are precisely those in compatible. Prefixing the remaining
24 bits is a length and no-duplicates argument by induction. -/
namespace Basis.Spectrum
open Canon.Free Variant
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

abbrev Row := List Bool

def grow : Nat → List Row → List Row
  | 0, s => s
  | n+1, s => (grow n s).map (false :: ·) ++ (grow n s).map (true :: ·)

theorem size (n) (s) : (grow n s).length = 2^n * s.length := by
  induction n with
  | zero => simp [grow]
  | succ n ih =>
    rw [grow,List.length_append,List.length_map,List.length_map,ih,Nat.pow_succ,
        Nat.mul_comm (2^n) 2,Nat.mul_assoc,Nat.two_mul]

theorem once (n) (s : List Row) (u : s.Nodup) : (grow n s).Nodup := by
  induction n with
  | zero => exact u
  | succ n ih =>
    rw [grow,List.Nodup,List.pairwise_append]
    have mapped (b : Bool) : ((grow n s).map (b :: ·)).Nodup := by
      apply List.pairwise_map.mpr
      simpa [List.Nodup] using ih
    refine ⟨mapped false,mapped true,?_⟩
    intro a m b e
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp m
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp e
    simp

theorem member_grow (n) (s) (r) :
    r ∈ grow n s ↔ ∃ t u : Row, t.length = n ∧ u ∈ s ∧ t ++ u = r := by
  induction n generalizing r with
  | zero => simp [grow]
  | succ n ih =>
    rw [grow,List.mem_append]
    constructor
    · rintro (l|l) <;> obtain ⟨x,m,rfl⟩ := List.mem_map.mp l <;>
        obtain ⟨t,u,e,g,rfl⟩ := (ih _).mp m
      · exact ⟨false::t,u,by simp [e],g,rfl⟩
      · exact ⟨true::t,u,by simp [e],g,rfl⟩
    · rintro ⟨t,u,e,g,rfl⟩
      cases t with
      | nil => contradiction
      | cons b t =>
        have h : t ++ u ∈ grow n s := (ih _).mpr ⟨t,u,Nat.succ.inj e,g,rfl⟩
        cases b with
        | false => exact .inl (List.mem_map.mpr ⟨_,h,rfl⟩)
        | true => exact .inr (List.mem_map.mpr ⟨_,h,rfl⟩)

def allRows (n) := grow n [[]]
theorem all_length (n r) : r ∈ allRows n ↔ r.length = n := by
  simp [allRows,member_grow]

def pass : Row → Bool
  | [a,c,d,e,f,g,h] =>
    (!e || !h || d) && (!c || !(a || f) || !(d || h) || g)
  | _ => false

def permitted := (allRows 7).filter pass
def freePart : List Item := [.t02,.t03,.t07,.t10,.t11,.t12,.t14,.t15,.t16,.t17,.t18,.t19,.t20,.t21,.t22,.t23,.t24,.t25,.t26,.t27,.t28,.t29,.t30,.t31]
def testPart : List Item := [.t01,.t04,.t05,.t06,.t08,.t09,.t13]
def order := freePart ++ testPart
def code (b : Bits) := order.map b
def catalogue := grow 24 permitted

theorem calc97 : permitted.length = 97 := by decide
theorem well_sorted : order.Nodup ∧ (∀ i, i ∈ order) ∧
    freePart.length = 24 ∧ testPart.length = 7 := by
  refine ⟨by decide,?_,rfl,rfl⟩
  intro i
  cases i <;> decide

theorem compatible_code (b : Bits) : pass (testPart.map b) = true ↔ law b := by
  simp only [testPart,List.map_cons,List.map_nil,pass,law,compatible,yes]
  cases b .t01 <;> cases b .t04 <;> cases b .t05 <;> cases b .t06 <;>
    cases b .t08 <;> cases b .t09 <;> cases b .t13 <;> decide

theorem exact_row (b : Bits) : code b ∈ catalogue ↔ law b := by
  have q : (freePart.map b).length = 24 := by rw [List.length_map]; rfl
  rw [code,order,List.map_append,catalogue,member_grow]
  constructor
  · rintro ⟨t,u,l,m,e⟩
    obtain ⟨_,rfl⟩ := List.append_inj e (l.trans q.symm)
    exact (compatible_code b).mp (List.mem_filter.mp m).2
  · intro h
    have m : testPart.map b ∈ allRows 7 := by
      rw [all_length,List.length_map]
      rfl
    exact ⟨_,_,q,List.mem_filter.mpr ⟨m,(compatible_code b).mpr h⟩,rfl⟩

theorem write (l : List Item) (n : l.Nodup) (r : Row) (s : r.length = l.length) :
    ∃ b : Bits, l.map b = r := by
  induction l generalizing r with
  | nil =>
    have e := List.eq_nil_of_length_eq_zero s
    exact ⟨bright,e.symm⟩
  | cons i l ih =>
    cases r with
    | nil => contradiction
    | cons x r =>
      obtain ⟨ne,nd⟩ := List.nodup_cons.mp n
      obtain ⟨f,h⟩ := ih nd r (Nat.succ.inj s)
      let b : Bits := fun j => if j = i then x else f j
      have a : l.map b = l.map f :=
        List.map_congr_left (fun j m => if_neg (show j ≠ i from fun e => ne (e ▸ m)))
      exact ⟨b,by rw [List.map_cons,a,h]; simp [b]⟩

theorem injective (b c : Bits) (e : code b = code c) : b = c :=
  funext (fun i => List.map_inj_left.mp e i (well_sorted.2.1 i))

theorem count : catalogue.Nodup ∧ catalogue.length = 1627389952 ∧
    ∀ r, r ∈ catalogue ↔ ∃ b : Bits, code b = r ∧ ∃ a : Data, a.goal = yes b := by
  refine ⟨once _ _ ((once 7 [[]] (by simp)).filter pass),?_,?_⟩
  · rw [catalogue,size,calc97]
  intro r
  constructor
  · intro m
    have n : r.length = order.length := by
      obtain ⟨t,u,l,g,e⟩ := (member_grow _ _ _).mp m
      have q := (all_length _ _).mp (List.mem_filter.mp g).1
      rw [← e,List.length_append,l,q]
      rfl
    obtain ⟨b,e⟩ := write _ well_sorted.1 _ n
    exact ⟨b,e,(image _).mpr ((exact_row b).mp (by rw [code,e]; exact m))⟩
  · rintro ⟨b,rfl,w⟩
    exact (exact_row _).mpr ((image _).mp w)

end Basis.Spectrum
