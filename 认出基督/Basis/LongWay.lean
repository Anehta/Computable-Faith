import Basis.Pieces

namespace Basis.Focus
open Canon.Free Logos Plain
set_option maxHeartbeats 3550000
set_option maxRecDepth 4096

/-! The sixth goal says that there is exactly one begotten person.
It does not, in that conjunct, assert who the person is. -/
def other6 : List Key := [Key.meet,Key.bare,Key.inhabitedWorld,Key.namesake,Key.sameChild,Key.onlySon,Key.formerGlory,Key.presence,Key.childWord,Key.supply,Key.license,Key.embodied,Key.sonAlone,Key.finiteAgent]
def must6 : List Key := [Key.meet,Key.bare,Key.inhabitedWorld,Key.namesake,Key.sameChild,Key.onlySon,Key.formerGlory,Key.presence,Key.childWord,Key.sonAlone]
def path6 := [Key.supply,Key.license,Key.embodied,Key.finiteAgent]

theorem costs : other6.Nodup ∧ other6.length = 14 ∧ (route .t06).length = 11 ∧
    (∀ k ∈ other6, active k = true) ∧ ¬route .t06 ⊆ other6 ∧ ¬other6 ⊆ route .t06 := by
  simp only [other6,List.forall_mem_cons,List.forall_mem_nil]
  decide

theorem small06x : deduces .t06 other6 := by
  intro v h
  have meet : Source.four v := h .meet (by decide)
  have bare : Source.basic v := h .bare (by decide)
  have inhabitedWorld : asks v .inhabitedWorld := h .inhabitedWorld (by decide)
  have namesake : asks v .namesake := h .namesake (by decide)
  have sameChild : asks v .sameChild := h .sameChild (by decide)
  have onlySon : asks v .onlySon := h .onlySon (by decide)
  have formerGlory : asks v .formerGlory := h .formerGlory (by decide)
  have presence : asks v .presence := h .presence (by decide)
  have childWord : asks v .childWord := h .childWord (by decide)
  have supply : Finite.joint v.a.Repairs := h .supply (by decide)
  have license : asks v .license := h .license (by decide)
  have embodied : asks v .embodied := h .embodied (by decide)
  have sonAlone : asks v .sonAlone := h .sonAlone (by decide)
  have finiteAgent : Finite.outside v := h .finiteAgent (by decide)
  have existsSon : ∃ p, v.a.begotten p := by
    obtain ⟨n,no⟩ := finiteAgent
    obtain ⟨x,a⟩ := supply n
    cases x with
    | none => exact (no (a n (Nat.le_refl _))).elim
    | some p =>
      obtain ⟨t,start⟩ := embodied p (license _ (a 0 (Nat.zero_le _)).1)
      exact ⟨p,sonAlone _ t start⟩
  have eq := identity _ namesake sameChild childWord
  have here (w p) : v.a.present w p := by
    obtain ⟨z,k⟩ := inhabitedWorld w
    exact presence w p (Source.collect _ meet bare (.actual w) _ _ k)
  obtain ⟨w,prior,g⟩ := formerGlory
  obtain ⟨p,b⟩ := existsSon
  exact ⟨fun u => here u _,⟨w,prior,here _ _,here _ _,eq.symm ▸ g⟩,
    p,b,fun _ k => onlySon _ _ k b⟩

theorem shape6 (xs : List Key) :
    route .t06 ⊆ xs ∨ other6 ⊆ xs ↔ must6 ⊆ xs ∧
      (Key.assumes ∈ xs ∨ path6 ⊆ xs) := by
  simp only [route,other6,must6,path6,List.cons_subset,List.nil_subset,and_true]
  simp only [and_or_left, and_assoc, and_left_comm, and_comm]

theorem shape28 (xs : List Key) :
    route .t28 ⊆ xs ∨ second ⊆ xs ↔ base28 ⊆ xs ∧
      (Key.different ∈ xs ∨ Key.penitent ∈ xs) := by
  simp only [route,second,base28,List.cons_subset,List.nil_subset,and_true]
  simp only [and_or_left, and_assoc, and_left_comm, and_comm]

theorem eitherKey (t : Item) {i j : Key} {xs : List Key} (b : blocked t [i,j])
    (yes : deduces t xs) (fromPlan : xs ⊆ plan) : i ∈ xs ∨ j ∈ xs := by
  obtain ⟨k,m,h⟩ := blocked.by t b yes fromPlan
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact .inl h
  · exact .inr h

end Basis.Focus
