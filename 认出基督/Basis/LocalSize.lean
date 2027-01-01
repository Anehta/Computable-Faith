import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000
open Focus (onePeople)

theorem oneAgentPass : apart onePeople .different := by
  intro j m d
  have h := complete j
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | skip
  all_goals first
    | exact (Focus.keep_onePeople.chainText.resolve_left (by decide : Key.chainText ∉ [Key.different]))
    | exact (Focus.keep_onePeople.connected.resolve_left (by decide : Key.connected ∉ [Key.different]))
    | exact (Focus.keep_onePeople.meet.resolve_left (by decide : Key.meet ∉ [Key.different]))
    | exact fun _ _ _ _ _ z => z
    | exact trivial
    | rfl
    | exact ⟨(),trivial⟩
    | exact ⟨(),trivial,trivial⟩
    | exact ⟨(),trivial,.stay⟩
    | exact fun _ => .inl trivial
    | exact fun _ _ _ _ h => h
    | exact fun _ _ _ _ _ => rfl
    | exact fun _ _ _ => rfl
    | exact fun _ => trivial
    | exact fun _ _ => trivial
    | exact fun _ _ _ => trivial
    | exact fun _ _ _ _ => trivial
    | exact fun _ _ _ _ _ => trivial
    | exact fun _ _ _ _ _ _ => trivial
    | exact fun () => .stay
    | exact absurd m (by decide)

theorem oneAgentFails : witness .different := by
  apply finish .different [.t20,.t27] rfl _ oneAgentPass
  intro t m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · rintro ⟨_,i,j,e,_⟩
    exact e (Subsingleton.elim i j)
  rintro ⟨_,i,j,e,_⟩
  exact e (Subsingleton.elim i j)

end Basis.Rooted.Local
