import Canon.Dates

/-! Exact procedure for any choice among the 53 clauses. -/
namespace Canon.Menu
open Free

variable {xs : List Choice}

theorem works_of (h : Enough law Full xs) : Works xs := by
  have a := hit h (Making.counter .via)
  have b := hit h (Making.counter .day)
  have c := hit h (Making.counter .night)
  have d := hit h (Making.counter .self)
  simp [Making.miss] at a b c d
  refine ⟨a,?_⟩
  by_cases x : Choice.item .t04 ∈ xs
  · exact Or.inl x
  · exact Or.inr ⟨b.resolve_left x,c.resolve_left x,d.resolve_left x⟩

theorem day_of (h : Enough law Full xs) : Day xs := by
  by_cases first : Choice.item .t17 ∈ xs
  · exact Or.inl first
  have a := hit h (Dates.counter .rest true (by decide))
  have b := hit h (Dates.counter .byThird true (by decide))
  have c := hit h (Dates.counter .overlap true (by decide))
  have d := hit h (Dates.counter .overlap false (by decide))
  have e := hit h (Dates.counter .change true (by decide))
  have f := hit h (Dates.counter .change false (by decide))
  have g := hit h (Dates.counter .warning true (by decide))
  have k := hit h (Dates.counter .warning false (by decide))
  simp [Dates.miss,first] at a b c d e f g k
  refine Or.inr ⟨a,b,?_⟩
  by_cases body : Choice.item .t18 ∈ xs
  · by_cases sign : Choice.link ∈ xs
    · exact Or.inr ⟨body,sign⟩
    · exact Or.inl ⟨d.resolve_right sign,f.resolve_right sign,k.resolve_right sign⟩
  · exact Or.inl ⟨c.resolve_right body,e.resolve_right body,g.resolve_right body⟩

theorem alive_of (h : Enough law Full xs) : Alive xs := by
  by_cases first : Choice.item .t18 ∈ xs
  · exact Or.inl first
  have a := hit h (Dates.counter .livingGod true (by decide))
  have b := hit h (Dates.counter .endures true (by decide))
  have c := hit h (Dates.counter .embodiment true (by decide))
  simp [Dates.miss,first] at a b c
  exact Or.inr ⟨a,b,c⟩

theorem promise_of (h : Enough law Full xs) : Promise xs := by
  by_cases first : Choice.item .t23 ∈ xs
  · exact Or.inl first
  have a := hit h (Dates.counter .guest true (by decide))
  have b := hit h (Dates.counter .raise true (by decide))
  simp [Dates.miss,first] at a b
  exact Or.inr ⟨a,b⟩

theorem criterion (ys : List Choice) : Enough law Full ys ↔ Plan ys :=
  ⟨fun h => ⟨main h,works_of h,day_of h,alive_of h,promise_of h⟩,sufficient⟩

/-- Only these 24 are compulsory across *all* sufficient selections. -/
theorem common (c : Choice) :
    (∀ ys, Enough law Full ys → c ∈ ys) ↔ c ∈ outside := by
  constructor
  · intro must
    let plain := items.map Choice.item
    have simple : Enough law Full plain :=
      fun _ a t => a (.item t) (List.mem_map_of_mem _ (Free.inventory.2.2 _))
    obtain ⟨t,_,e⟩ := List.mem_map.mp (must _ simple)
    subst c
    by_cases yes : t ∈ other
    · exact List.mem_map_of_mem _ yes
    · let alt := outside ++ (Word.need .group).map Choice.creation ++
        (Life.need .three).map Choice.life
      have works : Enough law Full alt := by
        apply sufficient
        refine ⟨fun i hi => List.mem_append_left _ (List.mem_append_left _
          (List.mem_map_of_mem _ hi)),?_,?_,?_,?_⟩
        · unfold Works; decide
        · unfold Day Grace; decide
        · unfold Alive; decide
        · unfold Promise; decide
      have mem := must _ works
      simp [alt,outside,yes] at mem
  · intro mem ys h
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp mem
    exact main h _ hi

end Canon.Menu
