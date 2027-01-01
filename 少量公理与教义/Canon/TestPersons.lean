import Canon.PersonModels

/-! Complete the positive part of the witness, including all earlier
doctrinal, recognition and authority conditions at once. -/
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

variable (x : Roles) (skip : Option Item)

theorem rest (c : Choice) (no : ∀ t, c ≠ .item t) : Menu.law (account x skip) c := by
  cases c with
  | item t => exact (no t rfl).elim
  | creation i =>
    cases i with
    | via => exact fun _ _ => trivial
    | noSelf => exact fun _ e => (e rfl).elim
    | other => exact fun _ => id
    | word | jesus => rfl
    | only => exact fun _ _ h k => h.trans k.symm
    | visible => exact ⟨(1:Nat),rfl,(by decide : 1 ≠ 0)⟩
    | invisible => exact ⟨(2:Nat),(by decide : 2 ≠ 1),(by decide : 2 ≠ 0)⟩
    | order => exact fun _ _ _ _ => trivial
  | life s =>
    cases s with
    | overlap => exact ⟨false,trivial,trivial,trivial⟩
    | change => exact fun _ _ _ => id
    | warning => exact fun no => (no trivial).elim
    | rest => exact fun v => v.elim Bool.false_ne_true (by decide : ¬(2 ≤ 1))
    | byThird => exact fun _ => ⟨2,(by decide : 0 < 2),Nat.le_refl _,Or.inr (Nat.le_refl _)⟩
    | dead => exact fun v => v.elim Bool.false_ne_true (by decide : ¬(2 ≤ 0))
    | livingGod => exact Or.inl rfl
    | embodiment => exact fun _ _ => trivial
    | endures => exact fun _ _ e => Or.inr (Nat.le.step (e.resolve_left Bool.false_ne_true))
    | guest => exact ⟨false,trivial⟩
    | raise => exact fun _ _ _ => trivial
  | link => exact fun _ _ _ => trivial
  | start => exact Nat.le_refl _

theorem extra (k : Clause) (notOld : ∀ i, k ≠ .previous (.item i)) :
    read (scene x skip) k := by
  let m := account x skip
  have witness := OneStory.all (m := m) rfl (show m.a.lord m.a.jesus from trivial)
  have valid (r : Links.Pack) (yes : Sovereignty.legal r) :
      Bundle Sovereignty.double r m (affirm m True) published (universal m) (universal m)
        (fun _ => False) :=
    Sovereignty.namedReport yes rfl trivial ⟨false,Or.inr rfl⟩ (fun _ _ => Iff.rfl)
      (Sovereignty.wideRules _ m) (fun _ _ _ => trivial)
      (fun _ _ _ _ => trivial) (fun _ _ _ _ => trivial)
  cases k with
  | previous c => exact rest _ _ c (fun t e => notOld t (congrArg Clause.previous e))
  | indirect k => exact witness [k] k (List.mem_cons_self _ _)
  | self k => exact (valid ([],[k],[]) (by simp [Sovereignty.legal])).2.1 k (List.mem_cons_self _ _)
  | duty k =>
    by_cases yes : k ∈ Court.further
    · exact (valid ([],[],[k]) (by simpa [Sovereignty.legal,List.cons_subset] using yes)).2.2.1
        k (List.mem_cons_self _ _)
    · cases k <;> first | exact (yes (by decide)).elim | exact Or.inr rfl | exact fun _ _ => rfl
  | sharing => exact fun _ _ _ _ _ _ => trivial
  | owned => exact fun _ _ _ _ => trivial

def item (t : Item) := Clause.previous (Choice.item t)
def priorGoals (x : Roles) (skip : Option Item) (k : Clause) :=
  k ≠ item .t08 ∧ (k = item .t22 → x.j ≠ x.s) ∧ ∀ t, k = item t → skip ≠ some t

theorem earlier (h : x.intact) (k : Clause) (ok : priorGoals x skip k) :
    read (scene x skip) k := by
  by_cases u : ∃ i, k = item i
  · obtain ⟨t,rfl⟩ := u
    by_cases y : t = .t22
    · subst t
      exact twentyTwo x skip (ok.2.1 rfl)
    exact allBut x skip h t (ok.2.2 _ rfl) (fun e => ok.1 (congrArg item e)) y
  exact extra x skip k (fun t e => u ⟨t,e⟩)

abbrev Three := Option Bool
abbrev first : Three := none
abbrev second : Three := some false
abbrev third : Three := some true

def initial : Roles := ⟨Three,first,second,third,(· = third),(· = third)⟩

theorem simple : initial.intact := ⟨rfl,rfl,fun _ h _ => h⟩

theorem fundamental : (stage initial skip).goal .t08 := by
  refine ⟨⟨(by decide : first ≠ second),(by decide : first ≠ third),(by decide : second ≠ third)⟩,
    ?_,fun _ => rfl,fun _ => trivial,fun _ e => e⟩
  intro p
  rcases p with _|(_|_)
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)

theorem marks : stated (stage initial skip) five := by
  intro k _
  cases k with
  | unbegotten => exact (by decide : first ≠ second)
  | source => exact fun e => (by decide : first ≠ third) e.2
  | sender => exact fun e => (by decide : second ≠ third) e.2
  | fromFather | bySon =>
    intro p h
    have f : p = third :=
      (((fundamental skip).2.1 p).resolve_left h.1).resolve_left h.2
    exact ⟨rfl,f⟩

theorem accepted (k : Clause) (ok : ∀ t, k = item t → skip ≠ some t) :
    read (scene initial skip) k := by
  by_cases e : k = item .t08
  · subst k;exact fundamental skip
  exact earlier _ _ simple k ⟨e,fun _ => (by decide : second ≠ third),ok⟩

theorem possible : ∃ w : Scene, desired w ∧ (∀ k, read w k) ∧ stated w.m.a five := by
  have all (k : Clause) := accepted none k (fun _ _ => nofun)
  exact ⟨scene initial none,⟨fun t => all (item t),⟨rfl,trivial⟩,fun _ _ => trivial⟩,
    all,marks none⟩

theorem missing (t : Item) (e : t = .t06 ∨ t = .t13 ∨ t = .t24) :
    ¬ (stage initial (some t)).goal t := by
  rcases e with rfl | rfl | rfl
  · rintro ⟨_,⟨_,h,_⟩,_⟩; exact h rfl
  · exact fun h => h.2.1.2 rfl
  · exact fun h => (by decide : second ≠ third) h.1

end Canon.Persons
