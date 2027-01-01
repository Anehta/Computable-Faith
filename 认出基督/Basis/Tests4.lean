import Basis.Terms
import Basis.Variant

namespace Basis.Test
open Logos Variant
set_option maxHeartbeats 1000000

def reaction4 (b : Bits) : Block4 → Prop
  | .mother => True
  | .virgin => True
  | .early => b .t12 = true
  | .agency => True
  | .childWord => True
  | .ever => b .t13 = true
  | .begins => True
  | .divineBearer => True
  | .assumes => True
  | .twoKinds => True

theorem check4 (b : Bits) (also : Prop) (k : Block4) :
    law4 (model b also) k ↔ reaction4 b k := by
  cases k with
  | mother =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | virgin =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | early =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | agency =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | childWord =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | ever =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | begins =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | divineBearer =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | assumes =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | twoKinds =>
    simp [law4,reaction4,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]

def reaction5 (b : Bits) : Block5 → Prop
  | .supply => True
  | .down => True
  | .license => b .t14 = true
  | .embodied => True
  | .sonAlone => True
  | .finiteAgent => True
  | .divinity => True

theorem check5 (b : Bits) (also : Prop) (k : Block5) :
    law5 (model b also) k ↔ reaction5 b k := by
  cases k with
  | supply =>
    simp [law5,reaction5,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | down =>
    simp [law5,reaction5,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intro p i j le a h
    exact ⟨a,h.imp_right (fun less => Nat.lt_of_le_of_lt le less)⟩
  | license =>
    simp [law5,reaction5,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | embodied =>
    simp [law5,reaction5,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ => ⟨1,by decide⟩
  | sonAlone =>
    simp [law5,reaction5,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ _ e _ => e
  | finiteAgent =>
    simp [law5,reaction5,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact ⟨2,by decide⟩
  | divinity =>
    simp [law5,reaction5,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]

def reaction6 (b : Bits) : Block6 → Prop
  | .governor => b .t15 = true
  | .crucifixion => True
  | .death => True
  | .grave => True
  | .prisoner => True
  | .toCross => True
  | .toDeath => True
  | .toBurial => True
  | .sameVictim => True
  | .later => True
  | .deathIndex => True
  | .trulyDead => True

theorem check6 (b : Bits) (also : Prop) (k : Block6) :
    law6 (model b also) k ↔ reaction6 b k := by
  cases k with
  | governor =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | crucifixion =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | death =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | grave =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | prisoner =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | toCross =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | toDeath =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | toBurial =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | sameVictim =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intro x lo hi
    simp [lo,hi,show x ≤ 4 by omega]
  | later =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | deathIndex =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | trulyDead =>
    simp [law6,reaction6,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intros
    omega

def reaction7 (b : Bits) : Block7 → Prop
  | .atoning => b .t16 = true
  | .covered => True
  | .benefit => True
  | .report => True
  | .bodily => True
  | .restDay => True
  | .resurrection => True
  | .alreadyBorn => True
  | .divineLife => True
  | .permanent => True

theorem check7 (b : Bits) (also : Prop) (k : Block7) :
    law7 (model b also) k ↔ reaction7 b k := by
  cases k with
  | atoning =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | covered =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | benefit =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    exact fun _ _ _ _ e j => ⟨j,e⟩
  | report =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | bodily =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | restDay =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | resurrection =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | alreadyBorn =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | divineLife =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
  | permanent =>
    simp [law7,reaction7,model,scene,dim,Canon.Free.Data.Repairs,Canon.Free.Data.third,Canon.Free.Data.lives,Canon.Free.Data.root,F,S,J,i0,i1,i2]
    intros
    omega

end Basis.Test
