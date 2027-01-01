import Basis.Difference

namespace Basis.Weaker
open Audit Variant Cert Logos
set_option maxHeartbeats 4500000

def owner (k : Key) : Key :=
  if k = .groundReal then .meet else
  if k = .upGood then .meet else
  if k = .informed then .meet else
  if k = .resource then .meet else
  if k = .parentMember then .earlier else
  if k = .down then .supply else
  if k = .keepText then .chainText else
  if k = .continueMission then .connected else
  k

theorem slot (k i : Key) (a : active i = true) (m : k ∈ group i) : i = owner k := by
  by_cases hmeet : i = .meet
  · subst i
    change k ∈ [Key.meet,Key.groundReal,Key.upGood,Key.informed,Key.resource] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl <;> rfl
  by_cases hearlier : i = .earlier
  · subst i
    change k ∈ [Key.earlier,Key.parentMember] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl <;> rfl
  by_cases hsupply : i = .supply
  · subst i
    change k ∈ [Key.supply,Key.down] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl <;> rfl
  by_cases hfiniteAgent : i = .finiteAgent
  · subst i
    change k ∈ [Key.finiteAgent] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl <;> rfl
  by_cases hchainText : i = .chainText
  · subst i
    change k ∈ [Key.chainText,Key.keepText] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl <;> rfl
  by_cases hconnected : i = .connected
  · subst i
    change k ∈ [Key.connected,Key.continueMission] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl <;> rfl
  simp [group,hmeet,hearlier,hsupply,hfiniteAgent,hchainText,hconnected] at m
  subst k
  simp [active] at a
  simp [owner,a]

theorem free_first (i : Key) (t : i ∈ [Key.groundReal,Key.upGood,Key.informed,Key.resource]) :
    freed i := by
  have eq : owner i = .meet := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at t
    rcases t with rfl|rfl|rfl|rfl <;> rfl
  have extra : classify i = .extra := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at t
    rcases t with rfl|rfl|rfl|rfl <;> rfl
  exact exemption ((division _).2.2.mpr extra) (slot i) (fun v f => by
    rw [eq]
    exact Common.back (f .t01) (f .t03))

theorem free_down : freed .down :=
  exemption flexible_down (slot _) jointOfFull
theorem free_finite : freed .finiteAgent :=
  exemption flexible_finiteAgent (slot _) limitOfFull

theorem any_parent (v : Setting)
    (s : ∀ i, i ≠ v.a.first → Transport.inside v v.a.first i) :
    Transport.parent v := by
  intro i
  by_cases h : i = v.a.first
  · subst i
    exact .stay
  · exact .step .stay (s i h)

theorem dropRank : Transport.parent alt_earlier :=
  any_parent _ (fun _ n => ⟨⟨rfl,n⟩,fun _ => (by decide : i0 ≠ i2)⟩)
theorem dropParent : Transport.parent alt_parentMember :=
  any_parent _ (fun _ n => ⟨Or.inl ⟨rfl,n⟩,fun _ => (by decide : i0 ≠ i2)⟩)

theorem goodCopies : Transport.record alt_keepText := by
  have good := Transport.source _ (Test.witness False .chainText)
    (Test.witness False .keepText)
  exact Transport.change good (fun _ _ h => ⟨.inl h.1,h.2⟩)

theorem intact_earlier : Rest alt_earlier .earlier := by
  exact {
      earlier := Or.inl rfl }

theorem wrong_earlier : ¬asks alt_earlier .earlier := by
  intro h
  obtain ⟨_,_,lt⟩ := h i1 (by decide)
  exact Nat.lt_irrefl 0 lt

theorem intact_parentMember : Rest alt_parentMember .parentMember := by
  exact {
      parentMember := Or.inl rfl
      earlier := Or.inr (by
        intro i h
        obtain ⟨j,g,l⟩ := Test.witness False .earlier i h
        exact ⟨j,.inl g,l⟩)
      sameAddress := Or.inr (by
        intro i j _
        simp [alt_parentMember,model,scene,bright])
      carry := Or.inr (fun _ _ _ m _ => m)
      keepBody := Or.inr (fun _ _ _ _ => rfl)
      oneRite := Or.inr (by
        intro i j a b _
        change i ≠ i2 at a
        change j ≠ i2 at b
        change decide (i = i2) = decide (j = i2)
        simp [a,b]) }

theorem wrong_parentMember : ¬asks alt_parentMember .parentMember := by
  exact fun h => h i2 i1 (.inr ⟨rfl,rfl⟩) (by decide) rfl

theorem intact_keepText : Rest alt_keepText .keepText := by
  exact {
      keepText := Or.inl rfl
      chainText := Or.inr (by
        exact .step (.step (.stay) (.inl ⟨by decide,rfl,by decide⟩)) (.inl ⟨by decide,rfl,by decide⟩)) }

theorem wrong_keepText : ¬asks alt_keepText .keepText := by
  intro h
  have bad := h 1 8 S (.inr ⟨rfl,rfl⟩) ⟨rfl,by decide,by decide⟩
  exact (by decide : ¬(8:Nat) ≤ 3) bad.2.2

theorem free_earlier : freed .earlier := by
  have u : use alt_earlier (owner .earlier) := dropRank
  have r : Rest alt_earlier .earlier := intact_earlier
  exact ⟨_,replaceOne r (slot _) u,wrong_earlier,remaining r⟩

theorem free_parentMember : freed .parentMember := by
  have u : use alt_parentMember (owner .parentMember) := dropParent
  have r : Rest alt_parentMember .parentMember := intact_parentMember
  exact ⟨_,replaceOne r (slot _) u,wrong_parentMember,remaining r⟩

theorem free_keepText : freed .keepText := by
  have u : use alt_keepText (owner .keepText) := goodCopies
  have r : Rest alt_keepText .keepText := intact_keepText
  exact ⟨_,replaceOne r (slot _) u,wrong_keepText,remaining r⟩

theorem strict (k : Key) (m : k ∈ cost) : freed k := by
  simp only [cost,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact free_first _ (by decide)
  · exact free_first _ (by decide)
  · exact free_first _ (by decide)
  · exact free_first _ (by decide)
  · exact free_earlier
  · exact free_down
  · exact free_finite
  · exact free_parentMember
  · exact free_keepText

theorem return_price (xs : List Key) :
    (∀ v, assumeAll v → Accept v xs → Saving.small v) ↔ cost ⊆ xs := by
  constructor
  · intro h i m
    obtain ⟨v,new,no,rest⟩ := strict i m
    apply Classical.byContradiction
    intro missing
    have old := h v new (fun j a => rest j (fun eq => missing (eq ▸ a)))
    exact no (((account v).mp old).2 i m)
  · exact fun h v new e => (account v).mpr ⟨new,fun i m => e i (h m)⟩

end Basis.Weaker
