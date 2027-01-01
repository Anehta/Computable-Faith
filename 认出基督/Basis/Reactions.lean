import Basis.All
import Basis.Cube
import Basis.Tests0
import Basis.Tests4
import Basis.Tests8
import Basis.Price

namespace Basis.Test
open Canon.Free Variant

/-- Which of the 22 single field changes can this input detect? -/
def focus0 : Block0 → Option Item
  | .via => none
  | .jointWork => none
  | .selfBan => none
  | .meet => some .t01
  | .bare => none
  | .inhabitedWorld => none
  | .groundReal => none
  | .goodExample => none
  | .upGood => none

def focus1 : Block1 → Option Item
  | .earlier => none
  | .ourFather => none
  | .sameAddress => some .t02
  | .separate => none
  | .informed => some .t03
  | .resource => none

def focus2 : Block2 → Option Item
  | .seen => none
  | .unseen => none
  | .namesake => none
  | .sameChild => none
  | .son => none
  | .onlySon => none
  | .formerGlory => some .t06
  | .presence => none
  | .icon => some .t07

def focus3 : Block3 → Option Item
  | .notBorn => none
  | .notOwnSource => none
  | .notOwnSender => none
  | .relations => some .t24
  | .given => none
  | .lifeGoal => none
  | .raiseGoal => some .t11

def focus4 : Block4 → Option Item
  | .mother => none
  | .virgin => none
  | .early => some .t12
  | .agency => none
  | .childWord => none
  | .ever => some .t13
  | .begins => none
  | .divineBearer => none
  | .assumes => none
  | .twoKinds => none

def focus5 : Block5 → Option Item
  | .supply => none
  | .down => none
  | .license => some .t14
  | .embodied => none
  | .sonAlone => none
  | .finiteAgent => none
  | .divinity => none

def focus6 : Block6 → Option Item
  | .governor => some .t15
  | .crucifixion => none
  | .death => none
  | .grave => none
  | .prisoner => none
  | .toCross => none
  | .toDeath => none
  | .toBurial => none
  | .sameVictim => none
  | .later => none
  | .deathIndex => none
  | .trulyDead => none

def focus7 : Block7 → Option Item
  | .atoning => some .t16
  | .covered => none
  | .benefit => none
  | .report => none
  | .bodily => none
  | .restDay => none
  | .resurrection => none
  | .alreadyBorn => none
  | .divineLife => none
  | .permanent => none

def focus8 : Block8 → Option Item
  | .ascentRecord => none
  | .honor => none
  | .installation => none
  | .returnPledge => some .t19
  | .living => none
  | .exclusive => none
  | .everyone => none
  | .arrive => none
  | .jurisdiction => some .t20
  | .afterThird => none
  | .succession => some .t21

def focus9 : Block9 → Option Item
  | .lordName => none
  | .guest => none
  | .renew => none
  | .sourceHelp => some .t24
  | .sourceSpirit => some .t24
  | .justOne => none
  | .sendHelp => none
  | .revere => none
  | .praise => some .t25

def focus10 : Block10 → Option Item
  | .utter => none
  | .inspire => some .t26
  | .sourceText => none
  | .chainText => none
  | .keepText => none

def focus11 : Block11 → Option Item
  | .parentMember => none
  | .keepBody => none
  | .different => some .t27
  | .apostle => some .t28
  | .dedicated => none
  | .carry => none
  | .firstField => none
  | .connected => none
  | .continueMission => none
  | .oneRite => none
  | .penitent => none
  | .forgive => some .t29

def focus12 : Block12 → Option Item
  | .deadWitness => none
  | .hearAll => none
  | .answer => none
  | .emergence => some .t30
  | .afterComing => none
  | .received => none
  | .entry => none
  | .noExile => none
  | .inhabit => none
  | .noTears => some .t31
  | .noDeath => none

def focus : Key → Option Item
  | .g0 k => focus0 k
  | .g1 k => focus1 k
  | .g2 k => focus2 k
  | .g3 k => focus3 k
  | .g4 k => focus4 k
  | .g5 k => focus5 k
  | .g6 k => focus6 k
  | .g7 k => focus7 k
  | .g8 k => focus8 k
  | .g9 k => focus9 k
  | .g10 k => focus10 k
  | .g11 k => focus11 k
  | .g12 k => focus12 k

def gate (b : Bits) : Item → Prop
  | .t07 => b .t03 = true
  | .t20 => b .t21 = true
  | _ => True

def expected (b : Bits) : Option Item → Prop
  | none => True
  | some t => gate b t → b t = true

theorem prediction (b : Bits) (also : Prop) (key : Key) :
    asks (model b also) key ↔ expected b (focus key) := by
  cases key with
  | g0 k =>
    rw [asks,check0]
    cases k <;> simp [reaction0,focus,focus0,expected,gate]
  | g1 k =>
    rw [asks,check1]
    cases k <;> simp [reaction1,focus,focus1,expected,gate]
  | g2 k =>
    rw [asks,check2]
    cases k <;> simp [reaction2,focus,focus2,expected,gate]
  | g3 k =>
    rw [asks,check3]
    cases k <;> simp [reaction3,focus,focus3,expected,gate]
  | g4 k =>
    rw [asks,check4]
    cases k <;> simp [reaction4,focus,focus4,expected,gate]
  | g5 k =>
    rw [asks,check5]
    cases k <;> simp [reaction5,focus,focus5,expected,gate]
  | g6 k =>
    rw [asks,check6]
    cases k <;> simp [reaction6,focus,focus6,expected,gate]
  | g7 k =>
    rw [asks,check7]
    cases k <;> simp [reaction7,focus,focus7,expected,gate]
  | g8 k =>
    rw [asks,check8]
    cases k <;> simp [reaction8,focus,focus8,expected,gate]
  | g9 k =>
    rw [asks,check9]
    cases k <;> simp [reaction9,focus,focus9,expected,gate]
  | g10 k =>
    rw [asks,check10]
    cases k <;> simp [reaction10,focus,focus10,expected,gate]
  | g11 k =>
    rw [asks,check11]
    cases k <;> simp [reaction11,focus,focus11,expected,gate]
  | g12 k =>
    rw [asks,check12]
    cases k <;> simp [reaction12,focus,focus12,expected,gate]

theorem witness (also : Prop) : Ready (model bright also) := by
  intro key
  rw [prediction]
  cases focus key with
  | none => exact trivial
  | some _ => exact fun _ => rfl

theorem compatible :
    ∃ v, Ready v ∧ v.a.Full ∧
      (∃ x, ¬v.a.member x) ∧ (∃ i j, i ≠ j ∧ v.a.member i ∧ v.a.member j) ∧
      (∃ i, v.a.dead i) ∧ (∃ i, v.a.live i) ∧ ∃ i, ¬v.a.welcomed i :=
  ⟨good,witness False,from_principles _ (witness False),⟨i2,fun bad => bad rfl⟩,
    ⟨i0,i1,(by decide : i0 ≠ i1),(by decide : i0 ≠ i2),(by decide : i1 ≠ i2)⟩,
    ⟨i1,rfl⟩,⟨i0,(by decide : i0 ≠ i1)⟩,⟨i1,(by decide : i1 ≠ i0)⟩⟩

theorem awake (t : Item) : gate (darken t) t := by
  cases t <;> first | exact trivial | rfl

theorem tests (also : Prop) (k : Key) (t : Item) :
    asks (model (darken t) also) k ↔ focus k ≠ some t := by
  rw [prediction]
  cases focus k with
  | none => exact ⟨fun _ h => Option.noConfusion h,fun _ => trivial⟩
  | some u =>
    change (gate _ _ → _ = true) ↔ _
    constructor
    · intro good eq
      have e := Option.some.inj eq
      subst u
      have impossible := good (awake t)
      simp [darken] at impossible
    · intro ne _
      exact decide_eq_true (fun eq => ne (congrArg some eq))

def covers (xs : List Key) := ∀ i ∈ old, ∃ k ∈ xs, focus k = some i

theorem necessary (xs : List Key) (also : Prop)
    (ok : ∀ b, Accept (model b also) xs → (scene b also).Full) : covers xs := by
  intro i mem
  apply Classical.byContradiction
  intro miss
  have g := ok (darken i) (fun k m => (tests _ k i).mpr (fun e => miss ⟨k,m,e⟩))
  exact (cut also i mem _).mp (g i) rfl

theorem succeeds (xs : List Key) (also : Prop) (enough : covers xs)
    (b : Bits) (h : Accept (model b also) xs) : (scene b also).Full := by
  have key (i) (m : i ∈ old) : gate b i → b i = true := by
    obtain ⟨k,ok,e⟩ := enough i m
    have got := (prediction _ _ _).mp (h k ok)
    rwa [e] at got
  have alive (i) : gate b i := by
    cases i with
    | t07 => exact key .t03 (by decide) trivial
    | t20 => exact key .t21 (by decide) trivial
    | _ => exact trivial
  intro i
  by_cases m : i ∈ old
  · exact (cube _ _ _).mpr (.inr (key i m (alive i)))
  exact (cube _ _ _).mpr (.inl m)

theorem all_cases (xs : List Key) (also : Prop) :
    (∀ b, Accept (model b also) xs → (scene b also).Full) ↔ covers xs :=
  ⟨necessary xs also,succeeds xs also⟩

theorem limited (xs : List Key) (enough : covers xs) : 22 ≤ xs.length := by
  have sub : old.map some ⊆ xs.map focus := by
    intro t h
    obtain ⟨i,m,rfl⟩ := List.mem_map.mp h
    exact List.mem_map.mpr (enough i m)
  have distinct : (old.map some).Nodup := by
    apply List.pairwise_map.mpr
    simpa [List.Nodup] using split_list.1
  have size := Price.size distinct sub
  rw [List.length_map,List.length_map,split_list.2.2.1] at size
  exact size

theorem real_lower_bound (xs : List Key)
    (h : ∀ v, Accept v xs → v.a.Full) : 22 ≤ xs.length :=
  limited xs (necessary xs False (fun _ => h _))

end Basis.Test
