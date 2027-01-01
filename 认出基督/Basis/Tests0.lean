import Basis.Terms
import Basis.Variant

namespace Basis.Test
open Logos Variant
set_option maxHeartbeats 1000000

def reaction0 (b : Bits) : Block0 → Prop
  | .via => True
  | .jointWork => True
  | .selfBan => True
  | .meet => b .t01 = true
  | .bare => True
  | .inhabitedWorld => True
  | .groundReal => True
  | .goodExample => True
  | .upGood => True

theorem check0 (b : Bits) (also : Prop) (k : Block0) :
    law0 (model b also) k ↔ reaction0 b k := by
  cases k with
  | via =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | jointWork =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | selfBan =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | meet =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    constructor
    · intro h
      obtain ⟨_,⟨_,g⟩,_⟩ := h 0 0
      exact g.resolve_left (fun n => n rfl)
    · exact fun t _ _ => ⟨0,⟨rfl,.inr t⟩,rfl,.inr t⟩
  | bare =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | inhabitedWorld =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | groundReal =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | goodExample =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ g => ⟨0,g⟩
  | upGood =>
    simp [law0,reaction0,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    rintro g h _ _ rfl _ _
    exact h

def reaction1 (b : Bits) : Block1 → Prop
  | .earlier => True
  | .ourFather => True
  | .sameAddress => b .t02 = true
  | .separate => True
  | .informed => b .t03 = true
  | .resource => True

theorem check1 (b : Bits) (also : Prop) (k : Block1) :
    law1 (model b also) k ↔ reaction1 b k := by
  cases k with
  | earlier =>
    simp [law1,reaction1,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intro i ne
    exact ⟨none,⟨rfl,ne⟩,by simp [ne]⟩
  | ourFather =>
    simp [law1,reaction1,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | sameAddress =>
    simp [law1,reaction1,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    constructor
    · intro h
      have eq := h _ (some false) rfl (by decide)
      cases k : b .t02 <;> simp_all
    · intro ok
      simp [ok]
  | separate =>
    simp [law1,reaction1,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨1,fun no => (Nat.one_ne_zero no).elim⟩
  | informed =>
    simp [law1,reaction1,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    constructor
    · intro h
      cases t : b .t03 with
      | false => exact (Nat.one_ne_zero (h 0 1 rfl (.inl Nat.one_ne_zero) rfl t).1).elim
      | true => rfl
    · intro t
      simp [t]
  | resource =>
    simp [law1,reaction1,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ _ e _ _ => e

def reaction2 (b : Bits) : Block2 → Prop
  | .seen => True
  | .unseen => True
  | .namesake => True
  | .sameChild => True
  | .son => True
  | .onlySon => True
  | .formerGlory => b .t06 = true
  | .presence => True
  | .icon => (b .t03 = true → b .t07 = true)

theorem check2 (b : Bits) (also : Prop) (k : Block2) :
    law2 (model b also) k ↔ reaction2 b k := by
  cases k with
  | seen =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | unseen =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨2,by decide,by decide⟩
  | namesake =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | sameChild =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | son =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | onlySon =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | formerGlory =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | presence =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | icon =>
    simp [law2,reaction2,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    cases b .t03 <;> cases b .t07 <;> decide

def reaction3 (b : Bits) : Block3 → Prop
  | .notBorn => True
  | .notOwnSource => True
  | .notOwnSender => True
  | .relations => b .t24 = true
  | .given => True
  | .lifeGoal => True
  | .raiseGoal => b .t11 = true

theorem check3 (b : Bits) (also : Prop) (k : Block3) :
    law3 (model b also) k ↔ reaction3 b k := by
  cases k with
  | notBorn =>
    simp [law3,reaction3,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | notOwnSource =>
    simp [law3,reaction3,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | notOwnSender =>
    simp [law3,reaction3,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | relations =>
    simp [law3,reaction3,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    constructor
    · intro h
      exact (h (some true) (by decide) (by decide)).2
    · intro ok
      rintro (_|(_|_)) <;> simp [ok]
  | given =>
    simp [law3,reaction3,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | lifeGoal =>
    simp [law3,reaction3,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | raiseGoal =>
    simp [law3,reaction3,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]

end Basis.Test
