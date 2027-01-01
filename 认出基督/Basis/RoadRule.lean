import Basis.RoadPrice
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400


/- Any additional hypothesis about the two roles and the title,
uniform in the name. It can have arbitrarily many internal parameters. -/
variable {X A : Type} (s f : X → A → Prop) (c : X → Prop)
def standard := ∀ y m, s y m → f y m → c y

def reads (p : Prop) := ∀ (who subject : X) (day : A) (pour flames : X → Prop),
    p → subject = who → pour subject → flames subject →
    (∀ i, pour i → s i day) → (∀ i, pour i → flames i → f i day) → c who

theorem weakest (p : Prop) : reads s f c p ↔ (p → standard s f c) := by
  constructor
  · intro h a y m b d
    exact h y y m (· = y) (· = y) a rfl rfl rfl
      (by rintro _ rfl; exact b) (by rintro _ rfl _; exact d)
  intro h y z m u v a e b d r t
  subst z
  exact h a _ m (r _ b) (t _ b d)

variable (d : File X)
theorem licenseTest : license d c ↔ standard d.spirit d.fire c :=
  ⟨fun h y a u v => h _ ⟨a,u,v⟩,by rintro h y ⟨a,u,v⟩; exact h _ _ u v⟩

theorem hiddenTask :
    (∃ task : X → Prop, (∀ y, jointly d y → task y) ∧ (∀ y, task y → c y)) ↔
    license d c :=
  ⟨fun ⟨_,a,b⟩ y j => b _ (a y j),fun h => ⟨c,h,fun _ t => t⟩⟩

theorem accidental (y) (g : jointly d y) (h : ∀ i, i ≠ y → jointly d i → c i) :
    license d c ↔ c y := by
  refine ⟨fun a => a y g,fun b i m => ?_⟩
  by_cases e : i = y
  · exact e.symm ▸ b
  exact h _ e m

theorem sole (y) (g : ∀ i, jointly d i ↔ i = y) : license d c ↔ c y :=
  accidental c d y ((g y).mpr rfl) (fun i e j => (e ((g i).mp j)).elim)

theorem transfer : broad d c → license d c := by
  rintro h y ⟨m,a,b⟩
  exact h y ⟨m,a⟩ ⟨m,b⟩

theorem oneJob : (∃ r : File Unit, license r (fun _ => False) ∧
    ¬broad r (fun _ => False)) ∧
    (∃ r : File Bool, jointly r true ∧ (∀ i, jointly r i) ∧
      ¬license r (· = true)) := by
  let u : File Unit := ⟨(),(),(),(),fun _ => True,fun _ => True,fun _ => True,
    fun _ => True,fun _ => True,Bool,fun _ => true,fun _ b => b = true,fun _ b => b = false⟩
  let v : File Bool := ⟨true,true,true,true,fun _ => True,fun _ => True,fun _ => True,
    fun _ => True,fun _ => True,Unit,fun _ => (),fun _ _ => True,fun _ _ => True⟩
  have g (i) : jointly v i := ⟨(),trivial,trivial⟩
  refine ⟨⟨u,?_,fun h => h () ⟨true,rfl⟩ ⟨false,rfl⟩⟩,v,g true,g,?_⟩
  · rintro _ ⟨m,a,b⟩
    exact Bool.noConfusion (a.symm.trans b)
  intro h
  exact Bool.noConfusion (h false (g false))

end Basis.Jordan
