import Canon.CorpusMin
import Logos.Contexts

/-! Keeping all 530 signed consequences is stronger here than it looks.
For this data the free answers really vary simultaneously. Thus exactly
the same criterion preserves the entire space of 265-answer sheets. -/
namespace Canon.Profiles
open Logos Logic Directory Survey Scope Support Basis Dual Joint
open Scripture
set_option maxRecDepth 16384
set_option maxHeartbeats 22000000

def blank (ts : StudyList) :=
  (ts.filter fun t => (rows t.yes).isEmpty && (rows t.no).isEmpty).map (fun t => t.entry.code)
def signed (ts : StudyList) (b : Bool) :=
  (ts.filter fun t => !(rows (proofFor t b)).isEmpty).map (fun t => t.entry.code)

theorem results :
    (signed allStudies true).length = 232 ∧ signed allStudies false = ["T05"] ∧
    (blank allStudies).length = 32 ∧
    (signed practices true).length = 24 ∧ signed practices false = [] ∧
    blank practices = ["K08"] := by decide

def Expected (k : String) (b : Bool) :=
  if b then k ∉ free ∧ k ≠ "T05" else k = "T05"

instance (k : String) (b : Bool) : Decidable (Expected k b) := by
  unfold Expected
  cases b <;> simp only [Bool.false_eq_true,↓reduceIte] <;> infer_instance

def tests (t : Study) :=
  (decide (Expected t.entry.code true) == !(rows t.yes).isEmpty) &&
  (decide (Expected t.entry.code false) == !(rows t.no).isEmpty)

theorem checkAll : allStudies.all tests = true := by decide

theorem raw {t : Study} (mem : t ∈ allStudies) (b : Bool) :
    Consequence t.entry b Repair.raw ↔ Expected t.entry.code b := by
  obtain ⟨x,hx,tx⟩ := List.mem_flatMap.mp mem
  rw [(every_choice hx tx b _).1]
  have a := List.all_eq_true.mp checkAll t mem
  simp only [tests,Bool.and_eq_true,beq_iff_eq] at a
  have e : decide (Expected t.entry.code b) = !(rows (proofFor t b)).isEmpty := by
    cases b
    · exact a.2
    · exact a.1
  apply Iff.trans _ (decide_eq_true_iff (p := Expected t.entry.code b))
  rw [e]
  cases rows (proofFor t b) with
  | nil => simp [Supported]
  | cons r rs =>
    exact ⟨fun _ => rfl,fun _ => ⟨r,List.mem_cons_self _ _,fun _ _ => trivial⟩⟩

theorem open_cases {t : Study} (mem : t ∈ allStudies) (k : t.entry.code ∈ free)
    (s : Select) (b : Bool) : ¬ Consequence t.entry b s := by
  intro h
  have z := (raw mem b).mp (fun v ok => h v (fun p hp _ => ok p hp trivial))
  cases b with
  | true => exact z.1 k
  | false =>
    have e : t.entry.code = "T05" := z
    exact (by decide : "T05" ∉ free) (e ▸ k)

def Sheets (s : Select) (w : Answers) :=
  ∃ v, Accepts s allLaws v ∧ Named w v

def Fill (w : Answers) := ∀ k ∈ names, k ∉ free → (w k ↔ k ≠ "T05")

theorem forced : (∀ k ∈ fixed, k ∉ free ∧ k ≠ "T05") ∧
    (∀ k ∈ assigned, k ∉ free) := by decide

theorem constraints (w : Answers) : Constraints enabled w ↔ Fill w := by
  constructor
  · rintro ⟨yes,no,r,a,b,c⟩ k key fixedKey
    have ev := r (Or.inl rfl)
    have split := Survey.permutation.mem_iff.mpr key
    rcases List.mem_append.mp split with ff | last
    · have first := (List.mem_append.mp ff).resolve_right fixedKey
      exact iff_of_true (yes _ first) (forced.1 _ first).2
    · change k ∈ ["R06","R08","R10","T05","R09"] at last
      simp only [List.mem_cons,List.not_mem_nil,or_false] at last
      rcases last with rfl|rfl|rfl|rfl|rfl
      · exact iff_of_true (a.mpr ev) (by decide)
      · exact iff_of_true (c ev) (by decide)
      · exact iff_of_true (b.mpr ev) (by decide)
      · exact iff_of_false no (fun h => h rfl)
      · exact iff_of_true ev (by decide)
  · intro h
    have on (k) (m : k ∈ assigned) := h k (Survey.permutation.mem_iff.mp
      (List.mem_append_right _ m)) (forced.2 k m)
    have r := (on "R09" (by decide)).mpr (by decide)
    exact ⟨fun k m => (h k (Survey.permutation.mem_iff.mp
      (List.mem_append_left _ (List.mem_append_left _ m))) (forced.1 k m).1).mpr (forced.1 k m).2,
      fun p => (on "T05" (by decide)).mp p rfl, fun _ => r,
      iff_of_true ((on "R06" (by decide)).mpr (by decide)) r,
      iff_of_true ((on "R10" (by decide)).mpr (by decide)) r,
      fun _ => (on "R08" (by decide)).mpr (by decide)⟩

theorem all_sheets (s : Select) (ok : Preserve allStudies s) (w : Answers) :
    Sheets s w ↔ Fill w := by
  constructor
  · rintro ⟨v,sat,label⟩ k key outside
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp key
    obtain ⟨a,ha,t,ht,rfl⟩ := every_entry passed e he
    have mem : t ∈ allStudies := List.mem_flatMap.mpr ⟨a,ha,ht⟩
    have rel := label t.entry he
    have answer (b : Bool) := ((ok t mem b).trans (raw mem b)).mpr
    exact ⟨fun yes eq => (show ¬ conclusion t.entry.binding v from
      answer false eq v sat) (rel.mpr yes),fun ne => rel.mp (answer true ⟨outside,ne⟩ v sat)⟩
  · intro fill
    obtain ⟨v,model,label⟩ := (all_265 enabled w).mpr ((constraints w).mpr fill)
    have full := (Repair.equivalent v).mp ((Contexts.main_iff v).mpr model)
    exact ⟨v,fun p mem _ => full p mem trivial,label⟩

def choose (d : Answers) : Answers :=
  fun k => if k ∈ free then d k else k ≠ "T05"

theorem any (d : Answers) : Fill (choose d) ∧ ∀ k ∈ free, choose d k ↔ d k :=
  ⟨fun k _ out => by simp [choose,out],fun k ok => by simp [choose,ok]⟩

theorem cheapest : Preserve allStudies (exactly shortest) := by
  rw [all_together,read]
  exact ⟨shortestTail,(List.mem_filter.mp (show shortestTail ∈ available Repair.removed joint by
    rw [cleanOptions];exact List.mem_cons_self _ _)).1,List.Subset.refl _⟩

end Canon.Profiles
