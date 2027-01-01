import Canon.Free

/-! All possible joint answers on the proof-free vocabulary. The constructed
records are logical witnesses only. No historical realism is claimed. -/
namespace Canon.Free
open Logos
open scoped Classical

def Coherent (p : Sheet) :=
  (p .t06 → p .t13 → p .t05) ∧
  (p .t04 → (p .t01 ∨ p .t08) → (p .t05 ∨ p .t13) → p .t09)

theorem fifth (a : Data) (prior : a.goal .t06) (flesh : a.goal .t13) :
    a.goal .t05 := by
  obtain ⟨b,_,only⟩ := prior.2.2
  exact ⟨flesh.1.1.symm,flesh.1.2.1,fun x h => (only x h).trans (only _ flesh.1.2.1).symm⟩

theorem ninth (a : Data) (made : a.goal .t04) (share : a.goal .t01 ∨ a.goal .t08)
    (son : a.goal .t05 ∨ a.goal .t13) : a.goal .t09 := by
  have co : a.essence a.jesus = a.root := by
    rcases share with common|three
    · obtain ⟨_,h,_⟩ := common
      exact (h.2.2.2 _).trans (h.2.2.2 _).symm
    · exact three.2.2.1 _
  exact ⟨son.elim (fun h => h.2.1) (fun h => h.1.2.1),fun f => (made.1 _ f).2 co.symm⟩

theorem required (a : Data) : Coherent a.goal := ⟨fifth a,ninth a⟩

namespace Construct
noncomputable section
abbrev Pos := Option Bool
abbrev F : Pos := none
abbrev J : Pos := some false
variable (p : Sheet)

def shared := p .t01 ∨ p .t08
def marked := p .t05 ∨ p .t13
def born := marked p ∨ p .t09
def single := p .t05 ∨ p .t06
def nameOf : Pos := if marked p then J else F
def wind : Pos := if p .t08 then some true else F
def ess (x : Pos) : Nat := if x = F then 0 else if shared p then 0 else 3
def role (x : Pos) : Prop :=
  if single p then x = (if born p then J else F) else born p
def work (x : Nat) := x = 1 ∨ x = 2 ∨ x = 4 ∨ (born p ∧ ¬ p .t09 ∧ x = ess p J)

abbrev sample : Data where
  E := Nat
  P := Pos
  W := Bool
  I := Bool
  N := Bool
  Observation := Bool
  Outcome := Unit
  Woman := Unit
  Child := Unit
  Ref := Nat
  Text := Unit
  Body := Unit
  Gift := Bool
  People := Unit
  Kind := Unit
  father := F
  word := nameOf p
  jesus := J
  spirit := wind p
  helper := wind p
  essence := ess p
  before := fun x y => x = y ∨ (x = 0 ∧ (p .t01 ∨ y ≠ 5))
  real := fun _ _ => True
  positive := fun pred => pred 0
  address := fun _ => if p .t02 then F else J
  see := fun _ w => w
  offer := fun e _ _ => p .t03 ∨ e ≠ 0
  image := fun _ w => if p .t07 then w else false
  made := work p
  visible := fun x => x = 1 ∧ p .t04
  through := fun _ x => x = 1 ∨ x = 2 ∨ p .t10
  begotten := role p
  present := fun _ _ => True
  prior := fun _ => p .t06
  gloryBefore := fun _ _ _ => True
  people := fun _ => p .t11
  goalLife := fun _ _ => True
  goalRaise := fun _ _ => True
  need := fun _ => 0
  authorized := fun x _ => x = some J
  able := fun _ _ => True
  human := fun _ => p .t14
  divine := fun _ => True
  mary := ()
  mother := fun _ => ()
  named := fun _ => some (nameOf p)
  source := fun _ => wind p
  beforeUnion := fun _ => True
  virgin := fun _ _ => p .t12
  conceived := ()
  delivered := ()
  deity := true
  humanity := false
  eternal := fun n => n = true ∧ p .t13
  bears := fun _ _ _ => True
  start := 0
  who := fun _ => some (nameOf p)
  tick := id
  order := 0
  cross := 1
  expiry := 2
  grave := 3
  pilate := fun _ => p .t15
  crucified := fun _ => True
  deadAt := fun _ => True
  buried := fun _ => True
  forSins := fun _ => p .t16
  heals := fun _ _ => True
  included := fun _ => True
  livesAs := fun _ n t => n = true ∨ (0 < t ∧ (t = 1 → ¬ p .t17) ∧ (2 < t → p .t18))
  died := 0
  event := True
  ascends := fun _ _ => p .t19
  seat := fun _ _ => True
  appears := fun _ _ => True
  throne := fun t => if t = 3 ∨ p .t21 then some J else none
  ascent := 3
  coming := 4
  judges := fun _ _ => p .t20
  dead := fun i => i = false
  live := fun i => i = true
  lord := fun _ => p .t22
  dwells := fun _ _ => True
  revives := fun _ _ _ => p .t23
  origin := fun _ x => x = wind p ∧ p .t24
  mission := fun _ _ => True
  worship := fun _ => p .t25
  glory := fun _ => True
  prophet := false
  firstWord := ()
  lastWord := ()
  moved := fun _ _ => True
  speaks := fun _ _ => p .t26
  behind := fun _ _ => True
  member := fun _ => True
  body := fun _ => ()
  gift := fun i => if p .t27 then i else false
  first := false
  sends := fun _ _ => True
  apostolic := fun _ => True
  setApart := fun _ => p .t28
  membersSent := fun _ _ => True
  rite := fun _ => ()
  turns := fun _ => True
  forgiven := fun _ => p .t29
  hears := fun _ => True
  emerges := fun _ => True
  raised := fun _ => p .t30
  beginning := 5
  welcomed := fun _ => True
  home := fun _ _ => True
  tears := fun _ _ => False
  perishes := fun _ _ => False
  alive := fun _ _ => p .t31

theorem zero : (sample p).root = 0 := by
  change ess p F = 0
  simp [ess]

theorem wind_ne : wind p ≠ J := by
  unfold wind
  split <;> decide

theorem first : (sample p).goal .t01 ↔ p .t01 := by
  constructor
  · rintro ⟨e,h,_⟩
    have he : (0 : Nat) = e := (zero p).symm.trans (h.2.2.2 F)
    subst e
    have c := h.1 5
    exact (c.resolve_left (by decide : (0 : Nat) ≠ 5)).2.resolve_right (fun k => k rfl)
  · intro h
    refine ⟨0,⟨fun _ => Or.inr ⟨rfl,Or.inl h⟩,fun _ => trivial,fun _ k => k,?_⟩,
      fun _ ok => (ok.2.2.2 F).symm.trans (zero p)⟩
    intro x
    change ess p x = 0
    simp [ess,shared,h]

theorem second : (sample p).goal .t02 ↔ p .t02 := by
  have a : (sample p).address false = F ↔ p .t02 := by
    change (if p .t02 then F else J) = F ↔ _
    by_cases k : p .t02 <;> simp [k,F,J]
  exact ⟨fun h => a.mp (h.1 false),fun h =>
    ⟨fun _ => a.mpr h,F,fun _ => a.mpr h,fun _ t => (t false).symm.trans (a.mpr h)⟩⟩

theorem third : (sample p).goal .t03 ↔ p .t03 := by
  constructor
  · intro h
    have yes : Capacity.Feasible ((sample p).offer 1 false) (fun _ => True) :=
      ⟨(),Or.inr (by decide : (1 : Nat) ≠ 0),trivial⟩
    obtain ⟨_,k,_⟩ := h.2 1 false _ yes
    exact k.resolve_right (fun ne => ne (zero p))
  · intro h
    exact ⟨fun f => ⟨f,fun _ => rfl⟩,fun _ _ _ ⟨b,_,g⟩ => ⟨b,Or.inl h,g⟩⟩

theorem fourth (ok : Coherent p) : (sample p).goal .t04 ↔ p .t04 := by
  constructor
  · rintro ⟨_,⟨_,v,_⟩,_⟩
    exact v.2
  · intro h
    refine ⟨?_,⟨1,⟨rfl,h⟩,Or.inl rfl,Or.inl rfl⟩,
      2,fun e => (by decide : (2 : Nat) ≠ 1) e.1,Or.inr (Or.inl rfl),Or.inr (Or.inl rfl)⟩
    intro x w
    change work p (x : Nat) at w
    have bounds : (x : Nat) ≠ 0 ∧ (x : Nat) ≠ 5 := by
      rcases w with e|e|e|⟨b,ng,e⟩
      · subst x; exact (by decide : (1 : Nat) ≠ 0 ∧ (1 : Nat) ≠ 5)
      · subst x; exact (by decide : (2 : Nat) ≠ 0 ∧ (2 : Nat) ≠ 5)
      · subst x; exact (by decide : (4 : Nat) ≠ 0 ∧ (4 : Nat) ≠ 5)
      · have away : ¬ shared p := fun s => ng (ok.2 h s (b.resolve_right ng))
        change x = ess p J at e
        rw [e]
        simp [ess,away,J,F]
    exact ⟨Or.inr ⟨zero p,Or.inr bounds.2⟩,fun e => bounds.1 (e.symm.trans (zero p))⟩

theorem identity : J = nameOf p ↔ marked p := by
  by_cases h : marked p <;> simp [nameOf,h,J,F]

theorem child : role p J ↔ born p := by
  by_cases h : single p
  · by_cases k : born p <;> simp [role,h,k,J,F]
  · simp [role,h]

theorem distinguished : ExactlyOne (role p) ↔ single p := by
  by_cases h : single p
  · exact iff_of_true ⟨if born p then J else F,by simp [role,h],
      fun _ x => by simpa only [role,if_pos h] using x⟩ h
  · refine iff_of_false ?_ h
    rintro ⟨x,b,unique⟩
    have all (y) : role p y := by simpa only [role,if_neg h] using b
    exact (by decide : F ≠ J) ((unique F (all F)).trans (unique J (all J)).symm)

theorem five (ok : Coherent p) : (sample p).goal .t05 ↔ p .t05 := by
  constructor
  · intro h
    have a := (identity p).mp h.1
    have b := (distinguished p).mp ⟨J,h.2.1,h.2.2⟩
    exact b.elim id (fun i => a.elim id (ok.1 i))
  · intro h
    have y := (child p).mpr (Or.inl (Or.inl h))
    obtain ⟨_,_,u⟩ := (distinguished p).mpr (Or.inl h)
    exact ⟨(identity p).mpr (Or.inl h),y,fun x g => (u x g).trans (u J y).symm⟩

theorem six : (sample p).goal .t06 ↔ p .t06 := by
  constructor
  · rintro ⟨_,⟨_,h,_⟩,_⟩
    exact h
  · exact fun h => ⟨fun _ => trivial,⟨false,h,trivial,trivial,trivial⟩,
      (distinguished p).mpr (Or.inr h)⟩

theorem seven : (sample p).goal .t07 ↔ p .t07 := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    obtain ⟨f,e⟩ := h (fun b => b = true)
    have same : (sample p).image J false = (sample p).image J true := by
      change (if p .t07 then false else false) = (if p .t07 then true else false)
      simp [no]
    have ff : (false = true) = (true = true) := (e false).symm.trans ((congrArg f same).trans (e true))
    exact Bool.false_ne_true (Eq.mpr ff rfl)
  · intro h f
    refine ⟨f,fun w => ?_⟩
    change f (if p .t07 then w else false) = f w
    rw [if_pos h]

theorem eight : (sample p).goal .t08 ↔ p .t08 := by
  constructor
  · intro h
    exact Classical.byContradiction (fun no => h.1.2.1 (show F = wind p from (if_neg no).symm))
  · intro h
    have w : wind p = some true := if_pos h
    refine ⟨⟨(by decide : F ≠ J),?_,Ne.symm (wind_ne p)⟩,?_,?_,fun _ => trivial,?_⟩
    · change F ≠ wind p
      rw [w]; decide
    · change ∀ x : Pos, x = F ∨ x = J ∨ x = wind p
      rw [w]
      rintro (_|(_|_)) <;> decide
    · intro x
      rw [zero]
      change ess p x = 0
      simp [ess,shared,h]
    · intro prop yes
      rw [zero]
      exact yes

theorem nine : (sample p).goal .t09 ↔ p .t09 := by
  change (role p J ∧ ¬ work p (ess p J)) ↔ _
  rw [child]
  constructor
  · rintro ⟨b,no⟩
    exact Classical.byContradiction fun n => no (Or.inr (Or.inr (Or.inr ⟨b,n,rfl⟩)))
  · intro h
    refine ⟨Or.inr h,?_⟩
    by_cases k : shared p <;> simp [work,ess,k,J,F,h]

theorem ten : (sample p).goal .t10 ↔ p .t10 := by
  constructor
  · intro h
    have r := h 4 (Or.inr (Or.inr (Or.inl rfl)))
    exact (r.resolve_left (by decide : (4 : Nat) ≠ 1)).resolve_left (by decide : (4 : Nat) ≠ 2)
  · exact fun h _ _ => Or.inr (Or.inr h)

end
end Construct
end Canon.Free
