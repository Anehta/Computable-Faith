import Canon.Profiles

/-! A stronger interpretation of the cost: simultaneous realizability,
not merely separate proof of each answer. -/
namespace Canon.Profiles
open Logos Logic Survey Scope Support Basis Dual
open Scripture

theorem namedList (v : Meaning) (es : List Directory.Entry)
    (ok : (es.map Directory.Entry.code).Nodup) :
    ∃ w : Answers, ∀ e ∈ es, conclusion e.binding v ↔ w e.code := by
  induction es with
  | nil => exact ⟨fun _ => False,fun _ mem => False.elim (List.not_mem_nil _ mem)⟩
  | cons e es ih =>
    rw [List.map_cons,List.nodup_cons] at ok
    obtain ⟨w,t⟩ := ih ok.2
    refine ⟨fun k => if k = e.code then conclusion e.binding v else w k,?_⟩
    intro f hf
    rcases List.mem_cons.mp hf with rfl|m
    · simp
    · have ne : f.code ≠ e.code := fun eq => ok.1 (List.mem_map.mpr ⟨f,m,eq⟩)
      simp only [if_neg ne]
      exact t _ m

theorem named (v : Meaning) : ∃ w : Answers, Named w v :=
  namedList _ _ Survey.inventory.2.2.2.1

theorem exactSpace (s : Select) :
    Preserve allStudies s ↔ ∀ w, Sheets s w ↔ Sheets Repair.raw w := by
  constructor
  · intro ok w
    exact (all_sheets s ok w).trans
      (all_sheets Repair.raw (fun _ _ _ => Iff.rfl) w).symm
  · intro same t ht b
    refine ⟨fun h v ok => h v (fun p mem _ => ok p mem trivial),?_⟩
    intro h v ok
    obtain ⟨w,n⟩ := named v
    obtain ⟨u,a,nu⟩ := (same w).mp ⟨v,ok,n⟩
    have me : t.entry ∈ Directory.entries := by
      obtain ⟨x,m,r⟩ := List.mem_flatMap.mp ht
      exact ordered.mem_iff.mp (List.mem_flatMap.mpr ⟨x,m,List.mem_map.mpr ⟨_,r,rfl⟩⟩)
    have eq := (n _ me).trans (nu _ me).symm
    rw [eq]
    exact h _ a

theorem sharpSpace (x : Row) (ok : keep Repair.removed x = true) :
    (∀ w, Sheets (exactly x) w ↔ Sheets Repair.raw w) ↔
      shortest ⊆ x ∨ alternate ⊆ x := by
  rw [← exactSpace,allClean x ok]

theorem concrete :
    shortest.length = 529 ∧ keep Repair.removed shortest = true ∧
    alternate.length = 530 ∧ keep Repair.removed alternate = true := by
  set_option maxRecDepth 16384 in
    set_option maxHeartbeats 28000000 in
      decide


theorem noExtraLabels : shortest ⊆ allLaws.map Prod.fst := by
  let yes (i : Label) := decide (i ∈ allLaws.map Prod.fst)
  let sub := shortest.filter yes
  have keepSub : keep Repair.removed sub = true :=
    (no_forbidden _ _).mpr fun i m =>
      (no_forbidden _ _).mp concrete.2.1 i (List.mem_filter.mp m).1
  have same (w : Answers) : Sheets (exactly sub) w ↔ Sheets Repair.raw w := by
    rw [← (exactSpace _).mp cheapest w]
    constructor
    · rintro ⟨v,h,label⟩
      exact ⟨v,fun p m k => h p m (List.mem_filter.mpr
        ⟨k,decide_eq_true (List.mem_map_of_mem _ m)⟩),label⟩
    · rintro ⟨v,h,label⟩
      exact ⟨v,fun p m k => h p m (List.mem_filter.mp k).1,label⟩
  have le := prices.2.1.2 sub keepSub ((exactSpace _).mpr same)
  have eq := (List.filter_sublist (p := yes) shortest).eq_of_length_le
    (Nat.le_trans (Nat.le_of_eq concrete.1) le)
  exact fun i m => of_decide_eq_true (List.filter_eq_self.mp eq i m)

def changeNumber := change ⟨[],[407]⟩

theorem loss :
    ∃ v, Accepts (exactly shortest) allLaws v ∧ ¬ Accepts Repair.main allLaws v := by
  have missed : Antecedents.misses changeNumber = [("K08",1)] := by
    set_option maxRecDepth 16384 in
      set_option maxHeartbeats 8000000 in decide
  refine ⟨interpret changeNumber,Antecedents.valid ?_,?_⟩
  · intro k m
    rw [missed] at m
    rw [List.mem_singleton.mp m]
    exact (by set_option maxRecDepth 16384 in decide : ("K08",1) ∉ shortest)
  · intro h
    have m : ("K08",1) ∈ Antecedents.misses changeNumber := by rw [missed];simp
    obtain ⟨p,pm,e⟩ := List.mem_map.mp m
    obtain ⟨mem,bad⟩ := List.mem_filter.mp pm
    have tru := (p.2.corresponds changeNumber (interpret changeNumber)
      (fun _ => Iff.rfl)).mpr (h p mem (e.symm ▸ (by unfold Repair.main Repair.retain;decide : Repair.main ("K08",1))))
    simp [tru] at bad

end Canon.Profiles
