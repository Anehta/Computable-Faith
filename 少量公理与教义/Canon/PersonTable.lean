import Canon.PersonRule

/-! Factor the enlarged catalogue into a part away from nos. 08 and 22
and a small table that handles their interactions. -/
namespace Canon.Persons
open Free (Data Item)
open Menu (Choice)
open Life (Account)
open Sovereignty (Scene Clause read desired allKeys)
open Logos
open Sovereignty (keys remaining kept unpack Cell cells multiply)
open Menu.Paths (Selection catalog)
set_option maxRecDepth 12288
set_option maxHeartbeats 24000000
set_option synthInstance.maxSize 4096

def core (xs : Selection) : List Clause :=
  ((remaining xs).filter fun k => decide (k ≠ .item .t08)).map Clause.previous
def part (c : Cell) : List Clause := keys (unpack ([],c))

theorem coreMem (k : Clause) (xs : Selection) : k ∈ core xs ↔
    ∃ i ∈ xs, i ≠ .item .t22 ∧ i ≠ .item .t08 ∧ Clause.previous i = k := by
  simp only [core,List.mem_map,List.mem_filter,kept,decide_eq_true_eq,and_assoc]

theorem write (k : Clause) (xs : Selection) (c : Cell) :
    k ∈ keys (unpack (xs,c)) ↔
     (∃ i ∈ remaining xs, Clause.previous i = k) ∨ k ∈ part c := by
  simp only [part,keys,unpack,List.map_append,List.mem_append,remaining,List.filter_nil,
    List.map_nil,List.not_mem_nil,false_or,or_false,← List.mem_map]
  simp only [or_assoc,or_comm,or_left_comm]

theorem never8 (c : Cell) : item .t08 ∉ part c := by
  by_cases h : c.given22 = true <;> by_cases a : c.mode.share = true <;>
    by_cases b : c.mode.inherent = true <;>
    simp [part,item,keys,unpack,remaining,h,a,b]

theorem splitPart (xs : Selection) (c : Cell) (ys : List Clause) :
    keys (unpack (xs,c)) ⊆ item .t08 :: ys ↔ core xs ⊆ ys ∧ part c ⊆ ys := by
  constructor
  · intro h
    refine ⟨?_,?_⟩
    · intro k m
      obtain ⟨i,inOld,n,t,rfl⟩ := (coreMem _ _).mp m
      have ok := h ((write _ _ _).mpr (Or.inl ⟨i,(kept _ _).mpr ⟨inOld,n⟩,rfl⟩))
      exact (List.mem_cons.mp ok).resolve_left (fun e => t (Clause.previous.inj e))
    · intro k m
      have ok := h ((write _ _ _).mpr (Or.inr m))
      exact (List.mem_cons.mp ok).resolve_left (fun e => never8 c (e ▸ m))
  · rintro ⟨a,b⟩ k m
    rcases (write _ _ _).mp m with ⟨i,t,rfl⟩|h
    · by_cases e : i = .item .t08
      · rw [e]; exact List.mem_cons_self _ _
      obtain ⟨g,u⟩ := (kept _ _).mp t
      exact List.mem_cons_of_mem _ (a ((coreMem _ _).mpr ⟨i,g,u,e,rfl⟩))
    exact List.mem_cons_of_mem _ (b h)

abbrev Segment := List Clause × List Mark
def contained (p q : Segment) := p.1 ⊆ q.1 ∧ p.2 ⊆ q.2
def attach (p q : Segment) : Segment := (p.1 ++ q.1,p.2 ++ q.2)
def choices : List Segment := [([item .t08],[]),([],five),([item .t22],four)]
def first28 (c : Cell) : Segment := (item .t08 :: part c,[])
def second28 (c : Cell) : Segment := (part c,if c.given22 then four else five)
def last4 (c : Cell) : Segment := (item .t22 :: part c,four)
def more := cells.filter (fun c => c.mode.inherent && !c.given22)
def variants := (cells.map first28 ++ cells.map second28) ++ more.map last4
def uses (c : Cell) (q : Segment) : Segment := attach (part c,[]) q

instance (p q : Segment) : Decidable (contained p q) := by unfold contained;infer_instance

theorem sixty : more.length = 4 ∧ variants.length = 60 ∧ variants.Nodup := by decide
theorem notNested : ∀ p ∈ variants, ∀ q ∈ variants, contained p q → p = q := by decide
theorem allHere :
    ∀ c ∈ cells, ∀ z ∈ choices, ∃ p ∈ variants, contained p (uses c z) := by decide
theorem enough :
    ∀ p ∈ variants, ∃ c ∈ cells, ∃ z ∈ choices, contained (uses c z) p := by decide

theorem small (ys : List Clause) (l : List Mark) :
    test ys l ↔ ∃ q ∈ choices, contained q (ys,l) := by
  simp [test,choices,contained,four,five,List.cons_subset]
  apply or_congr_right
  constructor
  · rintro ⟨⟨a,b,c,d⟩,e|g⟩
    · exact Or.inl ⟨a,b,e,c,d⟩
    · exact Or.inr ⟨g,a,b,c,d⟩
  · rintro (⟨a,b,e,c,d⟩|⟨e,a,b,c,d⟩)
    · exact ⟨⟨a,b,c,d⟩,Or.inl e⟩
    · exact ⟨⟨a,b,c,d⟩,Or.inr e⟩

theorem join (p q a : Segment) :
    contained (attach p q) a ↔ contained p a ∧ contained q a := by
  simp [contained,attach,List.append_subset,and_assoc,and_comm,and_left_comm]

theorem follow {p q r : Segment} (h : contained p q) (k : contained q r) : contained p r :=
  ⟨List.Subset.trans h.1 k.1,List.Subset.trans h.2 k.2⟩

theorem matchVariants (ys : List Clause) (l : List Mark) :
    (∃ c ∈ cells, part c ⊆ ys) ∧ test ys l ↔ ∃ p ∈ variants, contained p (ys,l) := by
  rw [small]
  constructor
  · rintro ⟨⟨c,m,a⟩,z,n,b⟩
    obtain ⟨p,w,r⟩ := allHere _ m _ n
    exact ⟨p,w,follow r ((join _ _ _).mpr ⟨⟨a,List.nil_subset _⟩,b⟩)⟩
  · rintro ⟨p,w,r⟩
    obtain ⟨c,m,z,n,sub⟩ := enough _ w
    obtain ⟨x,y⟩ := (join _ _ _).mp (follow sub r)
    exact ⟨⟨c,m,x.1⟩,z,n,y⟩

end Canon.Persons
