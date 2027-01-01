import Basis.BoardPrice
namespace Basis.BoardsTogether
open Anointed LastDay SixCases
open UseTogether (Judge reg honest foreground)
set_option maxHeartbeats 8500000
set_option maxRecDepth 6400

abbrev Bill (R : Type) := Sum R Input
def top (u : Bool) := Input.date .david :: (method ++ if u then SixCases.more else [])
def entry {R : Type} (pay : Judge R) (u : Bool) (w : Inquiry) : Bill R → Prop
  | .inl j => pay (reg w.file) j
  | .inr i => i ∈ top u → observe w i

def goal (claim : Setting → Prop) (u : Bool) (w : Inquiry) :=
  claim (reg w.file) ∧ (if u then unique w else title w)

variable {R : Type} (pay : Judge R) (claim : Setting → Prop) (basic : List R)
variable (c : foreground pay claim basic) (u : Bool) (xs : List (Bill R))
def order : List (Bill R) := basic.map Sum.inl ++ (top u).map Sum.inr
def enough := ∀ w, honest w.file → (∀ i ∈ xs, entry pay u w i) → goal claim u w

theorem amount (n : basic.Nodup) :
    (order basic u).Nodup ∧ (order basic u).length = basic.length + if u then 9 else 7 := by
  constructor
  · unfold order List.Nodup
    rw [List.pairwise_append]
    refine ⟨?_,?_,?_⟩
    · apply List.pairwise_map.mpr
      simpa [List.Nodup] using n
    · apply List.pairwise_map.mpr
      simpa [List.Nodup] using (by cases u <;> decide : (top u).Nodup)
    · intro i a j d
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp d
      simp
  · rw [order,List.length_append,List.length_map,List.length_map]
    cases u <;> rfl

theorem shared (w : Inquiry) (p : (reg w.file).a.goal .t21)
    (s : ∀ i ∈ top u, observe w i) : if u then unique w else title w := by
  obtain ⟨a,g,m,l⟩ := (practiced w).mp
    (fun _ h => s _ (List.mem_cons_of_mem _ (List.mem_append.mpr (.inl h))))
  have t : only (seat w.file) (x w.file) := steady _ _
    (Appointment.throne _ p (s (.date .david) (by cases u <;> decide) (by decide)))
  have q : dossier w := ⟨t,g,m⟩
  cases u with
  | false => exact down w q a l
  | true => exact onlyOne w q ⟨s (.date .king) (by decide) (by decide),
      s (.date .later) (by decide) (by decide)⟩ a l

theorem free (v : Seven.World) (d : Seven.link v .oath)
    (i) (s : i ∈ top u) : observe (place (UseTogether.recordW v)) i := by
  apply ready
  intro k p e
  subst i
  have h : k = .david ∨ k = .king ∨ k = .later := by
    cases u <;> simp [top,method,SixCases.more] at s
    · exact .inl s
    · exact s
  rcases h with rfl|rfl|rfl
  · exact d
  · exact absurd p (by decide)
  · exact absurd p (by decide)

include c
theorem upper : Canon.Enough (entry pay u) (goal claim u) (order basic u) := by
  intro w h
  have g : claim (reg w.file) := (c.1 basic).mpr (fun _ m => m) _
    (fun i m => h (.inl i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨_,m,rfl⟩))))
  exact ⟨g,shared u w (c.2.2.1 _ g) (fun i m =>
    h (.inr i) (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨_,m,rfl⟩))) m)⟩

theorem old (h : enough pay claim u xs) : basic.map (Sum.inl (β := Input)) ⊆ xs := by
  let key := fun t : Bill R => match t with
    | .inl i => some i
    | _ => none
  have d : Canon.Enough pay claim (xs.filterMap key) := by
    intro v a
    apply (h (place (UseTogether.recordW (Casebook.embed v))) (fun _ _ e => e) _).1
    intro i m
    cases i with
    | inl j => exact a j (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
    | inr j => exact free u (Casebook.embed v) rfl j
  intro i g
  obtain ⟨k,n,rfl⟩ := List.mem_map.mp g
  obtain ⟨r,a,p⟩ := List.mem_filterMap.mp ((c.1 _).mp d n)
  cases r with
  | inl l =>
    obtain rfl := Option.some.inj p
    exact a
  | inr => contradiction

end Basis.BoardsTogether
