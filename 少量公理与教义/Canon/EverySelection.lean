import Canon.AllClauses

/-! Exhaustiveness on arbitrary lists of the eighty clauses, including
reorderings and repetitions. The optional first-principle slot is then
added back. No enumeration of two-to-the-eightieth records is needed. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

def selected (p : Plan) : Clause → Prop
  | .previous k => k ∈ p.old
  | .indirect k => k ∈ p.r.1
  | .self k => k ∈ p.r.2.1
  | .duty k => k ∈ p.r.2.2
  | .sharing => p.mode.share = true
  | .owned => p.mode.inherent = true

theorem picked (p : Plan) (k : Clause) : k ∈ keys p ↔ selected p k := by
  cases k <;> by_cases s : p.mode.share = true <;> by_cases t : p.mode.inherent = true <;>
    simp [keys,s,t,selected]

theorem reflects (p q : Plan) : keys p ⊆ keys q ↔ subset p q := by
  have transfer : keys p ⊆ keys q ↔ ∀ k, selected p k → selected q k := by
    exact ⟨fun h k hk => (picked _ _).mp (h ((picked _ _).mpr hk)),
      fun h k hk => (picked _ _).mpr (h _ ((picked _ _).mp hk))⟩
  rw [transfer]
  constructor
  · exact fun h =>
      ⟨fun x => h (.previous x),⟨h .sharing,h .owned⟩,
       fun x => h (.indirect x),fun x => h (.self x),fun x => h (.duty x)⟩
  rintro ⟨old,⟨s,t⟩,a,c,d⟩ k
  cases k with
  | previous _ => exact fun e => old e
  | indirect _ => exact fun e => a e
  | self _ => exact fun e => c e
  | duty _ => exact fun e => d e
  | sharing => exact s
  | owned => exact t

def insert (k : Clause) (p : Plan) : Plan :=
  match k with
  | .previous i => {p with old := i :: p.old}
  | .indirect i => {p with r := (i :: p.r.1,p.r.2)}
  | .self i => {p with r := (p.r.1,i :: p.r.2.1,p.r.2.2)}
  | .duty i => {p with r := (p.r.1,p.r.2.1,i :: p.r.2.2)}
  | .sharing => {p with mode := {p.mode with share := true}}
  | .owned => {p with mode := {p.mode with inherent := true}}

def parse (xs : List Clause) : Plan := xs.foldr insert ⟨plain,[],[],[],[]⟩

theorem parseAll (xs : List Clause) (k : Clause) : k ∈ keys (parse xs) ↔ k ∈ xs := by
  induction xs with
  | nil => simp [parse,keys,plain]
  | cons i xs ih =>
    change k ∈ keys (insert i (parse xs)) ↔ _
    rw [List.mem_cons,← ih,picked,picked]
    cases i <;> cases k <;> simp [insert,selected]

theorem chargeOnce (xs : List Clause) : (keys (parse xs)).length ≤ xs.length := by
  induction xs with
  | nil => simp [parse,keys,plain]
  | cons i xs ih =>
    change (keys (insert i (parse xs))).length ≤ _
    rw [terms,List.length_cons]
    rw [terms] at ih
    cases i <;> simp [insert,Links.size,charge] at * <;> omega

theorem arbitrary (xs : List Clause) (legalList : xs ⊆ allKeys) :
    Enough read desired xs ↔ ∃ u ∈ table, keys (unpack u) ⊆ xs := by
  have good : valid (parse xs) :=
    (inMenu _).mp (fun k mem => legalList ((parseAll xs k).mp mem))
  have eq : Enough read desired xs ↔ covers (parse xs) := by
    rw [covers,and_iff_right good,← flat]
    exact ⟨fun h w a => h w (fun k hk => a _ ((parseAll xs k).mpr hk)),
      fun h w a => h w (fun k hk => a _ ((parseAll xs k).mp hk))⟩
  rw [eq,complete _ good]
  constructor
  · rintro ⟨u,h,sub⟩
    exact ⟨u,h,fun k hk => (parseAll xs k).mp ((reflects _ _).mpr sub hk)⟩
  · rintro ⟨u,h,sub⟩
    exact ⟨u,h,(reflects _ _).mp (fun k hk => (parseAll xs k).mpr (sub hk))⟩

theorem different {u v : Pair} (i : u ∈ table) (j : v ∈ table)
    (inc : keys (unpack u) ⊆ keys (unpack v)) : u = v :=
  unique i j ((reflects _ _).mp inc)

theorem cannotDrop {u : Pair} (i : u ∈ table) (xs : List Clause)
    (sub : xs ⊆ keys (unpack u)) (done : Enough read desired xs) :
    keys (unpack u) ⊆ xs := by
  have allowed := (inMenu _).mpr (irreducible u i).2.1.1
  obtain ⟨v,h,k⟩ := (arbitrary xs (List.Subset.trans sub allowed)).mp done
  rw [different h i (List.Subset.trans k sub)] at k
  exact k

theorem allWithA0 (xs : List (Option Clause)) (inc : xs.filterMap id ⊆ allKeys) :
    Enough (Existence.law read) (Existence.actual desired) xs ↔
      none ∈ xs ∧ ∃ u ∈ table, keys (unpack u) ⊆ xs.filterMap id := by
  rw [Existence.price,arbitrary _ inc]

theorem lowerA0 (xs : List (Option Clause)) (inc : xs.filterMap id ⊆ allKeys)
    (ok : Enough (Existence.law read) (Existence.actual desired) xs) : 33 ≤ xs.length := by
  let p := parse (xs.filterMap id)
  have v : valid p := (inMenu _).mp fun k hk => inc ((parseAll _ k).mp hk)
  have law := ((Existence.price _ _ _).mp ok).2
  have full := (flat p).mp (fun w h => law w fun k hk => h _ ((parseAll _ k).mpr hk))
  have okat : Budget p.mode false (Menu.Paths.direct p.old) (keys p).length :=
    ⟨p.old,p.r,v,full,fun t => (Bool.false_ne_true t).elim,Nat.le_refl _,
     Nat.le_of_eq (terms p).symm⟩
  have low := (absoluteFloor _ _ _ _ _ ((noTextCost _ _ _ _).mp okat)).2.1
  exact Nat.le_trans (Nat.succ_le_succ (Nat.le_trans low (chargeOnce _))) (Existence.below xs ok)

theorem exactMinimum :
    ∃ xs : List (Option Clause), xs.filterMap id ⊆ allKeys ∧
      Enough (Existence.law read) (Existence.actual desired) xs ∧ xs.length = 33 := by
  obtain ⟨x,r,inc,ok,_,_,lim⟩ := (examplesA0 33).1.mpr (Nat.le_refl _)
  let p : Plan := ⟨natural,x,r⟩
  have sub : (Existence.includeA0 (keys p)).filterMap id ⊆ allKeys := by
    have trim (zs : List Clause) : (zs.map some).filterMap id = zs := by
      induction zs with
      | nil => rfl
      | cons k ks ih => simp [ih]
    simpa [Existence.includeA0,trim,p] using inc
  exact ⟨_,sub,ok,Nat.le_antisymm lim (lowerA0 _ sub ok)⟩

end Canon.Sovereignty
