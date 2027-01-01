import Basis.Gate

/-! The seven yes/no links do not give seven independent bits. When
someone denies precisely one side of the pentagon, the other four
force it. All consistent diagrams have a realization on seven labels. -/
namespace Basis.Diagram
open Seven Thrones
set_option maxHeartbeats 15000000
set_option maxRecDepth 4096

structure Bits where
  k : Bool
  a : Bool
  b : Bool
  c : Bool
  h : Bool
  o : Bool
  s : Bool
  deriving DecidableEq, Repr

variable (r : Bits)
def says : Edge → Prop
  | .old .king => r.k
  | .old .office => r.a
  | .old .speaker => r.b
  | .old .seat => r.c
  | .house => r.h
  | .oath => r.o
  | .song => r.s

abbrev legal :=
  (r.b → r.c → r.h → r.o → r.a = true) ∧
  (r.a → r.c → r.h → r.o → r.b = true) ∧
  (r.a → r.b → r.h → r.o → r.c = true) ∧
  (r.a → r.b → r.c → r.o → r.h = true) ∧
  (r.a → r.b → r.c → r.h → r.o = true)

abbrev crosses := r.a && r.b && r.c
abbrev path2 := r.k && (crosses r || (r.h && r.o))
abbrev path18 := r.s && (r.o || (r.h && crosses r))
abbrev same := r.k && r.s && (r.h || (crosses r && r.o))

abbrev staff := if r.a then 0 else 1
abbrev inv := if (r.a && r.b) || (r.c && r.h && r.o) then 0 else if r.b then staff r else 2
abbrev endSeat := if crosses r || (r.h && r.o) then 0 else if r.c then inv r else 3
abbrev house := if r.h then 0 else if r.o then endSeat r else 4
abbrev poem2 := if r.k then 0 else 5
abbrev poem18 := if r.s then house r else 6

def chart : Label → Nat
  | .anointed => poem2 r
  | .zion => 0
  | .scepter => staff r
  | .invited => inv r
  | .exalted => endSeat r

theorem codes : legal r →
    (poem2 r = 0 ↔ r.k = true) ∧
    (0 = staff r ↔ r.a = true) ∧ (staff r = inv r ↔ r.b = true) ∧
    (inv r = endSeat r ↔ r.c = true) ∧ (0 = house r ↔ r.h = true) ∧
    (house r = endSeat r ↔ r.o = true) ∧ (poem18 r = house r ↔ r.s = true) ∧
    (poem2 r = endSeat r ↔ path2 r = true) ∧
    (poem18 r = endSeat r ↔ path18 r = true) ∧
    (poem2 r = poem18 r ↔ same r = true) := by
  obtain ⟨k,a,b,c,h,o,s⟩ := r
  cases a <;> cases b <;> cases c <;> cases h <;> cases o <;> cases k <;> cases s <;>
    simp [legal,poem2,staff,inv,endSeat,house,poem18,crosses,path2,path18,same]

def draws (w : World) := ∀ j, link w j ↔ says r j

theorem must (w) (l : draws r w) : legal r := by
  have a : w.b.m .zion = w.b.m .scepter ↔ r.a = true := l (.old .office)
  have b : w.b.m .scepter = w.b.m .invited ↔ r.b = true := l (.old .speaker)
  have c : w.b.m .invited = w.b.m .exalted ↔ r.c = true := l (.old .seat)
  have h : w.b.m .zion = w.david ↔ r.h = true := l .house
  have o : w.david = w.b.m .exalted ↔ r.o = true := l .oath
  refine ⟨fun B C H O => a.mp ?_,fun A C H O => b.mp ?_,fun A B H O => c.mp ?_,
    fun A B C O => h.mp ?_,fun A B C H => o.mp ?_⟩
  · exact ((h.mpr H).trans (o.mpr O)).trans ((b.mpr B).trans (c.mpr C)).symm
  · exact (a.mpr A).symm.trans (((h.mpr H).trans (o.mpr O)).trans (c.mpr C).symm)
  · exact ((a.mpr A).trans (b.mpr B)).symm.trans ((h.mpr H).trans (o.mpr O))
  · exact ((a.mpr A).trans ((b.mpr B).trans (c.mpr C))).trans (o.mpr O).symm
  · exact (h.mpr H).symm.trans ((a.mpr A).trans ((b.mpr B).trans (c.mpr C)))

theorem paths (w) (l : draws r w) :
    (path2 r → w.b.m .anointed = w.b.m .exalted) ∧
    (path18 r → w.song = w.b.m .exalted) ∧
    (same r → w.b.m .anointed = w.song) := by
  have g : openAt w (says r) := fun i => (l i).mpr
  have arm : (r.a = true ∧ r.b = true) ∧ r.c = true → w.b.m .zion = w.b.m .exalted := by
    intro d
    exact to_end _ _ g ⟨d.1.1,d.1.2,d.2⟩
  refine ⟨?_,?_,?_⟩
  · intro q
    simp only [path2,Bool.and_eq_true,Bool.or_eq_true] at q
    refine Eq.trans (g (.old .king) q.1) ?_
    exact q.2.elim arm (fun x => Eq.trans (g .house x.1) (g .oath x.2))
  · intro q
    simp only [path18,Bool.and_eq_true,Bool.or_eq_true] at q
    exact Eq.trans (g .song q.1) (q.2.elim (g .oath)
      (fun x => Eq.trans (Eq.symm (g .house x.1)) (arm x.2)))
  · intro q
    simp only [same,Bool.and_eq_true,Bool.or_eq_true] at q
    exact Eq.trans (g (.old .king) q.1.1) (Eq.trans
      (q.2.elim (g .house) (fun x => (arm x.1).trans (Eq.symm (g .oath x.2))))
      (Eq.symm (g .song q.1.2)))

end Basis.Diagram
