import Basis.Ground
import Basis.Community
import Basis.Mediator
import Basis.Future

namespace Basis
open Canon.Free

set_option maxHeartbeats 3000000
set_option maxRecDepth 4096

def number0 : Block0 → Nat
  | .via => 0
  | .jointWork => 1
  | .selfBan => 2
  | .meet => 3
  | .bare => 4
  | .inhabitedWorld => 5
  | .groundReal => 6
  | .goodExample => 7
  | .upGood => 8

def number1 : Block1 → Nat
  | .earlier => 9
  | .ourFather => 10
  | .sameAddress => 11
  | .separate => 12
  | .informed => 13
  | .resource => 14

def number2 : Block2 → Nat
  | .seen => 15
  | .unseen => 16
  | .namesake => 17
  | .sameChild => 18
  | .son => 19
  | .onlySon => 20
  | .formerGlory => 21
  | .presence => 22
  | .icon => 23

def number3 : Block3 → Nat
  | .notBorn => 24
  | .notOwnSource => 25
  | .notOwnSender => 26
  | .relations => 27
  | .given => 28
  | .lifeGoal => 29
  | .raiseGoal => 30

def number4 : Block4 → Nat
  | .mother => 31
  | .virgin => 32
  | .early => 33
  | .agency => 34
  | .childWord => 35
  | .ever => 36
  | .begins => 37
  | .divineBearer => 38
  | .assumes => 39
  | .twoKinds => 40

def number5 : Block5 → Nat
  | .supply => 41
  | .down => 42
  | .license => 43
  | .embodied => 44
  | .sonAlone => 45
  | .finiteAgent => 46
  | .divinity => 47

def number6 : Block6 → Nat
  | .governor => 48
  | .crucifixion => 49
  | .death => 50
  | .grave => 51
  | .prisoner => 52
  | .toCross => 53
  | .toDeath => 54
  | .toBurial => 55
  | .sameVictim => 56
  | .later => 57
  | .deathIndex => 58
  | .trulyDead => 59

def number7 : Block7 → Nat
  | .atoning => 60
  | .covered => 61
  | .benefit => 62
  | .report => 63
  | .bodily => 64
  | .restDay => 65
  | .resurrection => 66
  | .alreadyBorn => 67
  | .divineLife => 68
  | .permanent => 69

def number8 : Block8 → Nat
  | .ascentRecord => 70
  | .honor => 71
  | .installation => 72
  | .returnPledge => 73
  | .living => 74
  | .exclusive => 75
  | .everyone => 76
  | .arrive => 77
  | .jurisdiction => 78
  | .afterThird => 79
  | .succession => 80

def number9 : Block9 → Nat
  | .lordName => 81
  | .guest => 82
  | .renew => 83
  | .sourceHelp => 84
  | .sourceSpirit => 85
  | .justOne => 86
  | .sendHelp => 87
  | .revere => 88
  | .praise => 89

def number10 : Block10 → Nat
  | .utter => 90
  | .inspire => 91
  | .sourceText => 92
  | .chainText => 93
  | .keepText => 94

def number11 : Block11 → Nat
  | .parentMember => 95
  | .keepBody => 96
  | .different => 97
  | .apostle => 98
  | .dedicated => 99
  | .carry => 100
  | .firstField => 101
  | .connected => 102
  | .continueMission => 103
  | .oneRite => 104
  | .penitent => 105
  | .forgive => 106

def number12 : Block12 → Nat
  | .deadWitness => 107
  | .hearAll => 108
  | .answer => 109
  | .emergence => 110
  | .afterComing => 111
  | .received => 112
  | .entry => 113
  | .noExile => 114
  | .inhabit => 115
  | .noTears => 116
  | .noDeath => 117

def number : Key → Nat
  | .g0 k => number0 k
  | .g1 k => number1 k
  | .g2 k => number2 k
  | .g3 k => number3 k
  | .g4 k => number4 k
  | .g5 k => number5 k
  | .g6 k => number6 k
  | .g7 k => number7 k
  | .g8 k => number8 k
  | .g9 k => number9 k
  | .g10 k => number10 k
  | .g11 k => number11 k
  | .g12 k => number12 k

theorem reset : keys.map number = List.range 118 := by rfl

theorem no_duplicates : keys.Nodup := by
  apply List.Pairwise.of_map (S := (· ≠ ·)) number (fun a b h eq => h (congrArg number eq))
  rw [reset]
  exact List.nodup_range 118

theorem everything (k : Key) : k ∈ keys := by
  cases k with
  | g0 u => cases u <;> decide
  | g1 u => cases u <;> decide
  | g2 u => cases u <;> decide
  | g3 u => cases u <;> decide
  | g4 u => cases u <;> decide
  | g5 u => cases u <;> decide
  | g6 u => cases u <;> decide
  | g7 u => cases u <;> decide
  | g8 u => cases u <;> decide
  | g9 u => cases u <;> decide
  | g10 u => cases u <;> decide
  | g11 u => cases u <;> decide
  | g12 u => cases u <;> decide

theorem checklist (v : Setting) : Accept v keys ↔ Ready v :=
  ⟨fun f k => f _ (everything k),fun h k _ => h k⟩

theorem from_principles (v : Setting) (h : Ready v) : v.a.Full := by
  have h01 := Derive.p01 v (h .via) (h .jointWork) (h .selfBan) (h .meet) (h .bare) (h .inhabitedWorld) (h .groundReal) (h .goodExample) (h .upGood)
  have h02 := Derive.p02 v (h .earlier) (h .ourFather) (h .sameAddress)
  have h03 := Derive.p03 v h01 (h .separate) (h .informed) (h .resource)
  have h24 := Derive.p24 v (h .sourceHelp) (h .sourceSpirit) (h .justOne) (h .sendHelp)
  have h12 := Derive.p12 v h24 (h .sameChild) (h .mother) (h .virgin) (h .early) (h .agency) (h .childWord)
  have h05 := Derive.p05 v h12 (h .sameChild) (h .namesake) (h .son) (h .onlySon)
  have h04 := Derive.p04 v h01 h05 (h .via) (h .selfBan) (h .seen) (h .unseen)
  have h06 := Derive.p06 v h01 h05 (h .formerGlory) (h .presence)
  have h07 := Derive.p07 v h01 h03 h05 (h .icon)
  have h08 := Derive.p08 v h01 h05 h24 (h .notBorn) (h .notOwnSource) (h .notOwnSender) (h .relations) (h .justOne)
  have h09 := Derive.p09 v h04 h05 h01
  have h10 := Derive.p10 v h05 (h .via)
  have h13 := Derive.p13 v h05 (h .ever) (h .begins) (h .divineBearer) (h .assumes) (h .twoKinds)
  have h14 := Derive.p14 v h05 h13 (h .supply) (h .down) (h .license) (h .embodied) (h .sonAlone) (h .finiteAgent) (h .divinity)
  have h27 := Derive.p27 v (h .earlier) (h .parentMember) (h .keepBody) (h .different)
  have h28 := Derive.p28 v h27 (h .earlier) (h .parentMember) (h .apostle) (h .dedicated) (h .carry) (h .firstField) (h .connected) (h .continueMission)
  have h29 := Derive.p29 v h27 (h .oneRite) (h .penitent) (h .forgive)
  have h11 := Derive.p11 v h05 h14 h29 (h .given) (h .lifeGoal) (h .raiseGoal)
  have h15 := Derive.p15 v h05 (h .governor) (h .crucifixion) (h .death) (h .grave) (h .prisoner) (h .toCross) (h .toDeath) (h .toBurial) (h .sameVictim) (h .later) (h .deathIndex) (h .trulyDead)
  have h16 := Derive.p16 v h05 h11 h14 h15 (h .atoning) (h .covered) (h .benefit)
  have h17 := Derive.p17 v (h .report) (h .bodily) (h .restDay) (h .resurrection)
  have h18 := Derive.p18 v h05 h13 h15 h17 (h .alreadyBorn) (h .divineLife) (h .permanent)
  have h19 := Derive.p19 v h05 (h .ascentRecord) (h .honor) (h .installation) (h .returnPledge)
  have h21 := Derive.p21 v h18 h19 (h .afterThird) (h .succession)
  have h30 := Derive.p30 v (h .deadWitness) (h .hearAll) (h .answer) (h .emergence)
  have h20 := Derive.p20 v h21 h30 (h .living) (h .exclusive) (h .everyone) (h .arrive) (h .jurisdiction)
  have h25 := Derive.p25 v h05 h10 (h .jointWork) (h .selfBan) (h .revere) (h .praise)
  have h22 := Derive.p22 v h08 h24 h25 (h .lordName)
  have h23 := Derive.p23 v h11 h17 (h .guest) (h .renew)
  have h26 := Derive.p26 v h24 (h .utter) (h .inspire) (h .sourceText) (h .chainText) (h .keepText)
  have h31 := Derive.p31 v (h .afterComing) (h .received) (h .entry) (h .noExile) (h .inhabit) (h .noTears) (h .noDeath)
  intro t
  cases t with
  | t01 => exact h01
  | t02 => exact h02
  | t03 => exact h03
  | t24 => exact h24
  | t12 => exact h12
  | t05 => exact h05
  | t04 => exact h04
  | t06 => exact h06
  | t07 => exact h07
  | t08 => exact h08
  | t09 => exact h09
  | t10 => exact h10
  | t13 => exact h13
  | t14 => exact h14
  | t27 => exact h27
  | t28 => exact h28
  | t29 => exact h29
  | t11 => exact h11
  | t15 => exact h15
  | t16 => exact h16
  | t17 => exact h17
  | t18 => exact h18
  | t19 => exact h19
  | t21 => exact h21
  | t30 => exact h30
  | t20 => exact h20
  | t25 => exact h25
  | t22 => exact h22
  | t23 => exact h23
  | t26 => exact h26
  | t31 => exact h31

theorem formerly_required (v : Setting) (h : Ready v) : ∀ i ∈ old, v.a.goal i :=
  fun i _ => from_principles v h i

end Basis
