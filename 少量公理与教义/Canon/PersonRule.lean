import Canon.FourthPerson

/-! Exact test with all five new conditions and all eighty earlier
candidates available simultaneously. No earlier question is assumed free. -/
namespace Canon.Persons
open Free (Data Item)
open Menu (Choice)
open Life (Account)
open Sovereignty (Scene Clause read desired allKeys)
open Logos
open Sovereignty (Bundle universal published)
open OneStory (affirm)
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

def Holds (w : Scene) (ys : List Clause) (l : List Mark) :=
  (∀ k ∈ ys, read w k) ∧ stated w.m.a l
def Solution (ys : List Clause) (l : List Mark) :=
  ∀ w, Holds w ys l → desired w

def test (ys : List Clause) (l : List Mark) :=
  item .t08 ∈ ys ∨ (four ⊆ l ∧ (Mark.sender ∈ l ∨ item .t22 ∈ ys))

variable {ys : List Clause} {l : List Mark}

theorem needAnchors (h : Solution ys l) (t : Item)
    (e : t = .t06 ∨ t = .t13 ∨ t = .t24) : item t ∈ ys := by
  apply Classical.byContradiction
  intro no
  have related : Holds (scene initial (some t)) ys l := by
    refine ⟨fun k mem => accepted _ k ?_,fun k _ => marks _ k (inventory.2.2 k)⟩
    intro u hk hu
    have eq := Option.some.inj hu
    exact no (eq.symm ▸ hk ▸ mem)
  exact missing t e ((h _ related).1 t)

theorem required (h : Solution ys l) : test ys l := by
  by_cases in8 : item .t08 ∈ ys
  · exact Or.inl in8
  have force (k : Mark) (no22 : k = .sender → item .t22 ∉ ys) : k ∈ l := by
    apply Classical.byContradiction
    intro no
    obtain ⟨w,a,b,c⟩ := absent k
    refine c ((h w ⟨?_,?_⟩).1 .t08)
    · exact fun t m => a t (fun e => in8 (e ▸ m)) (fun p e => no22 p (e ▸ m))
    · exact fun i m => b i (fun e => no (e ▸ m))
  refine Or.inr ⟨?_,?_⟩
  · intro k hk
    exact force k (fun e => ((by decide : Mark.sender ∉ four) (e ▸ hk)).elim)
  by_cases in22 : item .t22 ∈ ys
  · exact Or.inr in22
  exact Or.inl (force .sender (fun _ => in22))

/-- If the original roles hold, repair only the two relations which might
make someone their own source or sender. The truth of no. 24 is preserved. -/
def tighten (m : Account) : Account :=
  {m with a := {m.a with
    origin := fun p q => p = m.a.father ∧ q = m.a.spirit
    mission := fun p q => p = m.a.jesus ∧ q = m.a.spirit}}

def refineScene (w : Scene) : Scene :=
  let d := w.d
  ⟨tighten w.m,
    ⟨d.Saying,d.a,d.b,d.about,d.found,d.brought,d.calls,d.christ,d.reports,d.abides,d.gives,d.david⟩,
    w.log,w.aim,w.authority,w.reply⟩

theorem preserves (w : Scene) (h : w.m.a.goal .t24) (k : Clause) :
    read (refineScene w) k ↔ read w k := by
  cases k with
  | previous c =>
    cases c with
    | item t =>
      cases t <;> try rfl
      exact ⟨fun _ => h,fun _ => ⟨h.1,⟨rfl,rfl⟩,⟨rfl,rfl⟩,
        w.m.a.spirit,⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩,fun _ e => e.1.2⟩⟩
    | creation e => cases e <;> rfl
    | life e => cases e <;> rfl
    | _ => rfl
  | _ => rfl

theorem canTighten (w : Scene) (a : w.m.a.goal .t06) (b : w.m.a.goal .t08)
    (c : w.m.a.goal .t13) (d : w.m.a.goal .t24) :
    stated (refineScene w).m.a five := by
  have born := Free.fifth w.m.a a c
  have rest := (exhaust (a := (refineScene w).m.a) born
    ((preserves w d (item .t24)).mpr d)).mpr b.2.1
  intro k _
  cases k with
  | unbegotten => exact fun h => b.1.1 (born.2.2 _ h)
  | source => exact fun h => b.1.2.1 h.2
  | sender => exact fun h => b.1.2.2 h.2
  | fromFather | bySon => exact rest _ (by decide)

theorem reduce (h : Solution ys l) : Enough read desired (item .t08 :: ys) := by
  intro w g
  have take (k : Clause) (m : k ∈ ys) := g k (List.mem_cons_of_mem _ m)
  have a := take _ (needAnchors h .t06 (Or.inl rfl))
  have b := g _ (List.mem_cons_self _ _)
  have c := take _ (needAnchors h .t13 (Or.inr (Or.inl rfl)))
  have d := take _ (needAnchors h .t24 (Or.inr (Or.inr rfl)))
  have all := canTighten w a b c d
  have new := h (refineScene w)
    ⟨fun k m => (preserves w d k).mpr (take _ m),fun k _ => all k (inventory.2.2 k)⟩
  exact ⟨fun t => (preserves w d (item t)).mp (new.1 t),new.2⟩

theorem article (ys : List Clause) (yes : ys ⊆ allKeys)
    (h : Enough read desired ys) (t : Item) (mem : t ∈ Menu.other) (ne : t ≠ .t22) :
    item t ∈ ys := by
  let p := Sovereignty.parse ys
  have link : ∀ k, k ∈ Sovereignty.keys p ↔ k ∈ ys := Sovereignty.parseAll ys
  have leg : Sovereignty.valid p :=
    (Sovereignty.inMenu _).mp (fun _ hk => yes ((link _).mp hk))
  have sol := (Sovereignty.flat p).mp (fun w g => h w (fun _ m => g _ ((link _).mpr m)))
  have first := ((Sovereignty.criterion _ _ _ leg).mp sol).1
  have necessary := ((Menu.criterion _).mp first).1 t mem
  have ok := (List.mem_cons.mp necessary).resolve_left (fun e => ne (Choice.item.inj e))
  exact (link _).mp ((Sovereignty.picked p _).mpr ok)

theorem criterion (ys : List Clause) (l : List Mark) (yes : ys ⊆ allKeys) :
    Solution ys l ↔ Enough read desired (item .t08 :: ys) ∧ test ys l := by
  constructor
  · exact fun h => ⟨reduce h,required h⟩
  rintro ⟨old,n⟩ w ⟨selected,new⟩
  have fetch (t : Item) (a : t ∈ Menu.other) (b : t ≠ .t22) (c : t ≠ .t08) : w.m.a.goal t := by
    have bound : item .t08 :: ys ⊆ allKeys := List.cons_subset.mpr ⟨by decide,yes⟩
    have taken := article _ bound old t a b
    have sep : item t ≠ item .t08 := fun e => c (Choice.item.inj (Clause.previous.inj e))
    exact selected _ ((List.mem_cons.mp taken).resolve_left sep)
  have tr : w.m.a.goal .t08 := by
    rcases n with m|⟨incl,last⟩
    · exact selected _ m
    exact eight (fetch .t01 (by decide) (by decide) (by decide))
      (fetch .t06 (by decide) (by decide) (by decide))
      (fetch .t13 (by decide) (by decide) (by decide))
      (fetch .t24 (by decide) (by decide) (by decide))
      (fun k m => new _ (incl m)) (last.imp (new _) (selected _))
  exact old w (fun k hk => (List.mem_cons.mp hk).elim (fun e => e.symm ▸ tr) (selected k))

end Canon.Persons
