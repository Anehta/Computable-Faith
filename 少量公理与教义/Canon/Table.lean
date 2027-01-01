import Canon.Cost

/-! Complete truth tables. Count *assignments of judgments*, not worlds.
Any Boolean test of all the 31 goals can be evaluated on the 192 rows. -/
namespace Canon.Table
open Logos Creed Combinations Bits

def articleEnds : List Word := [
  [false,false,false,false,false],
  [false,false,false,false,true],
  [false,false,false,true,true],
  [false,false,true,false,false],
  [false,false,true,false,true],
  [false,false,true,true,true],
  [false,true,true,false,false],
  [false,true,true,false,true],
  [false,true,true,true,true],
  [true,true,true,false,false],
  [true,true,true,false,true],
  [true,true,true,true,true]]
def splitEnds : List Word := [
  [false,true,true,false,false],
  [false,true,true,false,true],
  [false,true,true,true,true],
  [true,false,false,false,false],
  [true,false,false,false,true],
  [true,false,false,true,true],
  [true,false,true,false,false],
  [true,false,true,false,true],
  [true,false,true,true,true],
  [true,true,true,false,false],
  [true,true,true,false,true],
  [true,true,true,true,true]]

def cases31 := fill articleEnds 4
def cases12 := fill splitEnds 7

def mainKeys : List Topic := [.t03,.t07,.t22,.t25,.t17,.t18,.t23,.t21,.t20]
def splitKeys : List Pin :=
  [.know,.offer,.image,.spiritTitle,.otherTitle,.sonHonor,.spiritHonor,.rest,.live,.renewal,.reign,.judgment]

noncomputable def code {X : Type} (keys : List X) (s : X → Prop) : Word :=
  keys.map fun x => bit (s x)

theorem prescribe_all {X : Type} [DecidableEq X] {keys : List X} {w : Word}
    (nd : keys.Nodup) (len : keys.length = w.length) : ∃ s, code keys s = w := by
  induction keys generalizing w with
  | nil =>
    cases w with
    | nil => exact ⟨fun _ => False,rfl⟩
    | cons => contradiction
  | cons a xs ih =>
    cases w with
    | nil => contradiction
    | cons b t =>
      obtain ⟨fresh,tail⟩ := List.nodup_cons.mp nd
      obtain ⟨p,hp⟩ := ih tail (Nat.succ.inj len)
      let f x := if x = a then b = true else p x
      have eq : code xs f = code xs p := List.map_inj_left.mpr fun x hx =>
        congrArg bit (if_neg (show x ≠ a from fun e => fresh (e ▸ hx)))
      have head : bit (f a) = b := read_bit.mpr (by simp [f])
      refine ⟨f,?_⟩
      change bit (f a) :: code xs f = _
      rw [eq,hp,head]

theorem first_spec (a b c d e : Bool) :
    [a,b,c,d,e] ∈ articleEnds ↔
      (a = true → b = true) ∧ (b = true → c = true) ∧ (d = true → e = true) := by
  revert a b c d e
  decide

theorem second_spec (a b c d e : Bool) :
    [a,b,c,d,e] ∈ splitEnds ↔
      (a = true ∨ b = true) ∧ (b = true → c = true) ∧ (d = true → e = true) := by
  revert a b c d e
  decide

def Orderly (s : Sheet) :=
  (s .t17 → s .t18) ∧ (s .t18 → s .t23) ∧ (s .t21 → s .t20)

theorem first (s : Sheet) :
    code mainKeys s ∈ cases31 ↔ Orderly s := by
  rw [cases31,cut]
  change (4 ≤ 9 ∧ [bit (s .t17),bit (s .t18),bit (s .t23),bit (s .t21),bit (s .t20)] ∈ _) ↔ _
  rw [and_iff_right (by decide : 4 ≤ 9),first_spec]
  simp only [yes,Orderly]

theorem second (v : Row) :
    code splitKeys v ∈ cases12 ↔ Legal v := by
  rw [cases12,cut]
  change (7 ≤ 12 ∧ [bit (v .rest),bit (v .live),bit (v .renewal),bit (v .reign),bit (v .judgment)] ∈ _) ↔ _
  rw [and_iff_right (by decide : 7 ≤ 12),second_spec]
  simp only [yes,Legal]

theorem ordered (m : Interpretation) : Orderly (Holds m) :=
  ⟨rule17 m,rule18 m,court_of_reign m⟩

theorem unchanged {s : Sheet} (o : Orderly s) :
    code mainKeys (consequence s) = code mainKeys s := by
  have a : consequence s .t18 = s .t18 := propext ⟨fun h => h.elim id o.1,Or.inl⟩
  have b : consequence s .t23 = s .t23 :=
    propext ⟨fun h => h.elim id (fun g => o.2.1 (g.elim id o.1)),Or.inl⟩
  have c : consequence s .t20 = s .t20 := propext ⟨fun h => h.elim id o.2.2,Or.inl⟩
  simp only [code,mainKeys,List.map_cons,List.map_nil,a,b,c]
  rfl

theorem lengths (w : Word) (n : Nat) {suffix : List Word}
    (h : ∀ e ∈ suffix, List.length e = 5) (a : w ∈ fill suffix n) :
    w.length = n+5 := by
  obtain ⟨le,mem⟩ := (cut w n suffix).mp a
  have := h _ mem
  rw [List.length_drop] at this
  omega

theorem range31 (w : Word) :
    w ∈ cases31 ↔ ∃ m, code mainKeys (Holds m) = w := by
  constructor
  · intro a
    have L := lengths w 4 (suffix := articleEnds)
      (fun e mem => of_decide_eq_true (List.all_eq_true.mp
        (by decide : articleEnds.all (fun e => decide (e.length = 5)) = true) e mem)) a
    obtain ⟨s,h⟩ := prescribe_all (keys := mainKeys) (w := w) (by decide) (by rw [L];rfl)
    have good := (first s).mp (h.symm ▸ a)
    obtain ⟨m,e,_⟩ := realize_min s True True
    exact ⟨m,by rw [e,unchanged good,h]⟩
  · rintro ⟨m,rfl⟩
    exact (first _).mpr (ordered m)

theorem range12 (w : Word) :
    w ∈ cases12 ↔ ∃ m, code splitKeys (value m) = w := by
  constructor
  · intro a
    have L := lengths w 7 (suffix := splitEnds)
      (fun e mem => of_decide_eq_true (List.all_eq_true.mp
        (by decide : splitEnds.all (fun e => decide (e.length = 5)) = true) e mem)) a
    obtain ⟨v,h⟩ := prescribe_all (keys := splitKeys) (w := w) (by decide) (by rw [L];rfl)
    have good := (second v).mp (h.symm ▸ a)
    obtain ⟨m,e⟩ := (Examples.exact_range _).mpr good
    exact ⟨m,by rw [e,h]⟩
  · rintro ⟨m,rfl⟩
    exact (second _).mpr (valid m)

theorem totals :
    cases31.Nodup ∧ cases31.length = 192 ∧ cases12.Nodup ∧ cases12.length = 1536 := by
  refine ⟨no_repeat (by decide) _,?_,no_repeat (by decide) _,?_⟩
  · rw [cases31,size]; rfl
  · rw [cases12,size]; rfl

theorem same_answers {m n : Interpretation} :
    code mainKeys (Holds m) = code mainKeys (Holds n) ↔ Holds m = Holds n := by
  refine ⟨fun eq => ?_,fun eq => congrArg _ eq⟩
  funext t
  apply propext
  by_cases key : t ∈ mainKeys
  · have b := List.map_inj_left.mp eq t key
    exact (yes (p:=Holds m t)).symm.trans (by rw [b,yes])
  · have g : t ∈ given := by
      cases t <;> first | decide | exact False.elim (key (by decide))
    exact iff_of_true ((built _).mpr g m (fun _ h => h.elim))
      ((built _).mpr g n (fun _ h => h.elim))

def readKey (w : Word) (t : Topic) : Prop :=
  if t ∈ mainKeys then w[mainKeys.indexOf t]? = some true else True

theorem decode (m : Interpretation) : readKey (code mainKeys (Holds m)) = Holds m := by
  funext t
  apply propext
  by_cases key : t ∈ mainKeys
  · unfold readKey
    rw [if_pos key,code,List.getElem?_map]
    have g : mainKeys[mainKeys.indexOf t]? = some t := by
      cases t <;> first | rfl | revert key; decide
    rw [g]
    change some (bit (Holds m t)) = some true ↔ _
    rw [Option.some.injEq,yes]
  · have g : t ∈ given := by
      cases t <;> first | decide | exact False.elim (key (by decide))
    exact iff_of_true (by simp [readKey,key])
      ((built _).mpr g m (fun _ h => h.elim))

/-- Any test, not only positive implications. -/
theorem exhaustive (P : Sheet → Prop) :
    (∀ m, P (Holds m)) ↔ ∀ w ∈ cases31, P (readKey w) := by
  constructor
  · intro h w mem
    obtain ⟨m,rfl⟩ := (range31 w).mp mem
    rw [decode]
    exact h m
  · intro h m
    have z := h _ ((range31 _).mpr ⟨m,rfl⟩)
    rw [decode] at z
    exact z

end Canon.Table
