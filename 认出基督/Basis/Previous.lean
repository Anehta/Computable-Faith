import Basis.CreativeCases
import Basis.BreakCases
import Basis.ResurrectionCases

/-! Price of recovering specifically the earlier twenty-two. The
adversary may restore even the eleven inactive options. -/
namespace Basis.Previous
open Plain Focus Canon.Free Variant
set_option maxHeartbeats 4600000
set_option maxRecDepth 4096

def fragment (v : Setting) := ∀ t ∈ old, v.a.goal t
def enoughFor (xs : List Key) := ∀ v, accepts v xs → fragment v

structure Also (v : Setting) : Prop where
  jointWork : use v .jointWork := by exact Test.witness False .jointWork
  groundReal : use v .groundReal := by exact Test.witness False .groundReal
  upGood : use v .upGood := by exact Test.witness False .upGood
  informed : use v .informed := by exact Test.witness False .informed
  resource : use v .resource := by exact Test.witness False .resource
  son : use v .son := by exact Test.witness False .son
  down : use v .down := by exact Test.witness False .down
  exclusive : use v .exclusive := by exact Test.witness False .exclusive
  keepText : use v .keepText := by exact Test.witness False .keepText
  parentMember : use v .parentMember := by exact Test.witness False .parentMember
  continueMission : use v .continueMission := by exact Test.witness False .continueMission

theorem outside {v} (a : Also v) (k : Key) (no : active k ≠ true) : use v k := by
  cases k with
  | g0 k =>
    cases k with
    | jointWork => exact a.jointWork
    | groundReal => exact a.groundReal
    | upGood => exact a.upGood
    | _ => contradiction
  | g1 k =>
    cases k with
    | informed => exact a.informed
    | resource => exact a.resource
    | _ => contradiction
  | g2 k =>
    cases k with
    | son => exact a.son
    | _ => contradiction
  | g3 k =>
    cases k with
    | _ => contradiction
  | g4 k =>
    cases k with
    | _ => contradiction
  | g5 k =>
    cases k with
    | down => exact a.down
    | _ => contradiction
  | g6 k =>
    cases k with
    | _ => contradiction
  | g7 k =>
    cases k with
    | _ => contradiction
  | g8 k =>
    cases k with
    | exclusive => exact a.exclusive
    | _ => contradiction
  | g9 k =>
    cases k with
    | _ => contradiction
  | g10 k =>
    cases k with
    | keepText => exact a.keepText
    | _ => contradiction
  | g11 k =>
    cases k with
    | parentMember => exact a.parentMember
    | continueMission => exact a.continueMission
    | _ => contradiction
  | g12 k =>
    cases k with
    | _ => contradiction

theorem needed (xs : List Key) (ok : enoughFor xs) {k t} (m : t ∈ old)
    (l : Plain.loses k t) : k ∈ xs := by
  obtain ⟨v,n,o⟩ := l
  apply Classical.byContradiction
  intro missing
  exact n (ok _ (fun _ j => o _ (by rintro rfl; exact missing j)) _ m)

theorem require (xs : List Key) (ok : enoughFor xs) {k t} (m : t ∈ old)
    {v} (b : Keep v [k]) (a : Also v) (no : ¬v.a.goal t) : k ∈ xs := by
  refine needed xs ok m ⟨v,no,?_⟩
  intro j ne
  by_cases z : active j = true
  · exact preserved b _ z (by simpa using ne)
  · exact outside a j z

def joint : List Key := [Key.via,Key.selfBan,Key.report,Key.bodily,Key.permanent,Key.justOne]

theorem six (xs) (h : enoughFor xs) : joint ⊆ xs := by
  have r (v : Setting) (k) (t) (m : t ∈ old) (b : Keep v [k])
      (a : Also v) (no : ¬v.a.goal t) := require xs h m b a no
  simp only [joint,List.cons_subset,List.nil_subset,and_true]
  refine ⟨r _ _ .t25 (by decide) keep_silentAct ?_ (fun g => g.1.1),
    r _ _ .t25 (by decide) keep_ownAct ?_ (fun g => g.1.1),
    r _ _ .t20 (by decide) keep_missingReport ?_ (fun g => g.1 i0),
    r _ _ .t20 (by decide) keep_unreliable ?_ (fun g => g.1 i0),
    r _ _ .t20 (by decide) keep_laterLoss ?_ (fun g => g.1 i0),
    needed xs h (t := .t24) (by decide)
      (Plain.carry (by decide) Cert.drop_justOne (by decide) (by decide))⟩
  · exact {jointWork := fun _ _ _ h => h}
  · exact {jointWork := fun _ _ _ _ => trivial}
  · exact {}
  · exact {}
  · exact {}

theorem fifth {v} (f : fragment v) : v.a.goal .t05 := by
  have a := (f .t13 (by decide)).1
  obtain ⟨x,_,only⟩ := (f .t06 (by decide)).2.2
  exact ⟨a.1.symm,a.2.1,fun p b => (only p b).trans (only _ a.2.1).symm⟩

end Basis.Previous
