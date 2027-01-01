import Canon.Withdraw

/-! Sharp cost of tolerating k missing recognition steps. The finite part
uses only 16 subsets of four disjoint witnesses and three minimal records
of a title justification. The lower bound applies to arbitrary packs. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)


open Links (size within)
set_option maxHeartbeats 15000000
set_option maxRecDepth 8192
set_option synthInstance.maxSize 4096

def variants : List Way → List (List Way)
  | [] => [[]]
  | w::l => variants l ++ (variants l).map (w::·)

theorem filterVariant (f : Way → Bool) (l : List Way) : l.filter f ∈ variants l := by
  induction l with
  | nil => exact List.mem_cons_self _ _
  | cons w l ih =>
    rw [variants,List.mem_append,List.filter_cons]
    split
    · exact Or.inr (List.mem_map_of_mem (w::·) ih)
    · exact Or.inl ih

def mergeWays : List Way → Pack
  | [] => ([],[],[])
  | w::l => Links.both (support w) (mergeWays l)

theorem collect (l : List Way) (r : Pack) (h : ∀ w ∈ l, within (support w) r) :
    within (mergeWays l) r := by
  induction l with
  | nil => simp [mergeWays,within]
  | cons w l ih =>
    rw [mergeWays,Links.meet]
    exact ⟨h w (List.mem_cons_self _ _),ih (fun x m => h x (List.mem_cons_of_mem _ m))⟩

def tokens : List Pack :=
  [([Crown.Key.reading],[],effect),([],[SelfReport.Key.second],effect),([],[],Links.call)]

theorem atLeastOne (r : Pack) (h : Aim true r) : ∃ t ∈ tokens, within t r := by
  have e := h.2.2 rfl
  rcases h.2.1 with d|q|t
  · exact ⟨([Crown.Key.reading],[],effect),by decide,by
      simpa [within,List.cons_subset] using And.intro (d (by decide : Crown.Key.reading ∈ Crown.paired)) e⟩
  · have keep : SelfReport.Key.second ∈ r.2.1 := q.1
    exact ⟨([],[SelfReport.Key.second],effect),by decide,by simpa [within,List.cons_subset] using And.intro keep e⟩
  · exact ⟨([],[],Links.call),by decide,by simpa [within] using t⟩

def lossCost : Nat → Nat
  | 0 => 0
  | 1 => 4
  | 2 => 8
  | _ => 13

theorem inspection16 :
    ∀ l ∈ variants ways, ∀ k ∈ ([0,1,2,3] : List Nat), k < l.length →
      ∀ t ∈ tokens, Links.clean (Links.both (mergeWays l) t) ∧
        5 + lossCost k ≤ size (Links.both (mergeWays l) t) := by decide

theorem lossLimit {k : Nat} {r : Pack} (enough : k < (ready r).length) :
    k ∈ ([0,1,2,3] : List Nat) := by
  have le : (ready r).length ≤ 4 := List.length_filter_le _ ways
  simp only [List.mem_cons,List.not_mem_nil]
  omega

theorem lossBound (b : Policy) (r : Pack) (k : Nat)
    (high : k < (ready r).length) (h : Aim true (add b r)) :
    supplement b + lossCost k ≤ size r := by
  obtain ⟨t,mem,part⟩ := atLeastOne _ h
  have more : within r (add b r) := by
    obtain ⟨x,y,z⟩ := unchanged b r
    exact ⟨by rw [x]; exact fun _ e => e,by rw [y]; exact fun _ e => e,z⟩
  have inc := (Links.meet (mergeWays (ready r)) t (add b r)).mpr
    ⟨transitive (collect (ready r) r (fun w a => (readyList r w).mp a)) more,part⟩
  obtain ⟨⟨x,y,z⟩,low⟩ :=
    inspection16 _ (filterVariant _ ways) k (lossLimit high) high t mem
  have a := (Canon.compare x inc.1).1
  have c := (Canon.compare y inc.2.1).1
  have d := (Canon.compare z inc.2.2).1
  by_cases g : b.inherent = true
  · simp [add,g,Links.effect] at a c d
    simp only [size] at low
    simp only [supplement,g,if_true,size]; omega
  · simp [add,g] at a c d
    simp only [size] at low
    simp [supplement,g,size]; omega

def reserve (b : Policy) (k : Nat) : Pack :=
  Links.both (mergeWays (ways.take (k+1))) ([],[],if b.inherent then [Key.title] else Links.call)

theorem usable (b : Policy) (k : Nat) (hk : k ∈ ([0,1,2,3] : List Nat)) :
    legal (reserve b k) ∧ Key.title ∈ (reserve b k).2.2 ∧
    size (reserve b k) = supplement b + lossCost k ∧ Aim true (add b (reserve b k)) ∧
    k < (ready (reserve b k)).length ∧ Links.call ⊆ (add b (reserve b k)).2.2 := by
  rw [Links.rowCriterion]
  unfold legal
  simp at hk
  cases b with
  | mk u v => cases u <;> cases v <;> rcases hk with rfl|rfl|rfl|rfl <;> decide

def ResilientBudget (b : Policy) (k : Nat) (g : Bool) (n w : Nat) :=
  ∃ (xs : Selection) (r : Pack), legal r ∧ Robust b xs r k ∧ Menu.Paths.Clean g xs ∧
    Menu.Paths.direct xs ≤ n ∧ xs.length + size r + charge b ≤ w

theorem resilientPrice (b : Policy) (k : Nat) (g : Bool) (n w : Nat) :
    ResilientBudget b k g n w ↔ k < 4 ∧ 24 ≤ n+saved b ∧
      Menu.Paths.price g (n+saved b) + extra b + lossCost k ≤ w := by
  constructor
  · rintro ⟨xs,r,yes,ok,protect,d,lim⟩
    obtain ⟨base,high,_⟩ := (robustCriterion b xs r yes k).mp ok
    have le : (ready r).length ≤ 4 := List.length_filter_le _ ways
    have lower := lossBound b r k high ((criterion _ _ _ yes).mp base).2.2
    obtain ⟨leg,aim,tit,len⟩ := make b
    have sufficient := switch base yes leg aim tit
    have h : Budget b g n (w - lossCost k) :=
      ⟨xs,best b,leg,sufficient,protect,d,by omega⟩
    obtain ⟨a,c⟩ := (formula _ _ _ _).mp h
    exact ⟨by omega,a,by omega⟩
  · rintro ⟨small,cap,room⟩
    obtain ⟨xs,r,leg,ok,p,d,c⟩ := (formula b g n (w-lossCost k)).mpr ⟨cap,by omega⟩
    have low := bound _ _ ((criterion _ _ _ leg).mp ok).2.2
    obtain ⟨yes,tit,len,aim,high,ct⟩ := usable b k (by simp only [List.mem_cons,List.not_mem_nil]; omega)
    exact ⟨xs,reserve b k,yes,(robustCriterion _ _ _ yes _).mpr
      ⟨switch ok leg yes aim tit,high,fun _ => Or.inr ct⟩,p,d,by omega⟩

theorem holdWeak (k w : Nat) :
    ResilientBudget common k true 23 w ↔ k < 4 ∧ 43 + lossCost k ≤ w := by
  rw [resilientPrice]
  exact and_congr_right (fun _ => and_iff_right (Nat.le_refl 24))

theorem holdStrong (k w : Nat) :
    ResilientBudget natural k true 23 w ↔ k < 4 ∧ 41 + lossCost k ≤ w := by
  rw [resilientPrice]
  exact and_congr_right (fun _ => and_iff_right (Nat.le_refl 24))

end Canon.Sovereignty
