import Basis.Forum

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

open Sight (info image ground)
variable (w : Inquiry) (v : Venue)
abbrev Voice := Forum (info w).W Topic
abbrev Message := Forum (info w).W (Bethlehem.Claim (Sight.Person w))
def holding := ∀ i ∈ history v, look w i
def spoken := Seal.asserts w.d v (x w)
def offices := Bethlehem.actual w.a.h.christ w.a.r
abbrev dispute (f : Voice w) :=
  test f (image w) (spoken w v) (trueOf (named w) w.d)
abbrev charge (f : Message w) :=
  test f (ground w) (Sight.commissioned w) (offices w)

theorem fromAnswer (f : Voice w) (q : (info w).goal .t07)
    (a : holding w v) (b : ∀ k, dispute w v f k) : named w :=
  conclusion f _ _ _ q b .messiah (speech _ _ _ v a)

theorem fromSender (f : Message w) (q : (info w).goal .t03)
    (a : Seal.attestation w) (b : ∀ k, charge w f k) : named w :=
  conclusion f _ _ _ q.1 b (Sight.proposal w) a

theorem early (f : Message w) (q : (info w).goal .t03)
    (a : Sight.sent w) (b : ∀ k, charge w f k) : named w :=
  fromSender _ _ q (Sight.attested w a) b

theorem work (f : Message w) (d : Seal.Frame (Jordan.C w))
    (q : (info w).goal .t03) (a : holding w v)
    (u : ∀ i ∈ Deed.firstThirteen, Seal.test w d v i) (b : ∀ k, charge w f k) :
    named w := by
  apply fromSender w f q _ b
  exact Seal.message w d v (speech _ _ _ v a)
    (fun i m => u i ((by decide : Seal.act ⊆ Deed.firstThirteen) m))
    (fun i m => u i ((by decide : Seal.scope ⊆ Deed.firstThirteen) m))
    (u .fidelity (by decide))

theorem both (a : Screen.base (reg w)) :
    Previous.fragment (reg w) ∧
    (∀ f, holding w v → (∀ k, dispute w v f k) → named w) ∧
    (∀ f, Seal.attestation w → (∀ k, charge w f k) → named w) := by
  have g := Screen.all _ a
  exact ⟨g,fun f => fromAnswer w v f (g .t07 (by decide)),
    fun f => fromSender w f (g .t03 (by decide))⟩

theorem lengths :
    Screen.menu.length + (history v).length + rules.length + 1 = 96 ∧
    Screen.menu.length + Sight.ten.length + rules.length + 1 = 97 ∧
    Screen.menu.length + (history v).length + Deed.firstThirteen.length + rules.length + 1 = 109 := by
  cases v <;> exact ⟨rfl,rfl,rfl⟩

end Basis.Correction
