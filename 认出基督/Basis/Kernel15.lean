import Basis.Rules

/-! The two longer detours in each direction can be recovered inside the
five equalities. They are useful paths, but four redundant truth rules.
This is a check of the language of possible answers, not an added premise. -/
namespace Basis.Evidence.Min
set_option maxHeartbeats 10000000
set_option maxRecDepth 5400

def core : List Clause := [
  ([.ascended,.honored,.installed,.alive,.deathless,.continued],.crown),
  ([.b,.c,.h,.o],.a),
  ([.a,.c,.h,.o],.b),
  ([.a,.b,.h,.o],.c),
  ([.a,.b,.c,.o],.h),
  ([.a,.b,.c,.h],.o),
  ([.k,.a,.b,.c,.two],.crown),
  ([.k,.a,.b,.c,.crown],.two),
  ([.k,.h,.o,.two],.crown),
  ([.k,.h,.o,.crown],.two),
  ([.s,.o,.eighteen],.crown),
  ([.s,.o,.crown],.eighteen),
  ([.k,.s,.h,.two],.eighteen),
  ([.k,.s,.h,.eighteen],.two),
  ([.first,.second,.exchange],.called)]

def fits (r : Row) := ∀ c ∈ core, respects r c

theorem sub : core ⊆ laws := by decide

theorem equivalent (r : Row) : possible r ↔ fits r := by
  rw [realizable]
  refine ⟨fun h _ m => h _ (sub m),?_⟩
  intro u
  have o : r .a → r .b → r .c → r .h → r .o :=
    fun a b c h => u ([.a,.b,.c,.h],.o) (by decide) (by simp [a,b,c,h])
  have h : r .a → r .b → r .c → r .o → r .h :=
    fun a b c t => u ([.a,.b,.c,.o],.h) (by decide) (by simp [a,b,c,t])
  have first := u ([.s,.o,.eighteen],.crown) (by decide)
  have second := u ([.s,.o,.crown],.eighteen) (by decide)
  have third := u ([.k,.s,.h,.two],.eighteen) (by decide)
  have last := u ([.k,.s,.h,.eighteen],.two) (by decide)
  intro d m
  by_cases present : d ∈ core
  · exact u d present
  have cases4 : d ∈ [([.s,.h,.a,.b,.c,.eighteen],.crown),
      ([.s,.h,.a,.b,.c,.crown],.eighteen),
      ([.k,.s,.a,.b,.c,.o,.two],.eighteen),
      ([.k,.s,.a,.b,.c,.o,.eighteen],.two)] := by
    have inc : laws ⊆ core ++ [([.s,.h,.a,.b,.c,.eighteen],.crown),
        ([.s,.h,.a,.b,.c,.crown],.eighteen),
        ([.k,.s,.a,.b,.c,.o,.two],.eighteen),
        ([.k,.s,.a,.b,.c,.o,.eighteen],.two)] := by decide
    exact (List.mem_append.mp (inc m)).resolve_left present
  simp only [List.mem_cons,List.not_mem_nil,or_false] at cases4
  rcases cases4 with rfl|rfl|rfl|rfl <;>
    simp only [respects,List.forall_mem_cons,List.forall_mem_nil,and_true] at first second third last ⊢
  · rintro ⟨s,z,a,b,c,j⟩
    exact first ⟨s,o a b c z,j⟩
  · rintro ⟨s,z,a,b,c,j⟩
    exact second ⟨s,o a b c z,j⟩
  · rintro ⟨k,s,a,b,c,t,j⟩
    exact third ⟨k,s,h a b c t,j⟩
  · rintro ⟨k,s,a,b,c,t,j⟩
    exact last ⟨k,s,h a b c t,j⟩

theorem size : core.length = 15 ∧ core.Nodup := ⟨rfl,by decide⟩

theorem shapes : ∀ d ∈ core, d.2 ∉ d.1 ∧ (∀ e ∈ core, e.1 ⊆ d.1 → e = d) ∧
    (∀ e ∈ core, e.1 ⊆ d.2 :: d.1 → e.2 ∈ d.2 :: d.1) := by decide

def holds (s : List Fact) : Row := (· ∈ s)

variable {c d : Clause} (m : c ∈ core)
include m
theorem forbidden : ¬possible (holds c.1) := fun p =>
  (shapes c m).1 (((equivalent _).mp p c m) (fun _ a => a))

theorem fixed : possible (holds (c.2 :: c.1)) :=
  (equivalent _).mpr (fun e n => (shapes c m).2.2 e n)

theorem smaller (r : Row) (below : ∀ i, r i → i ∈ c.1)
    (strict : ¬∀ i ∈ c.1, r i) : possible r := by
  apply (equivalent _).mpr
  intro e n u
  have q := (shapes c m).2.1 e n (fun i a => below i (u i a))
  exact (strict (q ▸ u)).elim

end Basis.Evidence.Min
