import Canon.Scripture

/-! Compute shared obligations directly from the 265 original certificates.
The four small families below are proposals only. Both implication directions
are checked against the input records from volume I. -/
namespace Canon.Scripture
open Logos Scope Support Basis Dual
set_option maxRecDepth 16384
set_option maxHeartbeats 18000000

def practicalNames : List String :=
  ["K12","D03","M08","M09","M10","K02","K08","K09","A14","G08","G01","G02","G03","G07","K10","K11","J14","J15","L17","E01","E02","E03","B05","B06","B03"]
def practices := allStudies.filter fun t => decide (t.entry.code ∈ practicalNames)

def material := groups allStudies
def daily := groups practices

def word : Family := [[("N03",1),("N03",2),("N03",3)],[("C01",1),("C01",2),("N03",1),("N03",3)]]
def grace : Family := [[("G02",1),("G02",2)],[("G01",1),("G01",2),("G02",2)]]
def heard : Family := [[("R04",1)],[("R05",1)]]
def easter : Family := [[("R07",1),("R08",2)],[("R08",1),("R08",2)],[("R05",2),("R06",2),("R08",2)],[("R06",1),("R06",2),("R08",2)],[("R08",2),("R10",1),("R10",2),("R10",3)]]
def joint := product (product word grace) (product heard easter)

theorem source_lengths :
    allStudies.length = 265 ∧ material.length = 233 ∧ (multiple material).length = 11 ∧
    (only material).length = 518 ∧ practices.length = 25 ∧ daily.length = 24 ∧
    (multiple daily).length = 2 ∧ (only daily).length = 47 := by decide

theorem scope :
    practicalNames.Nodup ∧ practices.length = practicalNames.length ∧
      ∀ i ∈ practicalNames, i ∈ practices.map (fun t => t.entry.code) := by decide

theorem tests : supplies material word = true ∧ supplies material grace = true ∧
    supplies material heard = true ∧ supplies material easter = true ∧
    folded material joint = true := by decide

theorem diary : supplies daily grace = true ∧ folded daily grace = true := by decide

def Form (gs : Obligations) (f : Family) (s : Select) :=
  (∀ i ∈ only gs, s i) ∧ Supported s f

theorem all_together (s : Select) : Preserve allStudies s ↔ Form material joint s := by
  rw [criterion allStudies (List.Subset.refl _)]
  change Meets s material ↔ _
  rw [separate]
  refine ⟨fun h => ⟨h.1,?_⟩,fun h => ⟨h.1,expand tests.2.2.2.2 h.2⟩⟩
  rw [joint,pair,pair,pair]
  exact ⟨⟨infer tests.1 h.2,infer tests.2.1 h.2⟩,
    infer tests.2.2.1 h.2,infer tests.2.2.2.1 h.2⟩

theorem practical (s : Select) : Preserve practices s ↔ Form daily grace s := by
  have sub : practices ⊆ allStudies := fun _ h => (List.mem_filter.mp h).1
  rw [criterion practices sub]
  change Meets s daily ↔ _
  rw [separate]
  exact ⟨fun h => ⟨h.1,infer diary.1 h.2⟩,fun h => ⟨h.1,expand diary.2 h.2⟩⟩

def keep (ban : Row) (x : Row) := x.all (fun a => decide (a ∉ ban))
def available (ban : Row) (f : Family) := f.filter (keep ban)

theorem no_forbidden (ban : Row) (a : Row) :
    keep ban a = true ↔ ∀ i ∈ a, i ∉ ban := by
  simp [keep,List.all_eq_true]

theorem repaired (gs : Obligations) (f : Family) (s : Select)
    (clean : ∀ i, s i → Repair.main i) :
    Form gs f s ↔ Form gs (available Repair.removed f) s := by
  constructor
  · rintro ⟨base,r,hr,h⟩
    exact ⟨base,r,List.mem_filter.mpr ⟨hr,(no_forbidden _ _).mpr
      (fun i hi => clean i (h i hi))⟩,h⟩
  · rintro ⟨base,r,hr,h⟩
    exact ⟨base,r,(List.mem_filter.mp hr).1,h⟩

def brief (gs : Obligations) (f : Family) :=
  f.map fun x => (only gs).length + x.length

theorem sizes :
    joint.length = 40 ∧ joint.Nodup ∧
    (available Repair.removed joint).length = 2 ∧
    (brief material joint).count 526 = 4 ∧
    (brief material joint).count 527 = 12 ∧
    (brief material joint).count 528 = 14 ∧
    (brief material joint).count 529 = 8 ∧
    (brief material joint).count 530 = 2 ∧
    brief material (available Repair.removed joint) = [529,530] ∧
    brief daily grace = [49,50] ∧ brief daily (available Repair.removed grace) = [50] := by decide

end Canon.Scripture
