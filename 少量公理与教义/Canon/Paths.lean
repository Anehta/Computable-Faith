import Canon.Exact

namespace Canon.Menu.Paths
abbrev Selection := List Choice
abbrev Options := List Selection

def through : Options := [[.item .t10],[.creation .via]]
def beings : Options := [
  [.item .t04],
  [.creation .visible,.creation .invisible,.item .t09],
  [.creation .visible,.creation .invisible,.creation .noSelf]]
def days : Options := [
  [.item .t18,.item .t17],
  [.item .t18,.life .rest,.link],
  [.item .t18,.life .rest,.life .overlap,.life .change,.life .warning],
  [.item .t17,.life .livingGod,.life .endures,.life .embodiment],
  [.item .t17,.life .livingGod,.life .endures,.start],
  [.life .rest,.life .byThird,.life .overlap,.life .change,.life .warning,
    .life .livingGod,.life .endures,.life .embodiment],
  [.life .rest,.life .byThird,.life .overlap,.life .change,.life .warning,
    .life .livingGod,.life .endures,.start]]
def gift : Options := [[.item .t23],[.life .guest,.life .raise]]

def combine (a b : Options) : Options :=
  a.flatMap fun x => b.map fun y => x ++ y
def routes := combine (combine through beings) (combine days gift)
def catalog := routes.map fun xs => outside ++ xs

def Found (o : Options) (xs : Selection) := ∃ y ∈ o, y ⊆ xs
variable (xs : Selection)
theorem product (a b : Options) :
    Found (combine a b) xs ↔ Found a xs ∧ Found b xs := by
  constructor
  · rintro ⟨z,mem,h⟩
    obtain ⟨x,hx,u⟩ := List.mem_flatMap.mp mem
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp u
    exact ⟨⟨x,hx,fun _ m => h (List.mem_append_left _ m)⟩,
      ⟨y,hy,fun _ m => h (List.mem_append_right _ m)⟩⟩
  · rintro ⟨⟨x,hx,l⟩,⟨y,hy,r⟩⟩
    exact ⟨x++y,List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,hy,rfl⟩⟩,
      fun _ m => (List.mem_append.mp m).elim (fun a => l a) (fun a => r a)⟩

theorem creation : Found through xs ∧ Found beings xs ↔ Works xs := by
  simp [Found,through,beings,Works,List.cons_subset,← and_or_left]

theorem dates : Found days xs ↔ Day xs ∧ Alive xs := by
  simp [Found,days,Day,Grace,Alive,List.cons_subset]
  constructor
  · rintro (⟨l,t⟩|⟨l,r,b⟩|⟨l,r,g⟩|⟨t,v,k,y⟩|⟨t,v,k,y⟩|
      ⟨r,b,a,c,d,v,k,y⟩|⟨r,b,a,c,d,v,k,y⟩)
    · exact ⟨Or.inl t,Or.inl l⟩
    · exact ⟨Or.inr ⟨r,Or.inl l,Or.inr ⟨l,b⟩⟩,Or.inl l⟩
    · exact ⟨Or.inr ⟨r,Or.inl l,Or.inl g⟩,Or.inl l⟩
    · exact ⟨Or.inl t,Or.inr ⟨v,k,Or.inl y⟩⟩
    · exact ⟨Or.inl t,Or.inr ⟨v,k,Or.inr y⟩⟩
    · exact ⟨Or.inr ⟨r,Or.inr b,Or.inl ⟨a,c,d⟩⟩,Or.inr ⟨v,k,Or.inl y⟩⟩
    · exact ⟨Or.inr ⟨r,Or.inr b,Or.inl ⟨a,c,d⟩⟩,Or.inr ⟨v,k,Or.inr y⟩⟩
  · rintro ⟨first,body⟩
    by_cases l : Choice.item .t18 ∈ xs
    · rcases first with t|⟨r,_,g|⟨_,b⟩⟩
      · exact Or.inl ⟨l,t⟩
      · exact Or.inr (Or.inr (Or.inl ⟨l,r,g⟩))
      · exact Or.inr (Or.inl ⟨l,r,b⟩)
    right;right;right
    obtain ⟨v,k,y⟩ := body.resolve_left l
    rcases first with t|⟨r,b,g⟩
    · exact y.elim (fun z => Or.inl ⟨t,v,k,z⟩) (fun z => Or.inr (Or.inl ⟨t,v,k,z⟩))
    right;right
    obtain ⟨a,c,d⟩ := g.resolve_right (fun h => l h.1)
    exact y.imp (fun z => ⟨r,b.resolve_left l,a,c,d,v,k,z⟩)
      (fun z => ⟨r,b.resolve_left l,a,c,d,v,k,z⟩)

theorem spirit : Found gift xs ↔ Promise xs := by
  simp [Found,gift,Promise,List.cons_subset]

theorem core : outside ⊆ xs ↔ Main xs := by
  constructor
  · exact fun inc t h => inc (List.mem_map_of_mem _ h)
  · intro ok c h
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp h
    exact ok i hi

theorem complete : Enough law Full xs ↔ Found catalog xs := by
  rw [criterion,Plan,← core,← creation,← and_assoc (a:=Day xs),← dates,← spirit,
    ← product,← product,← product]
  constructor
  · rintro ⟨base,⟨y,hy,inc⟩⟩
    exact ⟨_,List.mem_map_of_mem _ hy,
      fun _ h => (List.mem_append.mp h).elim (fun a => base a) (fun b => inc b)⟩
  · rintro ⟨_,mem,inc⟩
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp mem
    exact ⟨fun _ h => inc (List.mem_append_left _ h),
      y,hy,fun _ h => inc (List.mem_append_right _ h)⟩

end Canon.Menu.Paths
