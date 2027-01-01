import Logos.Structure

/-!
Text and layout are a separate sort of statement from interpretation.
The external extractor supplies the three normalized renderings and the
layout. A line can cover multiple verse numbers. A gap is represented by
a slot in the layout and never filled with invented main text.
-/
namespace Logos.Codex

structure Span where
  first : Nat
  last : Nat
  main : Bool
  deriving DecidableEq

/-- Lossless run-length encoding of consecutive ordinary lines. -/
def lines (first : Nat) : Nat → List Span
  | 0 => []
  | n+1 => ⟨first,first,true⟩ :: lines (first+1) n

def Covers (s : Span) (v : Nat) := s.first ≤ v ∧ v ≤ s.last

def follows : List Span → Nat → Nat → Bool
  | [], start, stop => start == stop
  | h::t, start, stop =>
    (h.first == start) && decide (h.first ≤ h.last) &&
    follows t (h.last+1) stop

theorem lines_follow (first count : Nat) :
    follows (lines first count) first (first+count) = true := by
  induction count generalizing first with
  | zero => simp [lines,follows]
  | succ n ih =>
    have e : first + (n+1) = first+1+n := by omega
    simp [lines,follows,e,ih]

def UniqueLayout (xs : List Span) (start stop : Nat) :=
  (∀ s ∈ xs, start ≤ s.first ∧ s.first ≤ s.last ∧ s.last < stop) ∧
  (∀ v, start ≤ v → v < stop → ExactlyOne (fun s => s ∈ xs ∧ Covers s v)) ∧
  xs.Nodup

theorem partition {xs : List Span} {start stop : Nat}
    (ok : follows xs start stop = true) : start ≤ stop ∧ UniqueLayout xs start stop := by
  induction xs generalizing start with
  | nil =>
    simp only [follows,beq_iff_eq] at ok
    subst stop
    refine ⟨Nat.le_refl _,by simp,fun _ a b => ?_,by simp⟩
    omega
  | cons s xs ih =>
    simp only [follows,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
    obtain ⟨⟨eq,ordered⟩,tail⟩ := ok
    obtain ⟨endBound,inside,each,nd⟩ := ih tail
    refine ⟨by omega,?_,?_,List.nodup_cons.mpr ⟨?_,nd⟩⟩
    · intro h mem
      rcases List.mem_cons.mp mem with equal|later
      · subst h; omega
      · have := inside h later; omega
    · intro v low high
      by_cases head : v ≤ s.last
      · refine ⟨s,⟨List.mem_cons_self _ _,by unfold Covers; omega⟩,?_⟩
        rintro h ⟨mem,cover⟩
        rcases List.mem_cons.mp mem with equal|later
        · exact equal
        · have := inside h later
          unfold Covers at cover
          omega
      · obtain ⟨h,⟨mem,cover⟩,single⟩ := each v (by omega) high
        refine ⟨h,⟨List.mem_cons_of_mem _ mem,cover⟩,?_⟩
        rintro y ⟨mem',cover'⟩
        rcases List.mem_cons.mp mem' with equal|later
        · subst y; exact False.elim (head cover'.2)
        · exact single y ⟨later,cover'⟩
    · intro duplicate
      have := inside s duplicate
      omega

/-- A certificate compares chapter strings containing actual address labels
and texts. Non-overlap of the independently extracted layout is also checked.
Correctness of decoding and the decision about which characters to normalize
are explicit parts of the boundary outside the kernel. -/
structure Aligned (xml plain usfm : String) (xs : List Span) (last : Nat) : Prop where
  samePlain : xml = plain
  sameMarkup : plain = usfm
  layout : UniqueLayout xs 1 (last+1)

theorem align {xml plain usfm : String} {xs : List Span} {last : Nat}
    (a : xml = plain) (b : plain = usfm) (c : follows xs 1 (last+1) = true) :
    Aligned xml plain usfm xs last :=
  ⟨a,b,(partition c).2⟩

theorem alignLines {xml plain usfm : String} {n : Nat}
    (a : xml = plain) (b : plain = usfm) :
    Aligned xml plain usfm (lines 1 n) n := by
  apply align a b
  rw [Nat.add_comm n]
  exact lines_follow 1 n

theorem merged_not_two_lines (xs : List Span) (last : Nat)
    {v : Nat} (pos : 1 ≤ v) (bound : v ≤ last)
    (ok : UniqueLayout xs 1 (last+1)) (x y : Span)
    (a : x ∈ xs ∧ Covers x v) (b : y ∈ xs ∧ Covers y v) : x = y := by
  obtain ⟨_,_,unique⟩ := ok.2.1 v pos (by omega)
  exact (unique _ a).trans (unique _ b).symm

theorem gap_excludes_main {xs : List Span} {last v : Nat}
    (ok : UniqueLayout xs 1 (last+1))
    (s : Span) (mem : s ∈ xs) (gap : s.main = false) (hit : Covers s v) :
    ¬ ∃ y ∈ xs, y.main = true ∧ Covers y v := by
  rintro ⟨y,member,main,cover⟩
  have := ok.1 s mem
  have vlow : 1 ≤ v := Nat.le_trans this.1 hit.1
  have vhigh : v ≤ last := Nat.le_trans hit.2 (by omega)
  have e := merged_not_two_lines xs last vlow vhigh ok s y ⟨mem,hit⟩ ⟨member,cover⟩
  subst y
  exact Bool.noConfusion (gap.symm.trans main)

end Logos.Codex
