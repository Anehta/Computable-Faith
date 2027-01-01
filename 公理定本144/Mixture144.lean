import Paths144
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000
open Variant
open Scope (k b c f expanded)
open LastDay
attribute [local instance] memToken memTicket memOpt

/-! An assignment for *any* selection of rules. The positive title in this
assignment can hold only through a whole route. The extra possible
titleholders separate identification from uniqueness. -/
namespace Paths.Mix
variable (xs : List Token)
abbrev has (i : Bonus) := old (b i) ∈ xs
abbrev fee (i : Supplement.Fee) := old (c (.work i)) ∈ xs
abbrev world : Seven.World where
  b := ⟨base,Bool,fun _ => true,Position,id,J,fun _ _ => some S,
    fun _ _ => True,fun _ => False⟩
  david := decide (old (b .david) ∈ xs)
  song := decide (old (b .david) ∈ xs)

abbrev work : Threefold.Record := { Supplement.everyone (world xs) with
  empowered := fun _ _ => fee xs .strength
  mandated := fun _ _ => fee xs .commission
  delivered := fun _ _ => fee xs .teaching
  priest := fun _ t => fee xs .initial ∧ (fee xs .tenure ∨ t = 6) }

def title (x : Position) :=
  (x = J ∧ has xs .david ∧ (vocation ⊆ xs ∨ (limits ⊆ xs ∧ seen ⊆ xs))) ∨
  (x = S ∧ (¬has xs .david ∨ ¬has xs .king)) ∨
  (x = F ∧ has xs .david ∧ ¬has xs .later)

abbrev file : Simeon.HearingRecord :=
  ⟨⟨⟨work xs,fun _ _ => False,fun _ => False⟩,title xs⟩,
   if old (b .death) ∈ xs then some 2 else none,fun _ t => t = 1⟩
abbrev sits := Appointment.seat (world xs)

theorem seat (x : Position) (t) : sits xs x t ↔
    (if old (b .david) ∈ xs then base.a.throne t else some S) = some x := by
  simp only [sits,Appointment.seat,Fusion.roll,world,decide_eq_true_eq,Option.map_id,id_eq]

theorem king (d : has xs .david) : eligible (sits xs) J := by
  apply (criterion _ _).mpr
  intro n
  exact ⟨n+6,Nat.le_add_right ..,(seat xs _ _).mpr
    ((if_pos d).trans (Role.baseTrue .t21 _ (Nat.le_add_left ..)))⟩

theorem absent (d : ¬has xs .david) (t) : sits xs S t :=
  (seat xs _ _).mpr (if_neg d)

theorem possible (i) (a : old (b i) ∈ xs) : extra (file xs) i := by
  cases i with
  | david => exact decide_eq_true a
  | king =>
    change royal (sits xs) (title xs)
    rintro _ (⟨rfl,d,_⟩ | ⟨rfl,g⟩ | ⟨rfl,d,_⟩)
    · exact (king xs d).1
    · exact ⟨0,absent xs (g.resolve_right (fun n => n a)) _⟩
    · exact ⟨2,(seat xs _ _).mpr ((if_pos d).trans rfl)⟩
  | later =>
    change continuing (sits xs) (title xs)
    rintro _ (⟨rfl,d,_⟩ | ⟨rfl,_⟩ | ⟨rfl,_,n⟩)
    · exact (king xs d).2
    · intro t u
      by_cases d : old (b .david) ∈ xs
      · have q : base.a.throne t = some S := (if_pos d).symm.trans ((seat xs _ _).mp u)
        exfalso
        simp [base,good,model,scene,bright] at q
        split at q <;> simp_all [F,J,S]
      exact ⟨t+1,Nat.lt_succ_self _,absent xs d _⟩
    · exact (n a).elim
  | death => exact ⟨2,if_pos a⟩
  | assurance =>
    intro n e
    change (if old (b .death) ∈ xs then some 2 else none) = some n at e
    split at e
    · rename_i g
      obtain rfl := Option.some.inj e
      have u : seen ⊆ xs := by simp [seen,List.cons_subset,a,g]
      suffices ∃ x, title xs x by
        obtain ⟨x,t⟩ := this
        exact ⟨x,1,by decide,rfl,t⟩
      by_cases d : has xs .david
      · by_cases k1 : has xs .king
        · by_cases k2 : has xs .later
          · exact ⟨J,.inl ⟨rfl,d,.inr ⟨by simp only [limits,List.cons_subset]; exact ⟨k1,k2,List.nil_subset _⟩,u⟩⟩⟩
          exact ⟨F,.inr (.inr ⟨rfl,d,k2⟩)⟩
        exact ⟨S,.inr (.inl ⟨rfl,.inr k1⟩)⟩
      exact ⟨S,.inr (.inl ⟨rfl,.inl d⟩)⟩
    contradiction

theorem other (j) (m : old (c j) ∈ xs) : CompleteWork.newPay (file xs) j := by
  cases j with
  | song => rfl
  | right => exact fun _ _ _ _ => trivial
  | work i =>
    cases i with
    | initial => exact ⟨m,.inr rfl⟩
    | tenure => exact fun _ _ h _ => ⟨h.1,.inl m⟩
    | _ => exact m

theorem identified (h : h3 ⊆ xs)
    (g : ministry (expanded (file xs)) (name (expanded (file xs)))) : title xs J := by
  obtain ⟨⟨_,p,q,r⟩,⟨n,u⟩,⟨t,v⟩⟩ := g
  have d : has xs .david := by
    apply Classical.byContradiction
    intro y
    have a : some S = some J := (if_neg y).symm.trans ((seat xs J t).mp (v t (Nat.le_refl _)))
    exact (by decide : S ≠ J) (Option.some.inj a)
  have e : fee xs .initial ∧ (fee xs .tenure ∨ n+7 = 6) := u (n+7) (Nat.le_add_right ..)
  have j : fee xs .tenure := e.2.resolve_right (by omega)
  exact .inl ⟨rfl,d,.inl (List.append_subset.mpr ⟨by
    simp only [c5,List.cons_subset]
    exact ⟨p,q,r,e.1,j,List.nil_subset _⟩,h⟩)⟩

theorem check : satisfies (enriched xs (file xs)) xs :=
  truthful xs _ (fun i _ => Role.every i) (possible xs) (other xs) (identified xs)

theorem lower (h : Canon.Enough pay Recognition.named xs) :
    has xs .david ∧ (vocation ⊆ xs ∨ (limits ⊆ xs ∧ seen ⊆ xs)) := by
  have a : title xs J := h _ (check xs)
  rcases a with a|a|a
  · exact a.2
  · exact ((by decide : J ≠ S) a.1).elim
  · exact ((by decide : J ≠ F) a.1).elim

theorem guards (h : Canon.Enough pay sole xs) : limits ⊆ xs := by
  have g : ∀ x, title xs x ↔ x = J := h _ (check xs)
  have u : ¬title xs S := fun a => (by decide : S ≠ J) ((g S).mp a)
  have v : ¬title xs F := fun a => (by decide : F ≠ J) ((g F).mp a)
  have d : has xs .david := Classical.byContradiction
    (fun n => u (.inr (.inl ⟨rfl,.inl n⟩)))
  simp only [limits,List.cons_subset]
  exact ⟨Classical.byContradiction (fun n => u (.inr (.inl ⟨rfl,.inr n⟩))),
    Classical.byContradiction (fun n => v (.inr (.inr ⟨rfl,d,n⟩))),List.nil_subset _⟩
end Paths.Mix
end Basis.Inventory.Edition
