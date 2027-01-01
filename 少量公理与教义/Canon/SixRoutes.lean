import Canon.CombinedTitle

/-! The six irreducible ways of obtaining the two titles from the twenty
candidate clauses. No count given here measures historical probability. -/
namespace Canon.SelfReport
open Logos

abbrev Pair := List Crown.Key × List Key
def Within (a b : Pair) := a.1 ⊆ b.1 ∧ a.2 ⊆ b.2
instance (a b : Pair) : Decidable (Within a b) := by unfold Within;infer_instance

def c := Key.first :: links
def l := Key.second :: links
def a := Sign.andrew.map Crown.Key.witness
def j := Sign.john.map Crown.Key.witness
def options : List Pair :=
  [([],five),(Crown.paired,c),(Crown.six,[]),(Crown.seven,[]),(a,l),(j,l)]

theorem listed :
    options.Nodup ∧ options.length = 6 ∧
    options.map (fun p => p.1.length + p.2.length) = [5,6,6,7,8,9] ∧
    (∀ p ∈ options, p.1.Nodup ∧ p.2.Nodup ∧ 5 ≤ p.1.length + p.2.length ∧
      (p.1.length + p.2.length = 5 → p = ([],five))) ∧
    ∀ p ∈ options, ∀ q ∈ options, Within p q → p = q := by decide

theorem choose (ks : List Crown.Key) (ys : List Key) :
    Aim ks ys ↔ ∃ p ∈ options, Within p (ks,ys) := by
  have conv (l : List Sign.Choice) :
      l ⊆ Crown.text ks ↔ l.map Crown.Key.witness ⊆ ks := by
    constructor
    · intro h i m
      obtain ⟨z,k,rfl⟩ := List.mem_map.mp m
      exact (Crown.inText _ _).mp (h k)
    · exact fun h _ m => (Crown.inText _ _).mpr (h (List.mem_map_of_mem _ m))
  rw [Aim,conv,conv]
  change ((a ⊆ ks ∨ j ⊆ ks ∨ Forced ys .christ) ∧ _) ↔ _
  have append (r : List Crown.Key) :
      Crown.paired ++ r ⊆ ks ↔ Crown.paired ⊆ ks ∧ r ⊆ ks :=
    ⟨fun h => ⟨fun _ m => h (List.mem_append_left _ m),
      fun _ m => h (List.mem_append_right _ m)⟩,
      fun h _ m => (List.mem_append.mp m).elim (fun t => h.1 t) (fun t => h.2 t)⟩
  have c6 : Crown.six = Crown.paired ++ a := rfl
  have c7 : Crown.seven = Crown.paired ++ j := rfl
  have more (p : Pair) (ps : List Pair) :
      (∃ x ∈ p :: ps, Within x (ks,ys)) ↔ Within p (ks,ys) ∨ ∃ x ∈ ps, Within x (ks,ys) := by
    constructor
    · rintro ⟨x,m,h⟩
      rcases List.mem_cons.mp m with rfl|k
      · exact Or.inl h
      · exact Or.inr ⟨_,k,h⟩
    · rintro (h|⟨x,m,h⟩)
      · exact ⟨p,List.mem_cons_self _ _,h⟩
      · exact ⟨x,List.mem_cons_of_mem _ m,h⟩
  simp only [options,more,List.not_mem_nil,false_and,exists_false,or_false]
  simp only [List.exists_mem_cons,List.not_mem_nil,false_and,exists_false,or_false,
    Within,c6,c7,append,List.nil_subset,true_and,and_true,Forced,Worded,c,l,five,
    List.cons_subset]
  constructor
  · rintro ⟨h,t|⟨t,s⟩⟩
    · rcases h with u|v|w
      · exact Or.inr (Or.inr (Or.inl ⟨t,u⟩))
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨t,v⟩)))
      · exact Or.inr (Or.inl ⟨t,w⟩)
    · rcases h with u|v|⟨w,_⟩
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨u,t,s⟩))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨v,t,s⟩))))
      · exact Or.inl ⟨w,t,s⟩
  · rintro (⟨w,t,s⟩|⟨t,w⟩|⟨t,u⟩|⟨t,v⟩|⟨u,p⟩|⟨v,p⟩)
    · exact ⟨Or.inr (Or.inr ⟨w,s⟩),Or.inr ⟨t,s⟩⟩
    · exact ⟨Or.inr (Or.inr w),Or.inl t⟩
    · exact ⟨Or.inl u,Or.inl t⟩
    · exact ⟨Or.inr (Or.inl v),Or.inl t⟩
    · exact ⟨Or.inl u,Or.inr p⟩
    · exact ⟨Or.inr (Or.inl v),Or.inr p⟩

theorem best (ks : List Crown.Key) (ys : List Key) (ok : Aim ks ys) :
    5 ≤ ks.length + ys.length ∧
    (ks.length + ys.length = 5 → ks = [] ∧ ys.Perm five) := by
  obtain ⟨p,mem,x,y⟩ := (choose ks ys).mp ok
  obtain ⟨i,j,h,w⟩ := listed.2.2.2.1 p mem
  change p.1 ⊆ ks at x
  change p.2 ⊆ ys at y
  obtain ⟨a,_⟩ := Canon.compare i x
  obtain ⟨b,perm⟩ := Canon.compare j y
  refine ⟨by omega,fun eq => ?_⟩
  have same := w (by omega)
  have left : p.1.length = 0 := by rw [same];rfl
  have right : p.2 = five := by rw [same]
  exact ⟨List.eq_nil_of_length_eq_zero (by omega),right ▸ perm (by omega)⟩

theorem attained : Aim [] five :=
  (choose _ _).mpr ⟨([],five),List.mem_cons_self _ _,List.Subset.refl _,List.Subset.refl _⟩

theorem honest (ks : List Crown.Key) (ys : List Key) (ok : Aim ks ys)
    (unreliable : Key.correct ∉ ys) : Crown.six ⊆ ks ∨ Crown.seven ⊆ ks := by
  apply (Crown.routes ks).mp
  have direct : Enough Sign.law Sign.christ (Crown.text ks) := by
    apply (Sign.routes _).mpr
    exact ok.1.elim Or.inl fun h => Or.inr (h.resolve_right (fun w => unreliable (w.2 (by decide))))
  have d := ok.2.resolve_right (fun w => unreliable (w.2 (by decide)))
  intro s a
  have z := direct s.v (fun i m => a _ ((Crown.inText _ _).mp m))
  exact ⟨z,a .valid (d (by decide)) _ (a .reading (d (by decide)) _ z)⟩

end Canon.SelfReport
