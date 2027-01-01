import Logos.Determination
import Logos.Distinctions
import Logos.ReadingSpace
import Logos.Profiles
import Logos.Counterfactual

/-!
Translate the 32 formerly free answers into typed questions. This is an
optional interpretation of the 599-clause foreground. It constrains answer
slots only. It does not turn the open archive into a historical database
or impose a future-resurrection rule on the counterfactual trial.
-/
namespace Logos.Refinement
open Logic Survey Joint Profiles ReadingSpace Bits

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

def rows (c : Bridges.Collection) (o : OpenCases) : List (String × Prop) :=
  [("R07", Bridges.R07 c.gathering),
   ("W04", W04 o.answer),
   ("C05", Bridges.C05 c.garden),
   ("C08", Bridges.C08 c.origin),
   ("V09", Bridges.V09 c.work),
   ("H09", Determination.H09),
   ("P10", Bridges.P10 c.city),
   ("T01", Bridges.T01 c.origin),
   ("T07", T07 c.origin),
   ("M04", Distinctions.M04),
   ("K08", Distinctions.K08),
   ("R13", Determination.R13),
   ("G12", G12 o.invitation),
   ("B04", Determination.B04),
   ("B11", Distinctions.B11),
   ("N02", Distinctions.N02),
   ("N04", Determination.N04),
   ("N11", Determination.N11),
   ("D04", Bridges.D04 c.love),
   ("D10", Determination.D10),
   ("D13", D13 o.archive),
   ("F03", Determination.F03),
   ("F10", Determination.F10),
   ("Q16", Distinctions.Q16),
   ("Q20", Determination.Q20),
   ("J06", Determination.J06),
   ("J11", Distinctions.J11),
   ("J17", Determination.J17),
   ("L03", Bridges.L03 c.service),
   ("A06", Bridges.A06 c.crowd),
   ("A15", Determination.A15),
   ("A18", Bridges.A18 c.message)]

theorem list_matches (c : Bridges.Collection) (o : OpenCases) :
    (rows c o).map Prod.fst = free := rfl

def Match (c : Bridges.Collection) (o : OpenCases) (w : Sheet) :=
  ∀ p ∈ rows c o, w p.1 = true ↔ p.2

def Real (w : Sheet) := ∃ (v : Meaning) (c : Bridges.Collection) (o : OpenCases),
  Support.Accepts Repair.main Support.allLaws v ∧ Named (fun k => w k = true) v ∧
  Match c o w

noncomputable def bit (p : Prop) : Bool := by
  classical
  exact decide p

theorem bit_spec (p : Prop) : bit p = true ↔ p := by
  classical
  simp [bit]

theorem yes {p : Prop} (h : p) : bit p = true := (bit_spec p).mpr h
theorem no {p : Prop} (h : ¬ p) : bit p = false := by
  cases eq : bit p with
  | true => exact (h ((bit_spec _).mp eq)).elim
  | false => rfl

noncomputable def solved (c : Bridges.Collection) (o : OpenCases) :=
  (rows c o).map (fun p => bit p.2)

theorem pairing (c : Bridges.Collection) (o : OpenCases) (w : Sheet) :
    Match c o w ↔ free.map w = solved c o := by
  rw [← list_matches c o,List.map_map,solved,List.map_inj_left]
  constructor
  · intro h p hp
    exact Bool.eq_iff_iff.mpr ((h p hp).trans (bit_spec p.2).symm)
  · intro h p hp
    exact (Bool.eq_iff_iff.mp (h p hp)).trans (bit_spec p.2)

def layout (a b d : Bool) : Word :=
  [true,a,false,true,false,false,false,true,false,false,false,false,b,false,false,false,
   false,false,false,false,d,false,false,false,false,false,false,false,false,false,false,false]

theorem translation (c : Bridges.Collection) (o : OpenCases) :
    solved c o = layout (bit (W04 o.answer)) (bit (G12 o.invitation)) (bit (D13 o.archive)) := by
  simp only [solved,rows,List.map_cons,List.map_nil,
    yes (Bridges.summons c.gathering),no (Bridges.limits c.garden),yes (Bridges.will c.origin),
    no (Bridges.wage c.work), no Determination.purpose,no (Bridges.circumstances c.city),
    yes (Bridges.naming c.origin), no (reference c.origin).2.1,
    no Distinctions.purpose,no Distinctions.no_license,no Determination.no_date,
    no Determination.baptism,no Distinctions.two_guests,no Distinctions.consistency,
    no Determination.before_is_not_always,no Determination.sending,
    no (Bridges.word c.love),no Determination.foresight,no Determination.image,
    no Determination.designation,no Distinctions.over_time,no Determination.third_case,
    no Determination.life,no Distinctions.limited_transfer,no Determination.unity,
    no (Bridges.one_meal c.service),no (Bridges.no_unanimity c.crowd),
    no Determination.ordering,no (Bridges.later c.message).2]
  rfl

theorem bit_eq (a : Bool) : bit (a = true) = a := by
  exact Bool.eq_iff_iff.mpr (bit_spec _)

theorem any_three (a b d : Bool) (c : Bridges.Collection) :
    solved c (sample a b d) = layout a b d := by
  obtain ⟨x,y,z⟩ := possibilities a b d
  rw [translation,x,y,z,bit_eq,bit_eq,bit_eq]

theorem exact (w : Sheet) :
    Real w ↔ Realized enabled w ∧ ∃ a b d, free.map w = layout a b d := by
  constructor
  · rintro ⟨v,c,o,h,nm,sem⟩
    exact ⟨⟨v,(Contexts.main_iff _).mp h,nm⟩,_,_,_,
      ((pairing c o w).mp sem).trans (translation c o)⟩
  · rintro ⟨⟨v,h,nm⟩,a,b,d,codes⟩
    exact ⟨v,Bridges.sample,sample a b d,(Contexts.main_iff _).mpr h,nm,
      (pairing _ _ _).mpr (codes.trans (any_three _ _ _ _).symm)⟩

def options : List Word :=
  [layout false false false,layout false false true,layout false true false,layout false true true,
   layout true false false,layout true false true,layout true true false,layout true true true]

theorem keys (x : Word) : x ∈ options ↔ ∃ a b d, x = layout a b d := by
  constructor
  · intro mem
    simp only [options,List.mem_cons,List.not_mem_nil,or_false] at mem
    rcases mem with h|h|h|h|h|h|h|h <;> exact ⟨_,_,_,h⟩
  · rintro ⟨a,b,d,rfl⟩
    cases a <;> cases b <;> cases d <;> decide

theorem count : options.length = 8 ∧ options.Nodup := by decide

theorem suffix {w : Sheet} (h : Realized enabled w) :
    key w = free.map w ++ [true,true] := by
  obtain ⟨_,_,yes,_,_,link⟩ := (real_iff _ _).mp h
  have a := yes rfl
  rw [key,a,link a]

theorem same_record {w u : Sheet} (x : Real w) (y : Real u) :
    record w = record u ↔ free.map w = free.map u := by
  have a := ((exact _).mp x).1
  have b := ((exact _).mp y).1
  rw [key_exact a b,suffix a,suffix b]
  exact ⟨fun h => List.append_inj_left h (by simp),fun h => by rw [h]⟩

/-- The eight words are in bijection with the feasible 265-answer
vectors. There is no claim of only eight possible histories. -/
theorem eight (x : Word) :
    x ∈ options ↔ ∃ w, Real w ∧ free.map w = x := by
  constructor
  · intro h
    obtain ⟨a,b,d,rfl⟩ := (keys _).mp h
    obtain ⟨w,ok,eq⟩ := prescribe_answers enabled (layout a b d) rfl true true (.head _)
    have z : free.map w = layout a b d := List.append_inj_left eq (by rw [List.length_map];rfl)
    exact ⟨w,(exact _).mpr ⟨ok,a,b,d,z⟩,z⟩
  · rintro ⟨w,valid,rfl⟩
    exact (keys _).mpr ((exact _).mp valid).2

end Logos.Refinement
