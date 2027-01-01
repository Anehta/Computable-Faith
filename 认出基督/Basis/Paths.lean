import Basis.Reading

/-! An explicit adverse interpretation for every selection of links.
A missing source link may mean that a speaker merely quotes a line
without employing its addressee in the later scene. -/
namespace Basis.Reading

variable (xs : List Link)

def mask (i : Link) := decide (i ∈ xs)

abbrev base : Poem :=
  ⟨Bool,true,mask xs .king,mask xs .king && mask xs .decree⟩

abbrev objection : File where
  poem := base xs
  reading := {
    X := Bool
    jesus := true
    son := mask xs .sonName
    acts := ⟨if .actsSource ∈ xs then some (base xs).addressed else none,mask xs .actsPerson⟩
    heb := ⟨if .hebSource ∈ xs then some (base xs).addressed else none,
      mask xs .hebSon && mask xs .sonName⟩ }

theorem allowed : holds (objection xs) xs := by
  intro i m
  cases i <;> simp [connection,objection,base,mask,m]

theorem failureA : acts (objection xs) ↔ left ⊆ xs := by
  simp only [acts,Letters.earlier,Letters.laterActs,true_and,plays]
  by_cases h : .actsSource ∈ xs
  · simp [objection,base,mask,h,left,shared,List.cons_subset,and_assoc]
  · simp [objection,base,h,left,shared,List.cons_subset]

theorem failureH : hebrews (objection xs) ↔ right ⊆ xs := by
  simp only [hebrews,Letters.earlier,Letters.laterHebrews,true_and,plays]
  by_cases h : .hebSource ∈ xs
  · simp [objection,base,mask,h,right,shared,List.cons_subset,and_assoc]
  · simp [objection,base,h,right,shared,List.cons_subset]

theorem exactA : (∀ f, holds f xs → acts f) ↔ left ⊆ xs :=
  ⟨fun h => (failureA xs).mp (h _ (allowed xs)),
   fun l _ h => in_acts (fun i k => h i (l k))⟩

theorem exactH : (∀ f, holds f xs → hebrews f) ↔ right ⊆ xs :=
  ⟨fun h => (failureH xs).mp (h _ (allowed xs)),
   fun r _ h => in_hebrews (fun i k => h i (r k))⟩

theorem either : (∀ f, holds f xs → acts f ∨ hebrews f) ↔ left ⊆ xs ∨ right ⊆ xs := by
  constructor
  · intro h
    exact (h _ (allowed xs)).imp (failureA xs).mp (failureH xs).mp
  · rintro (a|b) f h
    · exact .inl ((exactA xs).mpr a _ h)
    · exact .inr ((exactH xs).mpr b _ h)

theorem together : (∀ f, holds f xs → acts f ∧ hebrews f) ↔ all ⊆ xs := by
  constructor
  · intro h
    have l := (exactA xs).mp (fun f p => (h f p).1)
    have r := (exactH xs).mp (fun f p => (h f p).2)
    intro i _
    have membership : i ∈ left ∨ i ∈ right := by cases i <;> decide
    exact membership.elim (fun m => l m) (fun m => r m)
  · exact fun g _ h => both (fun i hi => h i (g hi))

theorem risk (k : Link) :
    (∀ f, holds f (all.erase k) → acts f ∨ hebrews f) ↔ k ∉ shared := by
  rw [either]
  cases k <;> decide

theorem short : ¬ right ⊆ left ∧ ¬ left ⊆ right := by decide

theorem no_magic_words :
    ∃ f, holds f [.king,.decree,.actsSource,.hebSource] ∧ ¬acts f ∧ ¬hebrews f := by
  let s : List Link := [.king,.decree,.actsSource,.hebSource]
  exact ⟨_,allowed s,fun h => (by decide : ¬ left ⊆ s) ((failureA _).mp h),
                   fun h => (by decide : ¬ right ⊆ s) ((failureH _).mp h)⟩

theorem independent_of_reality (truth : Prop) :
    ∃ f, holds f all ∧ acts f ∧ hebrews f ∧
      ∃ actual : f.reading.X → Prop, actual f.reading.jesus ↔ truth :=
  ⟨_,allowed all,(both (allowed all)).1,(both (allowed all)).2,fun _ => truth,Iff.rfl⟩

/-- This old role can be fixed before either later reading is chosen. -/
theorem either_allocation (p : Poem) (k : p.opposed = p.installed)
    (d : p.installed = p.addressed) (x : Bool) :
    ∃ later : Application p.R, (acts ⟨p,later⟩ ↔ x = true) ∧
      later.acts.part = some p.addressed := by
  let next : Application p.R := ⟨Bool,true,⟨some p.addressed,x⟩,⟨none,false⟩,false⟩
  exact ⟨next,⟨fun a => a.2.2.2,fun yes =>
    ⟨Letters.earlier,Letters.laterActs,congrArg some (k.trans d).symm,yes⟩⟩,rfl⟩

end Basis.Reading
