import Logos.Extension

/-!
A conditional on receiving the testimony is not the same as receiving it.
We can hold every answer in the complete 265-item survey fixed while
varying the three local truth values in D03 over their entire allowed set.
This is a statement about the selected formal vocabulary.
-/
namespace Logos.Response
open Logic Joint Survey Directory Extension Discipleship

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

def area : Nat := 7 * 2^153
def others := (entries.filter fun e => e.code != "D03").map Entry.binding

theorem separate :
    (entries.filter (fun e => e.code == "D03")).map Entry.binding = [bD03] ∧
    stable others area = true ∧
    others.all (fun b => untouched area b.slots b.argument.goal) = true :=
  ⟨rfl,by decide,by decide⟩

theorem locate {b : Binding} (hb : b ∈ census enabled) :
    b = bD03 ∨ b ∈ others := by
  rw [← Directory.aligned.1] at hb
  obtain ⟨e,m,rfl⟩ := List.mem_map.mp hb
  by_cases here : e.code = "D03"
  · left
    have one := List.mem_map_of_mem (f := Entry.binding)
      (show e ∈ entries.filter (fun e => e.code == "D03") from List.mem_filter.mpr ⟨m,by simp [here]⟩)
    rw [separate.1] at one
    exact List.mem_singleton.mp one
  · exact Or.inr (List.mem_map.mpr ⟨e,List.mem_filter.mpr ⟨m,by simp [here]⟩,rfl⟩)

def middle (v : Meaning) := localMeaning bD03 v 1
def Row (v : Meaning) (a b c : Prop) :=
  (Received v ↔ a) ∧ (middle v ↔ b) ∧ (Acknowledged v ↔ c)

theorem limits (v : Meaning) :
    fits bD03 v ↔ (Received v → middle v) ∧ (middle v → Acknowledged v) := by
  constructor
  · intro f
    exact ⟨f _ (.head _),f _ (.tail _ (.head _))⟩
  · rintro ⟨a,b⟩ x hx
    change x ∈ Readings.D03.premises at hx
    simp only [Readings.D03,List.mem_cons,List.not_mem_nil,or_false] at hx
    rcases hx with rfl|rfl
    · exact a
    · exact b

def put (v : Meaning) (a b c : Prop) (i : Nat) : Prop :=
  if area.testBit i then if i = 153 then a else if i = 154 then b else c else v i

theorem here (v : Meaning) (a b c : Prop) : Row (put v a b c) a b c := by
  have h : area.testBit 153 = true ∧ area.testBit 154 = true ∧ area.testBit 155 = true := by decide
  change (put v a b c 153 ↔ _) ∧ (put v a b c 154 ↔ _) ∧ (put v a b c 155 ↔ _)
  simp [put,h.1,h.2.1,h.2.2]

theorem keep {v : Meaning} (ok : Main v) {a b c : Prop} (ab : a → b) (bc : b → c) :
    Main (put v a b c) ∧
    (∀ e ∈ entries, conclusion e.binding (put v a b c) ↔ conclusion e.binding v) ∧
    ∀ i, (i < 153 ∨ 155 < i) → put v a b c i = v i := by
  have compatible := (Contexts.main_iff _).mp ok
  have other : FixedOutside area v (put v a b c) := by
    intro i fixed
    simp [put,fixed]
  have init : jointly others v := by
    intro b m
    obtain ⟨e,mem,rfl⟩ := List.mem_map.mp m
    apply compatible
    rw [← Directory.aligned.1]
    exact List.mem_map_of_mem Entry.binding (List.mem_filter.mp mem).1
  have use : fits bD03 (put v a b c) := by
    obtain ⟨x,y,z⟩ := here v a b c
    rw [limits,x,y,z]
    exact ⟨ab,bc⟩
  have good : Compatible enabled (put v a b c) := by
    intro d mem
    rcases locate mem with rfl|m
    · exact use
    · exact preserve other init separate.2.1 _ m
  refine ⟨(Contexts.main_iff _).mpr good,?_,?_⟩
  · intro e m
    have mem : e.binding ∈ census enabled := by
      rw [← Directory.aligned.1]; exact List.mem_map_of_mem Entry.binding m
    rcases locate mem with eq|rest
    · rw [eq]
      exact iff_of_true (recognized _ _ good) (recognized _ _ compatible)
    · exact (untouched_sound other _ _ (List.all_eq_true.mp separate.2.2 e.binding rest)).symm
  · intro i out
    apply (other i _).symm
    rw [area,Nat.mul_comm,Nat.testBit_mul_pow_two]
    rcases out with lo|hi
    · simp [Nat.not_le_of_lt lo]
    · have top : 7 < 2^(i-153) :=
        Nat.lt_of_lt_of_le (show 7 < 2^3 by decide) (Nat.pow_le_pow_right (by decide) (by omega))
      simp [Nat.testBit_lt_two_pow top]

theorem rows {w : Answers} (ok : Constraints enabled w) (a b c : Prop) :
    (∃ v, Main v ∧ Named w v ∧ Row v a b c) ↔ (a → b) ∧ (b → c) := by
  constructor
  · rintro ⟨v,h,_,x,y,z⟩
    have f := (Contexts.main_iff _).mp h
    have g := (limits v).mp (f _ (List.mem_append_right _ (by simp [regular,ordinary])))
    rwa [x,y,z] at g
  · rintro ⟨ab,bc⟩
    obtain ⟨v,h,nm⟩ := (all_265 _ _).mpr ok
    obtain ⟨yes,equal,_⟩ := keep ((Contexts.main_iff _).mpr h) ab bc
    exact ⟨_,yes,fun e he => (equal e he).trans (nm e he),here _ _ _ _⟩

end Logos.Response
