import Basis.Terms
import Basis.Variant

namespace Basis.Test
open Logos Variant
set_option maxHeartbeats 1000000

def reaction8 (b : Bits) : Block8 → Prop
  | .ascentRecord => True
  | .honor => True
  | .installation => True
  | .returnPledge => b .t19 = true
  | .living => True
  | .exclusive => True
  | .everyone => True
  | .arrive => True
  | .jurisdiction => (b .t21 = true → b .t20 = true)
  | .afterThird => True
  | .succession => b .t21 = true

theorem check8 (b : Bits) (also : Prop) (k : Block8) :
    law8 (model b also) k ↔ reaction8 b k := by
  cases k with
  | ascentRecord =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | honor =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | installation =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | returnPledge =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | living =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨none,by decide⟩
  | exclusive =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | everyone =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun x => or_comm.mp (Classical.em _)
  | arrive =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | jurisdiction =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨fun h t => h t none (.inl (by decide)),fun h t _ _ => h t⟩
  | afterThird =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | succession =>
    simp [law8,reaction8,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    constructor
    · intro h
      have e := h (some false) 6 (by decide) (.inl rfl) rfl rfl (by decide) (by decide)
      exact e.1.2.resolve_left (by decide)
    · intro h p t lo _ eq _ _ _
      exact ⟨⟨by omega,.inr h⟩,eq⟩

def reaction9 (b : Bits) : Block9 → Prop
  | .lordName => True
  | .guest => True
  | .renew => True
  | .sourceHelp => b .t24 = true
  | .sourceSpirit => b .t24 = true
  | .justOne => True
  | .sendHelp => True
  | .revere => True
  | .praise => b .t25 = true

theorem check9 (b : Bits) (also : Prop) (k : Block9) :
    law9 (model b also) k ↔ reaction9 b k := by
  cases k with
  | lordName =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | guest =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | renew =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | sourceHelp =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | sourceSpirit =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | justOne =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ _ e _ f _ => e.trans f.symm
  | sendHelp =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | revere =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | praise =>
    simp [law9,reaction9,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨fun f => (f (some true)).resolve_left (fun n => n rfl),fun t _ => .inr t⟩

def reaction10 (b : Bits) : Block10 → Prop
  | .utter => True
  | .inspire => b .t26 = true
  | .sourceText => True
  | .chainText => True
  | .keepText => True

theorem check10 (b : Bits) (also : Prop) (k : Block10) :
    law10 (model b also) k ↔ reaction10 b k := by
  cases k with
  | utter =>
    simp [law10,reaction10,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | inspire =>
    simp [law10,reaction10,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | sourceText =>
    simp [law10,reaction10,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intros
    simp_all
  | chainText =>
    simp [law10,reaction10,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact .step (.step .stay (show 1 ≤ 1 ∧ 2 = 1 + 1 ∧ 2 ≤ 3 by decide))
      (show 1 ≤ 2 ∧ 3 = 2 + 1 ∧ 3 ≤ 3 by decide)
  | keepText =>
    simp [law10,reaction10,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intro x y p _ _ le e _ _
    exact ⟨e,by omega,le⟩

def reaction11 (b : Bits) : Block11 → Prop
  | .parentMember => True
  | .keepBody => True
  | .different => b .t27 = true
  | .apostle => b .t28 = true
  | .dedicated => True
  | .carry => True
  | .firstField => True
  | .connected => True
  | .continueMission => True
  | .oneRite => True
  | .penitent => True
  | .forgive => b .t29 = true

theorem check11 (b : Bits) (also : Prop) (k : Block11) :
    law11 (model b also) k ↔ reaction11 b k := by
  cases k with
  | parentMember =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intros
    simp_all
  | keepBody =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intros
    simp_all
  | different =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨fun ⟨_,_,_,h⟩ => h,fun h => ⟨some false,by decide,rfl,h⟩⟩
  | apostle =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | dedicated =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | carry =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ _ _ _ h _ => h
  | firstField =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | connected =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨.stay,.step .stay ⟨rfl,rfl⟩⟩
  | continueMission =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | oneRite =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | penitent =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | forgive =>
    simp [law11,reaction11,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨fun h => (h none (by decide) rfl).2,fun t _ _ a => ⟨a,t⟩⟩

def reaction12 (b : Bits) : Block12 → Prop
  | .deadWitness => True
  | .hearAll => True
  | .answer => True
  | .emergence => b .t30 = true
  | .afterComing => True
  | .received => True
  | .entry => True
  | .noExile => True
  | .inhabit => True
  | .noTears => b .t31 = true
  | .noDeath => True

theorem check12 (b : Bits) (also : Prop) (k : Block12) :
    law12 (model b also) k ↔ reaction12 b k := by
  cases k with
  | deadWitness =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | hearAll =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | answer =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | emergence =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | afterComing =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | received =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | entry =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | noExile =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ _ _ h _ => ⟨h,by omega⟩
  | inhabit =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ _ h _ => .inl h
  | noTears =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨fun h => (h none 10 (by decide) rfl (by decide) rfl).2,fun t _ _ g _ _ _ => ⟨g,t⟩⟩
  | noDeath =>
    simp [law12,reaction12,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ _ h _ _ _ => h

end Basis.Test
