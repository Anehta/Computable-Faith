import Canon.Meanings
import Logos.Refinement

/-! Another, more demanding specification. Carry over explicitly the entire
older typed interpretation of the free answers. Prove that its eight
records still fit, and determine exactly which individual answers suffice
to distinguish them. This is not an independent proof of those readings. -/
namespace Canon.ReadTogether
open Logos Logic Joint Survey Refinement
open Logos.Profiles (Sheet Realized record)
open Menu (Choice)
open Exchange (Paired)
open Meanings (Reading)

abbrev says (w : Sheet) : Answers := fun i => w i = true
def WithMeaning (xs : List Choice) (y : Dual.Row) (w : Sheet) :=
  Reading xs y (says w) true true ∧
  ∃ c o, Refinement.Match c o w

theorem values (w : Sheet) (a b d : Bool) (eq : free.map w = layout a b d) :
    w "R07" = true ∧ w "T01" = true ∧ w "K08" = false ∧ w "W04" = a ∧
      w "G12" = b ∧ w "D13" = d := by
  have atIndex (n : Nat) := congrArg (fun xs => xs[n]?) eq
  exact ⟨Option.some.inj (atIndex 0),Option.some.inj (atIndex 7),
    Option.some.inj (atIndex 10),Option.some.inj (atIndex 1),
    Option.some.inj (atIndex 12),Option.some.inj (atIndex 20)⟩

theorem unchanged {xs : List Choice} {y : Dual.Row} (ok : Paired xs y) (w : Sheet) :
    WithMeaning xs y w ↔ Real w := by
  constructor
  · rintro ⟨h,c,o,sem⟩
    have fill := ((Meanings.precise ok _ _ _).mp h).1
    obtain ⟨v,sat,n⟩ := (Canon.Profiles.all_sheets Repair.raw (fun _ _ _ => Iff.rfl)
      (says w)).mpr fill
    exact ⟨v,c,o,(Repair.equivalent _).mpr sat,n,sem⟩
  · intro full
    obtain ⟨⟨v,sat,n⟩,a,b,d,eq⟩ := (Refinement.exact w).mp full
    have fill := (Canon.Profiles.all_sheets Repair.raw (fun _ _ _ => Iff.rfl)
      (says w)).mp ⟨v,(Repair.equivalent _).mp ((Contexts.main_iff _).mpr sat),n⟩
    have z := values _ _ _ _ eq
    obtain ⟨_,c,o,_,_,sem⟩ := full
    exact ⟨(Meanings.precise ok _ _ _).mpr ⟨fill,fun _ => z.2.1,fun _ => z.1⟩,c,o,sem⟩

theorem stillEight {xs : List Choice} {y : Dual.Row} (ok : Paired xs y) (k : Bits.Word) :
    k ∈ options ↔ ∃ w, WithMeaning xs y w ∧ free.map w = k := by
  simp only [unchanged ok]
  exact eight k

def three := ["W04","G12","D13"]
def Determines (xs : List Choice) (y : Dual.Row) (keys : List String) :=
  ∀ w u, WithMeaning xs y w → WithMeaning xs y u →
    (∀ i ∈ keys, w i = u i) → record w = record u

theorem normal (w : Sheet) (h : Real w) :
    free.map w = layout (w "W04") (w "G12") (w "D13") := by
  obtain ⟨_,a,b,d,e⟩ := (Refinement.exact _).mp h
  obtain ⟨_,_,_,x,y,z⟩ := values _ _ _ _ e
  rw [x,y,z,e]

def sheet (a b d : Bool) (k : String) :=
  if k ∈ free then
    if k = "W04" then a else if k = "G12" then b else if k = "D13" then d
    else decide (k ∈ ["R07","C08","T01"])
  else decide (k ≠ "T05")

theorem sample (a b d : Bool) : Real (sheet a b d) := by
  have fill : Canon.Profiles.Fill (says (sheet a b d)) := fun i _ out => by simp [says,sheet,out]
  obtain ⟨v,sat,n⟩ := (Canon.Profiles.all_sheets Repair.raw (fun _ _ _ => Iff.rfl) _).mpr fill
  apply (Refinement.exact _).mpr
  refine ⟨⟨v,(Contexts.main_iff _).mp ((Repair.equivalent _).mpr sat),n⟩,a,b,d,?_⟩
  cases a <;> cases b <;> cases d <;> decide

theorem equalAt {w u : Sheet} (eq : record w = record u) (k : String) (m : k ∈ free) :
    w k = u k := by
  have e := ((Logos.Profiles.records w u).mp eq).1.2
  exact List.map_inj_left.mp e k m

theorem minKeys {xs : List Choice} {y : Dual.Row} (ok : Paired xs y) (ks : List String) :
    Determines xs y ks ↔ three ⊆ ks := by
  constructor
  · intro det i m
    apply Classical.byContradiction
    intro out
    have vary (a b d : Bool)
        (agree : ∀ k, k ≠ i → sheet false false false k = sheet a b d k)
        (mem : i ∈ free) (different : sheet false false false i ≠ sheet a b d i) : False :=
      different (equalAt (det _ _ ((unchanged ok _).mpr (sample false false false))
        ((unchanged ok _).mpr (sample a b d)) (fun k mk => agree k fun e => out (e ▸ mk))) _ mem)
    simp only [three,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl
    · exact vary true false false (fun k h => by simp [sheet,h]) (by decide) (by decide)
    · exact vary false true false (fun k h => by simp [sheet,h]) (by decide) (by decide)
    · exact vary false false true (fun k h => by simp [sheet,h]) (by decide) (by decide)
  · intro sub w u hw hu eq
    have a := (unchanged ok _).mp hw
    have b := (unchanged ok _).mp hu
    apply (same_record a b).mpr
    rw [normal w a,normal u b,eq "W04" (sub (by decide)),eq "G12" (sub (by decide)),
      eq "D13" (sub (by decide))]

end Canon.ReadTogether
