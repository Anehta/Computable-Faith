import Canon.Relations

/-! A single family of witnesses. The type P is arbitrary, including
infinite types. Apart from the fields listed below, all earlier selection
tests are satisfied. The flag allows one missing old clause (06,13,24).
No physical or historical claim is made by these records. -/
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

structure Roles where
  P : Type
  f : P
  j : P
  s : P
  bornFrom : P → Prop
  sentBy : P → Prop

def Roles.intact (x : Roles) :=
  x.bornFrom x.s ∧ x.sentBy x.s ∧ ∀ p, x.bornFrom p → x.sentBy p → p = x.s

variable (x : Roles) (skip : Option Item)

def stage : Data where
  E := Nat
  P := x.P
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
  father := x.f
  word := x.j
  jesus := x.j
  spirit := x.s
  helper := if skip = some .t24 then x.j else x.s
  essence := fun _ => 0
  before := fun _ _ => True
  real := fun _ _ => True
  positive := fun pred => pred 0
  address := fun _ => x.f
  see := fun _ w => w
  offer := fun _ _ _ => True
  image := fun _ w => w
  made := fun n => n ≠ 0
  visible := fun n => n = 1
  through := fun _ _ => True
  begotten := fun p => p = x.j
  present := fun _ _ => True
  prior := fun _ => skip ≠ some .t06
  gloryBefore := fun _ _ _ => True
  people := fun _ => True
  goalLife := fun _ _ => True
  goalRaise := fun _ _ => True
  need := fun _ => 0
  authorized := fun p _ => p = some x.j
  able := fun _ _ => True
  human := fun _ => True
  divine := fun _ => True
  mary := ()
  mother := fun _ => ()
  named := fun _ => some x.j
  source := fun _ => x.s
  beforeUnion := fun _ => True
  virgin := fun _ _ => True
  conceived := ()
  delivered := ()
  deity := true
  humanity := false
  eternal := fun n => n = true ∧ skip ≠ some .t13
  bears := fun _ _ _ => True
  start := 0
  who := fun _ => some x.j
  tick := id
  order := 0
  cross := 1
  expiry := 2
  grave := 3
  pilate := fun _ => True
  crucified := fun _ => True
  deadAt := fun _ => True
  buried := fun _ => True
  forSins := fun _ => True
  heals := fun _ _ => True
  included := fun _ => True
  livesAs := fun _ n t => n = true ∨ 2 ≤ t
  died := 0
  event := True
  ascends := fun _ _ => True
  seat := fun _ _ => True
  appears := fun _ _ => True
  throne := fun _ => some x.j
  ascent := 3
  coming := 4
  judges := fun p _ => p = x.j
  dead := fun i => i = false
  live := fun i => i = true
  lord := fun _ => True
  dwells := fun _ _ => True
  revives := fun _ _ _ => True
  origin := fun p q => p = x.f ∧ x.bornFrom q
  mission := fun p q => p = x.j ∧ x.sentBy q
  worship := fun _ => True
  glory := fun _ => True
  prophet := false
  firstWord := ()
  lastWord := ()
  moved := fun _ _ => True
  speaks := fun _ _ => True
  behind := fun _ _ => True
  member := fun _ => True
  body := fun _ => ()
  gift := id
  first := false
  sends := fun _ _ => True
  apostolic := fun _ => True
  setApart := fun _ => True
  membersSent := fun _ _ => True
  rite := fun _ => ()
  turns := fun _ => True
  forgiven := fun _ => True
  hears := fun _ => True
  emerges := fun _ => True
  raised := fun _ => True
  beginning := 5
  welcomed := fun _ => True
  home := fun _ _ => True
  tears := fun _ _ => False
  perishes := fun _ _ => False
  alive := fun _ _ => True

def account : Account :=
  ⟨stage x skip,⟨fun _ => True,fun _ => True,fun _ => True⟩,fun _ => False⟩

def scene : Scene :=
  ⟨account x skip,affirm _ True,published,universal _,universal _,fun _ => False⟩

theorem twentyFour (h : x.intact) (on : skip ≠ some .t24) : (stage x skip).goal .t24 := by
  exact ⟨if_neg on,⟨rfl,h.1⟩,⟨rfl,h.2.1⟩,x.s,⟨⟨rfl,h.1⟩,⟨rfl,h.2.1⟩⟩,
    fun p t => h.2.2 p t.1.2 t.2.2⟩

theorem twentyTwo (diff : x.j ≠ x.s) : (stage x skip).goal .t22 := by
  refine ⟨trivial,trivial,Ne.symm diff,?_⟩
  rintro ⟨_,_,e⟩
  exact diff ((e x.j trivial).trans (e x.s trivial).symm)

theorem allBut (h : x.intact) (t : Item) (on : skip ≠ some t)
    (other8 : t ≠ .t08) (other22 : t ≠ .t22) : (stage x skip).goal t := by
  cases t with
  | t01 => exact ⟨(0:Nat),⟨fun _ => trivial,fun _ => trivial,fun _ e => e,fun _ => rfl⟩,
      fun _ e => (e.2.2.2 x.f).symm⟩
  | t02 => exact ⟨fun _ => rfl,x.f,fun _ => rfl,fun _ e => (e false).symm⟩
  | t03 => exact ⟨fun p => ⟨p,fun _ => rfl⟩,fun _ _ _ => id⟩
  | t04 => exact ⟨fun _ a => ⟨trivial,Ne.symm a⟩,⟨(1:Nat),rfl,(by decide : 1 ≠ 0),trivial⟩,
      ⟨(2:Nat),(by decide : 2 ≠ 1),(by decide : 2 ≠ 0),trivial⟩⟩
  | t05 => exact ⟨rfl,rfl,fun _ => id⟩
  | t06 => exact ⟨fun _ => trivial,⟨false,on,trivial,trivial,trivial⟩,x.j,rfl,fun _ => id⟩
  | t07 => exact fun p => ⟨p,fun _ => rfl⟩
  | t08 | t22 => contradiction
  | t09 => exact ⟨rfl,fun e => e rfl⟩
  | t10 => exact fun _ _ => trivial
  | t11 => exact ⟨⟨false,trivial,trivial⟩,fun _ _ => ⟨trivial,trivial,rfl,trivial⟩⟩
  | t12 => exact ⟨rfl,trivial,trivial,rfl,rfl⟩
  | t13 =>
    refine ⟨⟨rfl,rfl,(Ne.symm Bool.false_ne_true),fun _ _ => ⟨?_,x.j,⟨rfl,trivial,trivial⟩,fun _ e => e.1⟩⟩,
      ⟨rfl,on⟩,fun e => Bool.false_ne_true e.1⟩
    intro n
    change True ↔ n = true ∨ n = false
    cases n <;> simp
  | t14 => exact ⟨fun _ => ⟨rfl,trivial⟩,fun _ e => (e 0).1,trivial,trivial⟩
  | t15 =>
    have p : (stage x skip).Story x.j :=
      ⟨⟨trivial,rfl⟩,⟨trivial,rfl⟩,⟨trivial,rfl⟩,trivial,rfl⟩
    exact ⟨p,⟨x.j,p,fun _ v => (Option.some.inj v.1.2).symm⟩,
      (by decide : 0 < 2),(by decide : 1 < 3),(by decide : 0 < 3),
      fun v => v.elim Bool.false_ne_true (by decide : ¬(2 ≤ 0))⟩
  | t16 => exact ⟨x.j,rfl,rfl,trivial,trivial,rfl,⟨false,trivial⟩,fun _ _ => trivial⟩
  | t17 =>
    have e : (stage x skip).Earliest 2 :=
      ⟨(by decide : 0 < 2),Or.inr (Nat.le_refl _),fun _ _ v => v.resolve_left Bool.false_ne_true⟩
    exact ⟨trivial,e,2,e,fun _ q => Nat.le_antisymm
      (q.2.2 2 e.1 e.2.1) (e.2.2 _ q.1 q.2.1)⟩
  | t18 => exact ⟨⟨Or.inl rfl,fun v => v.elim Bool.false_ne_true (by decide : ¬(2 ≤ 0))⟩,
      fun _ v => ⟨trivial,Or.inr v⟩⟩
  | t19 => exact ⟨trivial,trivial,rfl,trivial⟩
  | t20 => exact ⟨fun _ => rfl,false,true,Bool.false_ne_true,rfl,rfl,rfl,rfl⟩
  | t21 => exact fun _ _ => rfl
  | t23 => exact ⟨⟨false,trivial⟩,fun _ _ => trivial⟩
  | t24 => exact twentyFour x skip h on
  | t25 => exact ⟨⟨trivial,trivial⟩,⟨trivial,trivial⟩,trivial,trivial⟩
  | t26 => exact ⟨trivial,trivial,trivial,trivial⟩
  | t27 => exact ⟨⟨(),fun _ _ => rfl,fun _ _ => @Subsingleton.elim Unit _ _ _⟩,
      false,true,Bool.false_ne_true,trivial,trivial,rfl,Bool.false_ne_true⟩
  | t28 => exact ⟨fun i _ => ⟨trivial,i,trivial,.stay⟩,fun _ => ⟨false,trivial,trivial,rfl⟩⟩
  | t29 => exact ⟨⟨(),fun _ _ => rfl,fun _ _ => @Subsingleton.elim Unit _ _ _⟩,
      fun _ _ _ => trivial,false,trivial,trivial,trivial⟩
  | t30 => exact ⟨⟨false,rfl,trivial⟩,fun _ _ => ⟨trivial,trivial,trivial⟩⟩
  | t31 => exact ⟨(by decide : 4 ≤ 5),fun _ _ _ _ => ⟨trivial,trivial,id,id⟩,false,fun _ _ => trivial⟩

end Canon.Persons
