import Canon.Links

namespace Canon.Links
open SelfReport (Forced)
open Court (Key)
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option synthInstance.maxSize 4096

def size (r : Pack) := r.1.length + r.2.1.length + r.2.2.length
def within (a b : Pack) :=
  a.1 ⊆ b.1 ∧ a.2.1 ⊆ b.2.1 ∧ a.2.2 ⊆ b.2.2
def clean (r : Pack) := r.1.Nodup ∧ r.2.1.Nodup ∧ r.2.2.Nodup
instance (a b : Pack) : Decidable (within a b) := by unfold within;infer_instance
instance (r : Pack) : Decidable (clean r) := by unfold clean;infer_instance

def merge {A : Type} [DecidableEq A] (a b : List A) :=
  a ++ b.filter (fun x => decide (x ∉ a))

theorem inside {A : Type} [DecidableEq A] (a b r : List A) :
    merge a b ⊆ r ↔ a ⊆ r ∧ b ⊆ r := by
  constructor
  · intro h
    refine ⟨fun _ m => h (List.mem_append_left _ m),?_⟩
    intro x m
    by_cases present : x ∈ a
    · exact h (List.mem_append_left _ present)
    · exact h (List.mem_append_right _ (List.mem_filter.mpr ⟨m,decide_eq_true present⟩))
  · rintro ⟨f,g⟩ i hi
    exact (List.mem_append.mp hi).elim (fun x => f x) (fun x => g (List.mem_filter.mp x).1)

def both (a b : Pack) : Pack := (merge a.1 b.1,merge a.2.1 b.2.1,merge a.2.2 b.2.2)
theorem meet (a b r : Pack) : within (both a b) r ↔ within a r ∧ within b r := by
  simp only [within,both,inside]
  exact ⟨fun ⟨⟨i,j⟩,⟨k,l⟩,m,n⟩ => ⟨⟨i,k,m⟩,j,l,n⟩,fun ⟨⟨i,k,m⟩,j,l,n⟩ => ⟨⟨i,j⟩,⟨k,l⟩,m,n⟩⟩

def names : List Pack :=
  [([],[],judges),([],SelfReport.c,[]),(SelfReport.a,[],[]),(SelfReport.j,[],[])]
def titles : List Pack :=
  [(Crown.paired,[],[]),([],[],call),([],SelfReport.l,[])]
def extra (p : Bool) : Pack := ([],[],if p then effect else [])
def rows (p : Bool) :=
  names.flatMap (fun n => titles.map (fun t => both (both n t) (extra p)))

def optimal : Bool → Pack
  | false => (Crown.paired,[],judges)
  | true => ([],[],judges ++ call)
def least (p : Bool) := if p then 5 else 4

theorem valid (p : Bool) :
    (rows p).Nodup ∧ (rows p).length = 12 ∧ optimal p ∈ rows p ∧
    size (optimal p) = least p ∧
    (∀ s ∈ rows p, clean s ∧ s.2.2 ⊆ Court.further ∧ least p ≤ size s ∧
      (size s ≤ least p → s = optimal p)) ∧
    ∀ s ∈ rows p, ∀ t ∈ rows p, within s t → s = t := by
  cases p <;> decide

theorem more (r s : Pack) (xs : List Pack) :
    (∃ x ∈ s :: xs, within x r) ↔ within s r ∨ ∃ x ∈ xs, within x r := by
  constructor
  · rintro ⟨x,m,h⟩
    rcases List.mem_cons.mp m with rfl|k
    · exact Or.inl h
    · exact Or.inr ⟨_,k,h⟩
  · rintro (h|⟨x,m,h⟩)
    · exact ⟨s,List.mem_cons_self _ _,h⟩
    · exact ⟨x,List.mem_cons_of_mem _ m,h⟩

theorem someName (r : Pack) : (∃ q ∈ names, within q r) ↔ Name r := by
  have conv (l : List Sign.Choice) :
      l ⊆ Crown.text r.1 ↔ l.map Crown.Key.witness ⊆ r.1 := by
    constructor
    · intro h i m
      obtain ⟨z,k,rfl⟩ := List.mem_map.mp m
      exact (Crown.inText _ _).mp (h k)
    · exact fun h _ m => (Crown.inText _ _).mpr (h (List.mem_map_of_mem _ m))
  simp only [names,more,List.not_mem_nil,false_and,exists_false,or_false]
  simp only [Name,conv,List.not_mem_nil,false_and,exists_false,
    or_false,within,List.nil_subset,true_and,and_true,SelfReport.c,Forced,SelfReport.Worded,
    SelfReport.a,SelfReport.j,List.cons_subset]
  constructor
  · rintro (h|h|h|h)
    · exact Or.inr (Or.inr (Or.inr h))
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · rintro (h|h|h|h)
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr h))
    · exact Or.inr (Or.inl h)
    · exact Or.inl h

theorem someTitle (r : Pack) : (∃ q ∈ titles, within q r) ↔ Lord r := by
  simp only [titles,more,List.not_mem_nil,false_and,exists_false,or_false]
  simp only [Lord,List.not_mem_nil,false_and,exists_false,
    or_false,within,List.nil_subset,true_and,and_true,SelfReport.l,Forced,SelfReport.Worded,
    List.cons_subset]
  rw [or_comm (a:=call ⊆ r.2.2)]

theorem rowCriterion (p : Bool) (r : Pack) :
    Aim p r ↔ ∃ q ∈ rows p, within q r := by
  have more : within (extra p) r ↔ (p = true → effect ⊆ r.2.2) := by
    cases p <;> simp [extra,within]
  rw [Aim,← someName,← someTitle,← more]
  constructor
  · rintro ⟨⟨x,h,u⟩,⟨y,k,v⟩,e⟩
    exact ⟨_,List.mem_flatMap.mpr ⟨x,h,List.mem_map_of_mem _ k⟩,
      (meet _ _ _).mpr ⟨(meet _ _ _).mpr ⟨u,v⟩,e⟩⟩
  · rintro ⟨_,inR,w⟩
    obtain ⟨x,h,z⟩ := List.mem_flatMap.mp inR
    obtain ⟨y,k,rfl⟩ := List.mem_map.mp z
    rw [meet,meet] at w
    exact ⟨⟨x,h,w.1.1⟩,⟨y,k,w.1.2⟩,w.2⟩

theorem optimum (p : Bool) :
    From20 p (optimal p) ∧ size (optimal p) = least p ∧
    ∀ r, EvenAll p r → least p ≤ size r ∧
      (size r = least p → r.1.Perm (optimal p).1 ∧
       r.2.1.Perm (optimal p).2.1 ∧ r.2.2.Perm (optimal p).2.2) := by
  obtain ⟨_,_,special,n,v,_⟩ := valid p
  refine ⟨(exact _ _).mpr ((rowCriterion _ _).mpr ⟨_,special,by simp [within]⟩),n,?_⟩
  intro r ok
  obtain ⟨q,m,a,b,c⟩ := (rowCriterion p r).mp (needed ok)
  obtain ⟨⟨f,g,h⟩,_,lo,unique⟩ := v q m
  obtain ⟨x,x'⟩ := Canon.compare f a
  obtain ⟨y,y'⟩ := Canon.compare g b
  obtain ⟨z,z'⟩ := Canon.compare h c
  unfold size at *
  constructor
  · omega
  · intro eq
    rw [← unique (by omega)]
    exact ⟨x' (by omega),y' (by omega),z' (by omega)⟩

end Canon.Links
