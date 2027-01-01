import Basis.PairedRecord

namespace Basis.Paired
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

def equalSum {A B : Type} [DecidableEq A] [DecidableEq B] : DecidableEq (Sum A B)
  | .inl a,.inl b => match decEq a b with
    | isTrue h => isTrue (congrArg Sum.inl h)
    | isFalse h => isFalse (fun e => h (Sum.inl.inj e))
  | .inr a,.inr b => match decEq a b with
    | isTrue h => isTrue (congrArg Sum.inr h)
    | isFalse h => isFalse (fun e => h (Sum.inr.inj e))
  | .inl _,.inr _ => isFalse (fun e => nomatch e)
  | .inr _,.inl _ => isFalse (fun e => nomatch e)

instance markEq : DecidableEq Mark := @equalSum Input Jordan.Test equalSum _

instance (priority := high) markBEq : BEq Mark := ⟨fun x y => decide (x = y)⟩
instance lawful : LawfulBEq Mark where
  eq_of_beq h := of_decide_eq_true h
  rfl := decide_eq_true rfl

inductive Kind where
  | birth | reply | role
  deriving Repr, DecidableEq

def kind : Mark → Kind
  | .inl (.inl _) => .birth
  | .inl (.inr _) => .reply
  | .inr _ => .role

def gate : Kind → Mark
  | .birth => .inl (.inl .knowledge)
  | .reply => .inl (.inr .discerning)
  | .role => .inr .title

def kinds := [Kind.birth,.reply,.role]
theorem allCases (k) : k ∈ kinds := by cases k <;> decide

def ask (r : List Input) : List Mark := r.map Sum.inl
def act (r : List Jordan.Test) : List Mark := r.map Sum.inr
def family : Kind → List (List Mark)
  | .birth => [ask child]
  | .reply => [ask (self .well),ask (self .court)]
  | .role => Jordan.ways.map act

def paths := family .birth ++ family .reply ++ family .role
def weight : Kind → Nat | .birth => 12 | .reply => 11 | .role => 7
def assembled (xs : List Mark) (k : Kind) := ∃ r ∈ family k, r ⊆ xs
theorem property (k) :
    ∀ r ∈ family k, r.Nodup ∧ weight k ≤ r.length ∧ gate k ∈ r ∧
      ∀ e ∈ r, kind e = k := by cases k <;> decide

theorem options : paths.length = 10 ∧ paths.Nodup ∧
    ∀ r ∈ paths, ∀ s ∈ paths, (∀ i ∈ r, i ∈ s) → r = s := by decide

variable (xs : List Mark)
theorem three : guarantees xs ↔ ∃ k, assembled xs k := by
  rw [exact,grants,membership,Jordan.fee]
  have cp (r) : (∀ i ∈ r, aSide xs i) ↔ ask r ⊆ xs := by
    simp only [ask,List.subset_def,List.forall_mem_map,aSide]
  have ct (r) : Jordan.contains (side xs) r ↔ act r ⊆ xs := by
    simp only [act,List.subset_def,List.forall_mem_map,side,Jordan.contains]
  simp only [cp,ct]
  constructor
  · rintro ((a|⟨v,a⟩)|⟨r,m,a⟩)
    · exact ⟨.birth,_,by decide,a⟩
    · exact ⟨.reply,_,by cases v <;> decide,a⟩
    exact ⟨.role,_,List.mem_map.mpr ⟨_,m,rfl⟩,a⟩
  rintro ⟨k,r,m,a⟩
  cases k with
  | birth =>
    have e : r = ask child := List.mem_singleton.mp m
    exact .inl (.inl (e ▸ a))
  | reply =>
    simp only [family,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl
    · exact .inl (.inr ⟨.well,a⟩)
    exact .inl (.inr ⟨.court,a⟩)
  | role =>
    obtain ⟨s,n,rfl⟩ := List.mem_map.mp m
    exact .inr ⟨_,n,a⟩

theorem minimal : guarantees xs ↔ ∃ r ∈ paths, r ⊆ xs := by
  rw [three]
  simp only [paths,List.mem_append]
  constructor
  · rintro ⟨k,r,h,a⟩
    refine ⟨_,?_,a⟩
    cases k
    · exact .inl (.inl h)
    · exact .inl (.inr h)
    · exact .inr h
  rintro ⟨r,(m|m)|m,h⟩
  · exact ⟨.birth,r,m,h⟩
  · exact ⟨.reply,r,m,h⟩
  exact ⟨.role,r,m,h⟩

theorem cannotDrop (m : xs ∈ paths) (i) (h : i ∈ xs) :
    ¬guarantees (xs.erase i) := by
  intro g
  obtain ⟨r,p,u⟩ := (minimal _).mp g
  have e := options.2.2 _ p _ m (fun _ t => List.mem_of_mem_erase (u t))
  have l : ∀ r ∈ paths, List.Nodup r := by decide
  subst r
  exact (l _ m).not_mem_erase (u h)

end Basis.Paired
