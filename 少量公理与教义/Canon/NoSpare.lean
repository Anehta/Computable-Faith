import Canon.CutAntichain

/-! No entry of the loss table is redundant. Characterize exactly which
of the 85 candidates can be discarded even when one wants to preserve
sufficiency for every possible selection. This is relative to the joint goal. -/
namespace Canon.Cuts
open Persons (Candidate Mark all85 pack)
open Sovereignty (Clause)
open Menu (Choice)
open Free (Item)

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

local instance : BEq Candidate := instBEqOfDecidableEq

theorem different {x y : Row} (hx : x ∈ rows) (hy : y ∈ rows) (inc : x ⊆ y) : x = y := by
  have f : rows.Pairwise (fun a b => a ⊆ b → a = b) :=
    incomparable.imp (fun n step => (n.1 step).elim)
  have g : rows.Pairwise (flip (fun a b : Row => a ⊆ b → a = b)) :=
    incomparable.imp (fun n step => (n.2 step).elim)
  exact List.Pairwise.forall_of_forall_of_flip (fun a _ _ => rfl) f g hx hy inc

theorem once : rows.Nodup := by
  apply List.Pairwise.imp _ incomparable
  intro a c hyp eq
  subst c
  exact hyp.1 (List.Subset.refl _)

def minimal (bad : Row) :=
  prevents bad ∧ ∀ fewer : Row, fewer ⊆ bad → prevents fewer → bad ⊆ fewer

theorem precisely (bad : Row) :
    minimal bad ↔ ∃ r ∈ rows, r ⊆ bad ∧ bad ⊆ r := by
  constructor
  · rintro ⟨loss,small⟩
    obtain ⟨r,hr,inc⟩ := (stops _).mp loss
    exact ⟨r,hr,inc,small r inc ((stops r).mpr ⟨r,hr,List.Subset.refl r⟩)⟩
  rintro ⟨r,hr,sub,rev⟩
  refine ⟨(stops _).mpr ⟨r,hr,sub⟩,?_⟩
  intro fewer inside no
  obtain ⟨s,hs,y⟩ := (stops _).mp no
  have eq := different hs hr (List.Subset.trans y (List.Subset.trans inside rev))
  subst s
  exact List.Subset.trans rev y

theorem restore {r : Row} (inRows : r ∈ rows) {i : Candidate} (part : i ∈ r) :
    loss (remainder r) ∧ Enough Persons.meaning Sovereignty.desired (i :: remainder r) := by
  have blocked := (stops r).mpr ⟨r,inRows,List.Subset.refl r⟩
  have allowed : i :: remainder r ⊆ all85 :=
    List.cons_subset.mpr ⟨usesMenu _ inRows part,fun _ m => (List.mem_filter.mp m).1⟩
  refine ⟨(canKeep _).mp blocked,(table _ allowed).mpr ?_⟩
  intro s also
  by_cases inside : s ⊆ r
  · have eq := different also inRows inside
    exact ⟨i,eq.symm ▸ part,List.mem_cons_self _ _⟩
  apply Classical.byContradiction
  intro no
  apply inside
  intro k picked
  exact Classical.byContradiction fun miss => no ⟨k,picked,
    List.mem_cons_of_mem _ (List.mem_filter.mpr ⟨usesMenu _ also picked,decide_eq_true miss⟩)⟩

def unused := [t .t05, w .other,w .word,w .jesus,w .only,w .order,l .dead,
  witness (.reading .first),witness (.reading .second),witness (.reading .same),witness (.reading .one)]

theorem eleven :
    unused.length = 11 ∧ unused.Nodup ∧ unused ⊆ all85 ∧
    ∀ k ∈ all85, k ∈ rows.flatten ↔ k ∉ unused := by decide

def trim (x : Row) := x.filter fun k : Candidate => decide (k ∉ unused)
theorem discard {x : Row} (ok : x ⊆ all85) :
    Enough Persons.meaning Sovereignty.desired (trim x) ↔
      Enough Persons.meaning Sovereignty.desired x := by
  have sub : trim x ⊆ x := fun _ m => (List.mem_filter.mp m).1
  rw [table _ (List.Subset.trans sub ok),table _ ok]
  constructor
  · rintro a r m
    obtain ⟨k,q,h⟩ := a _ m
    exact ⟨k,q,sub h⟩
  intro a r m
  obtain ⟨k,q,h⟩ := a _ m
  have kept := (eleven.2.2.2 k (ok h)).mp (List.mem_flatten.mpr ⟨_,m,q⟩)
  exact ⟨k,q,List.mem_filter.mpr ⟨h,decide_eq_true kept⟩⟩

theorem matters {k : Candidate} (ok : k ∈ all85) :
    k ∉ unused ↔ ∃ x : Row, x ⊆ all85 ∧ loss x ∧
      Enough Persons.meaning Sovereignty.desired (k :: x) := by
  constructor
  · intro live
    obtain ⟨r,hr,part⟩ := List.mem_flatten.mp ((eleven.2.2.2 _ ok).mpr live)
    have eq := restore hr part
    exact ⟨_,fun _ m => (List.mem_filter.mp m).1,eq⟩
  rintro ⟨x,pool,no,yes⟩ out
  have drop := (discard (List.cons_subset.mpr ⟨ok,pool⟩)).mpr yes
  have t : trim (k :: x) = trim x := by simp [trim,out]
  rw [t] at drop
  exact no ((discard pool).mp drop)

end Canon.Cuts
