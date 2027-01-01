import Register144
/-! A direct proof of the title without any premise about Simeon.
The positive direction uses no formula with 'christ' in its antecedent.
The sufficient criterion is a visible interpretation H03. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

private def byEquality {α : Type} [DecidableEq α] (x : α) (ys : List α) :
    Decidable (x ∈ ys) := inferInstance
local instance memTicket (x : Scope.Ticket) (ys : List Scope.Ticket) :
    Decidable (x ∈ ys) := byEquality x ys
local instance memToken (x : Token) (ys : List Token) :
    Decidable (x ∈ ys) := byEquality x ys
local instance memOpt (x : Option Token) (ys : List (Option Token)) :
    Decidable (x ∈ ys) := byEquality x ys

namespace Recognition
open LastDay
open Scope (k b c)
def royalRecord : List Scope.Ticket :=
  [k .namesake,k .childWord,k .report,k .bodily,k .permanent,k .ascentRecord,
   k .honor,k .installation,k .afterThird,k .succession,b .david]
def foundation := royalRecord ++
  [c (.work .strength),c (.work .commission),c (.work .teaching),
   c (.work .initial),c (.work .tenure)]
def first := foundation.map old ++ [add .descent,add .covenant,add .title]
def narrow := first ++ [old (b .king),old (b .later)]
def named (m : Model) := entitled m.s (name m.s)
def unique (m : Model) := Simeon.unique m.s.w ∧ answer m.s m.r .credentials

theorem numbers : (includeA0 first).length = 20 ∧ (includeA0 narrow).length = 22 ∧
    first.Nodup ∧ narrow.Nodup ∧ old (b .assurance) ∉ narrow ∧ old (b .death) ∉ narrow ∧
    old (b .king) ∉ first ∧ old (b .later) ∉ first :=
  ⟨rfl,rfl,by decide,by decide,by decide,by decide,by decide,by decide⟩

theorem support : first ⊆ narrow ∧ narrow ⊆ fixed := by
  refine ⟨fun _ m => List.mem_append.mpr (.inl m),?_⟩
  have sub : foundation ⊆ Scope.menu true := by decide
  have b' (x : Bonus) : old (b x) ∈ fixed :=
    List.mem_append.mpr (.inl (List.mem_map.mpr ⟨b x,by cases x <;> decide,rfl⟩))
  intro i m
  rcases List.mem_append.mp m with h|h
  · rcases List.mem_append.mp h with u|u
    · obtain ⟨j,t,rfl⟩ := List.mem_map.mp u
      exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,sub t,rfl⟩))
    simp only [List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl <;> exact List.mem_append.mpr
      (.inr (List.mem_map.mpr ⟨_,listed _,rfl⟩))
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl <;> exact b' _

theorem reignOf (s : Scene) (h : Scope.paid s royalRecord) :
    alone (chair s) (name s) ∧
    ∀ t, (data s).ascent ≤ t → (data s).lives (data s).jesus t := by
  let a := data s
  have w : a.named a.conceived = some a.word := h (k .childWord) (by decide)
  have j : a.named a.conceived = some a.jesus := h (k .namesake) (by decide)
  have same : a.word = a.jesus := Option.some.inj (w.symm.trans j)
  have up : a.ascends a.word a.ascent := h (k .ascentRecord) (by decide)
  rw [same] at up
  have honor : a.seat a.jesus a.ascent := h (k .honor) (by decide) up
  have seat : a.throne a.ascent = some a.jesus := h (k .installation) (by decide) honor
  have witness : ∃ t, a.died < t ∧ t ≤ a.third ∧ (reg s.w).testimony a.jesus t :=
    h (k .report) (by decide)
  obtain ⟨u,p,q,v⟩ := witness
  have start : a.lives a.jesus u := h (k .bodily) (by decide) _ _ v
  have next : ∀ t, a.died < t → a.lives a.jesus t → a.lives a.jesus (t+1) :=
    h (k .permanent) (by decide)
  have bound : a.third ≤ a.ascent := h (k .afterThird) (by decide)
  have atDay (t) (ht : a.ascent ≤ t) : a.lives a.jesus t := by
    have e := Nat.le_trans (Nat.le_trans q bound) ht
    clear ht
    induction e with
    | refl => exact start
    | step d ih => exact next _ (Nat.lt_of_lt_of_le p d) ih
  have reign : a.goal .t21 := by
    intro t g
    induction g with
    | refl => exact seat
    | step d ih => exact h (k .succession) (by decide) _ _ d ih (atDay _ (Nat.le.step d))
  have together := Appointment.throne (Appointment.world s.w.hearing) reign
    (h (b .david) (by decide))
  exact ⟨together,atDay⟩

theorem record (s : Scene) (h : Scope.paid s foundation) :
    ministry s (name s) ∧ only (chair s) (name s) := by
  let a := data s
  have u : royalRecord ⊆ foundation := List.subset_append_left ..
  obtain ⟨together,atDay⟩ := reignOf s (fun j t => h j (u t))
  have out := steady _ _ together
  obtain ⟨t,th⟩ := together
  have r (i) : Supplement.asksFor (story s) i :=
    h (c (.work i)) (by cases i <;> decide)
  refine ⟨⟨⟨_,r .strength,r .commission,r .teaching⟩,⟨a.ascent,?_⟩,
    ⟨t,fun d g => (th d g _).mpr rfl⟩⟩,out⟩
  intro n g
  have tenure : Threefold.stays (story s) := r .tenure
  induction g with
  | refl => exact r .initial
  | step d ih => exact tenure _ d ih (atDay _ (Nat.le.step d))

theorem criterion (s : Scene) (r : Record s)
    (m : ministry s (name s)) (a : test s r .descent)
    (c : test s r .covenant) (t : test s r .title) :
    signs s r (name s) ∧ entitled s (name s) :=
  ⟨⟨a,c _ m⟩,t _ ⟨a,c _ m⟩⟩

theorem credentials (s : Scene) (r : Record s) (a : signs s r (name s))
    (t : test s r .title) (sole : Simeon.unique s.w) : answer s r .credentials :=
  fun x => ⟨fun g => (sole x).mp (t x g),fun e => e.symm ▸ a⟩

theorem path (m : Model) (h : satisfies m first) :
    signs m.s m.r (name m.s) ∧ named m ∧ only (chair m.s) (name m.s) := by
  have s := record m.s (fun j u => h (old j) (List.mem_append.mpr
    (.inl (List.mem_map.mpr ⟨j,u,rfl⟩))))
  obtain ⟨g,p⟩ := criterion _ m.r s.1 (h (add .descent) (by decide))
    (h (add .covenant) (by decide)) (h (add .title) (by decide))
  exact ⟨g,p,s.2⟩

theorem direct : sufficient named (includeA0 first) :=
  (normal _ _ _).mpr (fun m h => (path m h).2.1)

theorem result (m : Model) (h : satisfies m narrow) : unique m := by
  obtain ⟨a,n,d⟩ := path m (fun _ t => h _ (support.1 t))
  have ad : admits (chair m.s) (entitled m.s) :=
    ⟨h (old (b .king)) (by decide),h (old (b .later)) (by decide)⟩
  have sole : Simeon.unique m.s.w := (exactly _ _ _ d ad).2.mp n
  exact ⟨sole,credentials _ _ a (h (add .title) (by decide)) sole⟩

theorem withoutSimeon : sufficient unique (includeA0 narrow) :=
  (normal _ _ _).mpr result

end Recognition
end Basis.Inventory.Edition
