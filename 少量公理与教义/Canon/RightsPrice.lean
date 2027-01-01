import Canon.Simultaneous

/-! Exact prices for each of the four choices of optional rules.
No exchange rate between text positions and substantive clauses is assumed. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

open Menu.Paths (Clean direct isArticle)
open Links (size)

def saved (b : Policy) := (b.share || b.inherent).toNat
def supplement (b : Policy) := if b.inherent then 3 else 5
def extra (b : Policy) := supplement b + charge b - saved b
def best (b : Policy) : Pack :=
  if b.inherent then ([],[],[.anointed,.sole,.title]) else Links.optimal true

def Price (b : Policy) (avoid : Bool) (n w t : Nat) :=
  ∃ (xs : Selection) (y : Dual.Row) (r : Pack), legal r ∧
    Scripture.keep Repair.removed y = true ∧ Jointly b xs y r ∧
    Clean avoid xs ∧ direct xs ≤ n ∧ xs.length + size r + charge b ≤ w ∧ y.length ≤ t

theorem bound (b : Policy) (r : Pack) (h : Aim true (add b r)) :
    supplement b ≤ size r := by
  have k := ((Links.optimum true).2.2 (add b r) ((Links.exactAll _ _).mpr h)).1
  rw [show Links.least true = 5 by rfl] at k
  by_cases e : b.inherent = true
  · simp [add,e,size,Links.effect] at k
    simp [supplement,e,size];omega
  · simpa [supplement,add,e] using k

theorem make (b : Policy) :
    legal (best b) ∧ Aim true (add b (best b)) ∧ Key.title ∈ (best b).2.2 ∧
    size (best b) = supplement b := by
  by_cases h : b.inherent = true
  · simp only [legal,best,h,if_true,add,supplement]
    exact ⟨by decide,
      ⟨Or.inr (Or.inr (Or.inr (by decide))),Or.inr (Or.inr (by decide)),fun _ => by decide⟩,
      by decide,rfl⟩
  · simp only [legal,best,h,if_false,add,supplement]
    exact ⟨by decide,(Links.exact _ _).mp (Links.optimum true).1,by decide,rfl⟩

theorem savedOne {b : Policy} (on : active b) : saved b = 1 := by
  rcases on with h|h <;> simp [saved,h]

theorem savedZero {b : Policy} (off : ¬ active b) : saved b = 0 := by
  simp only [active,not_or] at off
  simp [saved,show b.share = false by exact Bool.eq_false_iff.mpr off.1,
    show b.inherent = false by exact Bool.eq_false_iff.mpr off.2]

theorem transfer (b : Policy) (g : Bool) (n w t : Nat) :
    Price b g n w t ↔
    extra b ≤ w ∧ Exchange.Fits g (n + saved b) (w - extra b) t := by
  constructor
  · rintro ⟨xs,y,r,yes,clean,h,guard,cap,lim,pages⟩
    obtain ⟨pair,gate22,aim⟩ := (jointRule _ _ _ _ yes).mp h
    have k := bound _ _ aim
    by_cases on : active b
    · have positive : 1 ≤ supplement b := by unfold supplement;split <;> decide
      have d : direct (.item .t22 :: xs) = direct xs + 1 := rfl
      have safe : Clean g (.item .t22 :: xs) := by
        intro refuse
        obtain ⟨a,c⟩ := guard refuse
        simp [a,c]
      unfold extra
      rw [savedOne on]
      exact ⟨by omega,.item .t22 :: xs,y,clean,pair,safe,by omega,
        by rw [List.length_cons];omega,pages⟩
    · have need := gate22.resolve_right (fun q => on q.1)
      unfold extra
      rw [savedZero on]
      exact ⟨by omega,xs,y,clean,(toEarlier need).mp pair,guard,by omega,by omega,pages⟩
  · rintro ⟨paid,xs,y,screen,pair,guard,cap,lim,lines⟩
    obtain ⟨yes,aim,title,len⟩ := make b
    have used := direct22 pair
    by_cases on : active b
    · let zs := xs.erase (.item .t22)
      have perm : xs.Perm (.item .t22 :: zs) := List.perm_cons_erase used
      have strict : Paired (.item .t22 :: zs) y := by
        intro m v h
        exact pair m v ⟨fun c hc => h.1 c (perm.subset hc),h.2⟩
      have h := (jointRule b zs y _ yes).mpr ⟨strict,Or.inr ⟨on,title⟩,aim⟩
      have avoid : Clean g zs := by
        intro refuse
        have inc : zs ⊆ xs := List.erase_subset _ _
        exact ⟨fun q => (guard refuse).1 (inc q),fun q => (guard refuse).2 (inc q)⟩
      have length := perm.length_eq
      rw [List.length_cons] at length
      have directEq : direct xs = direct zs + 1 := (List.Perm.filter isArticle perm).length_eq
      rw [savedOne on] at cap
      unfold extra at paid lim
      rw [savedOne on] at paid lim
      exact ⟨zs,y,best b,yes,screen,h,avoid,by omega,by omega,lines⟩
    · have h := (jointRule b xs y _ yes).mpr ⟨(toEarlier used).mpr pair,Or.inl used,aim⟩
      rw [savedZero on] at cap
      unfold extra at paid lim
      rw [savedZero on] at paid lim
      exact ⟨xs,y,best b,yes,screen,h,guard,by omega,by omega,lines⟩

theorem frontier (b : Policy) (g : Bool) (n w t : Nat) :
    Price b g n w t ↔
    extra b ≤ w ∧ Exchange.guard g (n + saved b) (w - extra b) t := by
  rw [transfer,Exchange.frontier]

theorem oldRate (g : Bool) (n w t : Nat) :
    Price plain g n w t ↔ Links.price true g n w t := by
  rw [frontier,Links.frontier];rfl

theorem sharedRate (g : Bool) (n w t : Nat) :
    Price common g n w t ↔ Links.price true g (n+1) w t := by
  rw [frontier,Links.frontier];rfl

theorem essentialRate (g : Bool) (n w t : Nat) :
    Price natural g n w t ↔ Links.price true g (n+1) (w+2) t := by
  rw [frontier,Links.frontier]
  change (3 ≤ w ∧ Exchange.guard g (n+1) (w-3) t) ↔
    5 ≤ w+2 ∧ Exchange.guard g (n+1) (w+2-5) t
  rw [show w+2-5 = w-3 by omega]
  exact and_congr_left fun _ => by omega

theorem bothRate (g : Bool) (n w t : Nat) :
    Price double g n (w+1) t ↔ Price natural g n w t := by
  rw [frontier,frontier]
  change (4 ≤ w+1 ∧ Exchange.guard g (n+1) (w+1-4) t) ↔
    3 ≤ w ∧ Exchange.guard g (n+1) (w-3) t
  rw [show w+1-4 = w-3 by omega]
  exact and_congr_left fun _ => by omega

theorem at23 (g : Bool) (w t : Nat) :
    (Price common g 23 w t ↔
       (525 ≤ t ∧ 43 ≤ w) ∨ (527 ≤ t ∧ 40 ≤ w) ∨ (529 ≤ t ∧ 39 ≤ w)) ∧
    (Price natural g 23 w t ↔
       (525 ≤ t ∧ 41 ≤ w) ∨ (527 ≤ t ∧ 38 ≤ w) ∨ (529 ≤ t ∧ 37 ≤ w)) := by
  rw [sharedRate,essentialRate,show 23 + 1 = 24 by rfl,
    Links.atCap,Links.atCap,show Links.least true = 5 by rfl]
  omega

theorem unrestricted (w t : Nat) :
    (Price common false 31 w t ↔ 34 ≤ w ∧ 525 ≤ t) ∧
    (Price natural false 31 w t ↔ 32 ≤ w ∧ 525 ≤ t) := by
  rw [frontier,frontier,Exchange.guard,Exchange.guard]
  change ((5 ≤ w ∧ 24 ≤ 32 ∧ ((525 ≤ t ∧ 29 ≤ w-5) ∨ (527 ≤ t ∧ 29 ≤ w-5) ∨
    (529 ≤ t ∧ 29 ≤ w-5))) ↔ _) ∧ ((3 ≤ w ∧ 24 ≤ 32 ∧
    ((525 ≤ t ∧ 29 ≤ w-3) ∨ (527 ≤ t ∧ 29 ≤ w-3) ∨ (529 ≤ t ∧ 29 ≤ w-3))) ↔ _)
  omega

theorem absoluteFloor (b : Policy) (g : Bool) (n w t : Nat) (h : Price b g n w t) :
    23 ≤ n ∧ 32 ≤ w ∧ 525 ≤ t := by
  obtain ⟨paid,k,cost⟩ := (frontier _ _ _ _ _).mp h
  have plus : saved b ≤ 1 := by cases b with | mk s i => cases s <;> cases i <;> decide
  have low : 3 ≤ extra b := by cases b with | mk s i => cases s <;> cases i <;> decide
  have minimum (r u : Bool) : 29 ≤ Exchange.cost g (n+saved b) r u := by
    cases g <;> cases r <;> cases u <;> simp [Exchange.cost] <;> (repeat' split) <;> omega
  have a := minimum false false
  have c := minimum true false
  have d := minimum true true
  omega

end Canon.Sovereignty
