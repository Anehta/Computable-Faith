import Basis.Square

namespace Basis.Casebook
open Seven Fusion Post Previous Canon.Free Variant
set_option maxHeartbeats 5800000
set_option maxRecDepth 4096

inductive Fee where
  | assumption (k : Key)
  | edge (i : Edge)
  | person | right | point
  deriving DecidableEq

inductive Aim where
  | alone | together | lord
  deriving DecidableEq, Repr

def offered := keys.map Fee.assumption ++ options.map Fee.edge ++ [.right,.person,.point]
def pay (w : World) : Fee → Prop
  | .assumption k => Short.useAt w.b.v k
  | .edge i => link w i
  | .person => Join.align (test w.b)
  | .right => Service.sacred w.b
  | .point => Nine.up w.b.v

theorem count : offered.length = 128 ∧ (Canon.Existence.includeA0 offered).length = 129 := by
  simp [offered,Canon.Existence.includeA0,counted,seven.2.1]

theorem available (x : Fee) : x ∈ offered := by
  cases x with
  | assumption k => simp [offered,everything]
  | edge i => simp [offered,seven.2.2 i]
  | _ => simp [offered]

def title (w : World) : Wish → Prop
  | .two => thesis w.b
  | .eighteen => thesis (other w)
  | .both => thesis w.b ∧ thesis (other w)

def goal (a : Aim) (i : Wish) (w : World) := title w i ∧ match a with
  | .alone => True
  | .together => fragment w.b.v
  | .lord => fragment w.b.v ∧ w.b.v.a.lord w.b.v.a.jesus ∧ Service.person w.b

def project : Fee → Option Key
  | .assumption k => some k
  | _ => none
def chosen (xs : List Fee) := xs.filterMap project

theorem pick (xs) (k) : k ∈ chosen xs ↔ Fee.assumption k ∈ xs := by
  rw [chosen,List.mem_filterMap]
  constructor
  · rintro ⟨x,m,e⟩
    cases x with
    | assumption j =>
      obtain rfl := Option.some.inj e
      exact m
    | _ => contradiction
  · exact fun h => ⟨_,h,rfl⟩

def pack (point : Bool) (l : List Key) :=
  l.map Fee.assumption ++ if point then [Fee.point] else []

theorem union {α : Type} {l r s : List α} :
    l ++ r ⊆ s ↔ l ⊆ s ∧ r ⊆ s :=
  ⟨fun f => ⟨fun _ m => f (List.mem_append.mpr (.inl m)),
    fun _ m => f (List.mem_append.mpr (.inr m))⟩,
    fun ⟨a,b⟩ _ m => (List.mem_append.mp m).elim (fun h => a h) (fun h => b h)⟩

theorem packed (p) (l) (xs : List Fee) :
    pack p l ⊆ xs ↔ l ⊆ chosen xs ∧ (p = true → Fee.point ∈ xs) := by
  have h : l.map Fee.assumption ⊆ xs ↔ l ⊆ chosen xs := by
    constructor
    · exact fun a k m => (pick _ _).mpr (a (List.mem_map.mpr ⟨k,m,rfl⟩))
    · intro a k m
      obtain ⟨j,e,rfl⟩ := List.mem_map.mp m
      exact (pick _ _).mp (a e)
  cases p <;> simp [pack,union,h]

def solo := [pack true Nine.life,pack false Nine.list]
def shared := pack false Short.menu :: Four.pairs.map (fun x => pack true (Four.fixed ++ x))
def royal := shared.map (fun xs => Fee.right :: Fee.assumption .lordName :: xs)
def batches : Aim → List (List Fee)
  | .alone => solo
  | .together => shared
  | .lord => royal

def covers (xs : List Fee) (ls : List (List Fee)) := ∃ l ∈ ls, l ⊆ xs
def based (xs : List Fee) (p : Setting → Prop) :=
  ∀ v, Short.allows v (chosen xs) → (Fee.point ∈ xs → Nine.up v) → p v

theorem alone (xs) : based xs Nine.result ↔ covers xs solo := by
  simp only [based,covers,solo,List.mem_cons,List.not_mem_nil,or_false,
    or_and_right,exists_or,exists_eq_left,packed]
  by_cases e : Fee.point ∈ xs
  · constructor
    · intro g
      exact .inl ⟨(Nine.direct _).mp (fun v h a => g v a (fun _ => h)),fun _ => e⟩
    · rintro (⟨s,_⟩|⟨s,_⟩) v h k
      · exact (Nine.direct _).mpr s v (k e) h
      · exact (Nine.exact _).mpr s v h
  · simp [e]
    exact Nine.exact _

theorem together (xs) : based xs fragment ↔ covers xs shared := by
  constructor
  · intro h
    by_cases p : Fee.point ∈ xs
    · obtain ⟨m,l,b,s⟩ := (Four.exact _).mp (fun v u a => h v a (fun _ => u))
      exact ⟨_,List.mem_cons.mpr (.inr (List.mem_map.mpr ⟨l,b,rfl⟩)),
        (packed _ _ _).mpr ⟨union.mpr ⟨m,s⟩,fun _ => p⟩⟩
    · have e := (Short.exact _).mp (fun v a => h v a (fun g => (p g).elim))
      exact ⟨_,List.mem_cons_self _ _,(packed _ _ _).mpr ⟨e,by simp⟩⟩
  · rintro ⟨l,m,b⟩ v a u
    rcases List.mem_cons.mp m with rfl|t
    · exact (Short.exact _).mpr ((packed _ _ _).mp b).1 v a
    obtain ⟨r,f,rfl⟩ := List.mem_map.mp t
    obtain ⟨s,p⟩ := (packed _ _ _).mp b
    obtain ⟨g,d⟩ := union.mp s
    exact (Four.exact _).mpr ⟨g,r,f,d⟩ _ (u (p rfl)) a

theorem lord (xs) : covers xs royal ↔
    Fee.right ∈ xs ∧ Fee.assumption .lordName ∈ xs ∧ covers xs shared := by
  constructor
  · rintro ⟨l,m,s⟩
    obtain ⟨b,y,rfl⟩ := List.mem_map.mp m
    obtain ⟨r,n,d⟩ := (List.cons_subset.mp s).imp_right List.cons_subset.mp
    exact ⟨r,n,b,y,d⟩
  · rintro ⟨r,n,l,m,e⟩
    exact ⟨_,List.mem_map.mpr ⟨l,m,rfl⟩,List.cons_subset.mpr ⟨r,List.cons_subset.mpr ⟨n,e⟩⟩⟩

end Basis.Casebook
