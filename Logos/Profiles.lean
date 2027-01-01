import Logos.Survey
import Logos.Bits

/-! Counting distinct joint answers, not interpretations of the individual
atoms. A fixed number of binary replies suffices, even if no bound is put
on the computation used to interpret them. -/
namespace Logos.Profiles
open Survey Joint Directory Bits

set_option maxRecDepth 8192
set_option maxHeartbeats 4500000

abbrev Sheet := String → Bool
def Realized (s : Switches) (w : Sheet) :=
  ∃ v, Compatible s v ∧ Named (fun n => w n = true) v

def gate (s : Switches) := s.faith || s.asserted || s.firstfruits || s.reliable
theorem on_iff (s : Switches) : gate s = true ↔ enabledSome s := by
  simp [gate,enabledSome,or_assoc]

def lastTwo (on : Bool) : List Word :=
  if on then [[true,true]] else [[false,false],[false,true],[true,true]]

def words (s : Switches) := fill (lastTwo (gate s)) free.length
def key (w : Sheet) := free.map w ++ [w "R09",w "R08"]
def record (w : Sheet) := names.map w

theorem real_iff (s : Switches) (w : Sheet) :
    Realized s w ↔
      (∀ k ∈ fixed, w k = true) ∧ w "T05" = false ∧
      (gate s = true → w "R09" = true) ∧ w "R06" = w "R09" ∧
      w "R10" = w "R09" ∧ (w "R09" = true → w "R08" = true) := by
  unfold Realized
  rw [all_265,on_iff]
  simp only [Constraints,Bool.not_eq_true,← Bool.eq_iff_iff]

theorem records (w u : Sheet) :
    record w = record u ↔ (fixed.map w = fixed.map u ∧ free.map w = free.map u) ∧
      assigned.map w = assigned.map u := by
  have he : record w = record u ↔
      (fixed ++ free ++ assigned).map w = (fixed ++ free ++ assigned).map u := by
    rw [record,record,List.map_inj_left,List.map_inj_left]
    exact ⟨fun h a m => h a (permutation.mem_iff.mp m),fun h a m => h a (permutation.mem_iff.mpr m)⟩
  rw [he,List.map_append w,List.map_append u]
  constructor
  · intro h
    have pre := List.append_inj_left h (by rw [List.length_map,List.length_map])
    have last := List.append_inj_right h (by rw [List.length_map,List.length_map])
    rw [List.map_append,List.map_append] at pre
    exact ⟨⟨List.append_inj_left pre (by simp),List.append_inj_right pre (by simp)⟩,last⟩
  · rintro ⟨⟨a,b⟩,c⟩
    rw [List.map_append,List.map_append,a,b,c]

theorem key_exact {s : Switches} {w u : Sheet} (h : Realized s w) (g : Realized s u) :
    record w = record u ↔ key w = key u := by
  obtain ⟨fw,tw,_,aw,bw,_⟩ := (real_iff _ _).mp h
  obtain ⟨fu,tu,_,au,bu,_⟩ := (real_iff _ _).mp g
  have fix : fixed.map w = fixed.map u :=
    List.map_inj_left.mpr fun i hi => (fw i hi).trans (fu i hi).symm
  rw [records]
  simp only [assigned,List.map_cons,List.map_nil,List.cons.injEq,tw,tu,aw,au,bw,bu]
  constructor
  · rintro ⟨⟨_,f⟩,r,e,_⟩
    rw [key,key,f,r,e]
  · intro same
    have f := List.append_inj_left same (by simp)
    have two := List.append_inj_right same (by simp)
    simp only [List.cons.injEq] at two
    simp only [fix,f,two.1,two.2.1,and_self]

theorem end_iff (on r f : Bool) :
    [r,f] ∈ lastTwo on ↔ (on = true → r = true) ∧ (r = true → f = true) := by
  cases on <;> cases r <;> cases f <;> decide

theorem inside {s : Switches} {w : Sheet} (h : Realized s w) : key w ∈ words s := by
  obtain ⟨_,_,on,_,_,rel⟩ := (real_iff _ _).mp h
  exact (cat (free.map w) free.length (lastTwo (gate s)) (by simp) _).mpr ((end_iff _ _ _).mpr ⟨on,rel⟩)

theorem prescribe_answers (s : Switches) (t : Word) (len : t.length = free.length)
    (r f : Bool) (ok : [r,f] ∈ lastTwo (gate s)) :
    ∃ w, Realized s w ∧ key w = t ++ [r,f] := by
  let head := List.replicate fixed.length true
  let endPart : Word := [r,f,r,false,r]
  have len1 : fixed.length = head.length := by unfold head; simp
  have len2 : (fixed ++ free).length = (head ++ t).length := by
    rw [List.length_append,List.length_append,len1,len]
  have all : (fixed ++ free ++ assigned).length = (head ++ t ++ endPart).length := by
    simp only [List.length_append] at len2 ⊢; rw [len2]; rfl
  obtain ⟨w,hw⟩ := prescribe inventory.2.2.2.2 all
  rw [List.map_append] at hw
  have last := List.append_inj_right hw (by rw [List.length_map,len2])
  have both := List.append_inj_left hw (by rw [List.length_map,len2])
  rw [List.map_append] at both
  have initial := List.append_inj_left both (by rw [List.length_map,len1])
  have freePart := List.append_inj_right both (by rw [List.length_map,len1])
  have yup : ∀ i ∈ fixed, w i = true := by
    intro i hi
    rw [show head = fixed.map (fun _ => true) from (List.map_const' _ _).symm] at initial
    exact List.map_inj_left.mp initial i hi
  simp only [assigned,endPart,List.map_cons,List.map_nil,List.cons.injEq] at last
  obtain ⟨a,b,c,d,e,_⟩ := last
  obtain ⟨on,rel⟩ := (end_iff _ _ _).mp ok
  refine ⟨w,(real_iff _ _).mpr ?_,?_⟩
  · rw [a,b,c,d,e]
    exact ⟨yup,rfl,on,rfl,rfl,rel⟩
  · rw [key,freePart,e,b]

theorem described (s : Switches) (z : Word) :
    z ∈ words s ↔ ∃ w, Realized s w ∧ key w = z := by
  constructor
  · intro h
    obtain ⟨ge,choices⟩ := (cut z free.length (lastTwo (gate s))).mp h
    rw [← List.take_append_drop free.length z]
    have len : (z.take free.length).length = free.length := by rw [List.length_take,Nat.min_eq_left ge]
    generalize he : z.drop free.length = ys at choices ⊢
    have two : ys.length = 2 := by
      unfold lastTwo at choices
      split at choices <;> simp only [List.mem_cons,List.not_mem_nil,or_false] at choices
      · rw [choices]; rfl
      · rcases choices with rfl|rfl|rfl <;> rfl
    clear h ge
    match ys with
    | [a,b] => exact prescribe_answers _ _ len _ _ choices
    | [] | [_] | _::_::_::_ => simp only [List.length_nil,List.length_cons] at two; omega
  · rintro ⟨_,ok,rfl⟩; exact inside ok

theorem counted (s : Switches) :
    (words s).Nodup ∧ (words s).length = if gate s then 4294967296 else 12884901888 := by
  constructor
  · exact no_repeat (endings := lastTwo (gate s)) (by cases gate s <;> decide) _
  · rw [words,size,inventory.2.2.1]
    cases gate s <;> rfl

def enough (s : Switches) (n : Nat) :=
  ∃ read : Word → Word, ∀ w, Realized s w → ∃ msg : Word, msg.length = n ∧ read msg = record w

def width (s : Switches) : Nat := if gate s then 32 else 34
def ask (s : Switches) :=
  if gate s then free else free ++ ["R09","R08"]

theorem lossless (s : Switches) :
    ∃ expand reduce : Word → Word, ∀ w, Realized s w →
      expand (key w) = record w ∧ reduce (record w) = key w := by
  let x : {w // Realized s w} → Word := fun w => key w.val
  let y : {w // Realized s w} → Word := fun w => record w.val
  have f := (Information.identifiable_iff x y []).mpr fun i j e =>
    (key_exact i.property j.property).mpr e
  have g := (Information.identifiable_iff y x []).mpr fun i j e =>
    (key_exact i.property j.property).mp e
  obtain ⟨expand,a⟩ := f
  obtain ⟨reduce,b⟩ := g
  exact ⟨expand,reduce,fun w h => ⟨a ⟨w,h⟩,b ⟨w,h⟩⟩⟩

/-- A fixed schedule of questions suffices. It omits both final bits
when the assumptions already entail their values. -/
theorem schedule (s : Switches) :
    (ask s).length = width s ∧
    ∃ read : Word → Word, ∀ w, Realized s w → read ((ask s).map w) = record w := by
  obtain ⟨expand,_,good⟩ := lossless s
  unfold width ask
  cases e : gate s with
  | false =>
    refine ⟨rfl,expand,?_⟩
    intro w h
    rw [if_neg (by decide : false ≠ true),List.map_append]
    exact (good _ h).1
  | true =>
    refine ⟨rfl,fun msg => expand (msg ++ [true,true]),?_⟩
    intro w h
    obtain ⟨_,_,on,_,_,rel⟩ := (real_iff _ _).mp h
    have rk := on e
    have fk := rel rk
    have f := (good _ h).1
    rw [key,rk,fk] at f
    exact f

theorem necessary_width {s : Switches} {n : Nat} (ok : enough s n) : width s ≤ n := by
  obtain ⟨read,can⟩ := ok
  obtain ⟨_,reduce,loss⟩ := lossless s
  have sz : (words s).length ≤ 2^n := by
    apply capacity (counted s).1 (fun msg => reduce (read msg))
    intro z hz
    obtain ⟨w,real,k⟩ := (described _ _).mp hz
    obtain ⟨msg,l,decoded⟩ := can _ real
    exact ⟨msg,l,(congrArg reduce decoded).trans (((loss _ real).2).trans k)⟩
  rw [(counted s).2] at sz
  unfold width
  apply Nat.le_of_not_gt
  intro lt
  split at lt <;> rename_i h
  · have small := Nat.pow_le_pow_right (by decide : 0 < 2) (show n ≤ 31 by omega)
    rw [if_pos h] at sz
    exact (by decide : ¬ 4294967296 ≤ 2^31) (Nat.le_trans sz small)
  · have small := Nat.pow_le_pow_right (by decide : 0 < 2) (show n ≤ 33 by omega)
    rw [if_neg h] at sz
    exact (by decide : ¬ 12884901888 ≤ 2^33) (Nat.le_trans sz small)

/-- Optimal worst-case length of a fixed-length binary description or
a padded transcript. Refers to these goals only, not to all of Scripture. -/
theorem sharp (s : Switches) : enough s (width s) ∧ ∀ n, enough s n → width s ≤ n := by
  obtain ⟨len,read,sched⟩ := schedule s
  exact ⟨⟨read,fun w h => ⟨(ask s).map w,by rw [List.length_map,len],sched w h⟩⟩,fun _ => necessary_width⟩

end Logos.Profiles
