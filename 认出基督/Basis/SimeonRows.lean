import Basis.Simeon
namespace Basis.Simeon
open LastDay Named
open Appointment (Fact seven nine tests)
set_option maxHeartbeats 5700000
set_option maxRecDepth 6400

noncomputable section
open Classical
variable (z : Query → Prop) (q : Prop)

def admissible := ¬z .death → z .assurance
def marks : Fact → Prop := fun j => z (key j)
def code (h : Hearing) : HearingRecord :=
  ⟨h,if z .death then some 2 else none,fun _ t => z .assurance ∧ t = 1⟩

theorem dies_code (h : Hearing) : dies (code z h) ↔ z .death := by
  by_cases t : z .death <;> simp [dies,code,t]

theorem assurance_code (h : Hearing) (m : admissible z)
    (u : z .death → z .assurance → ∃ x, h.christ x) :
    assurance (code z h) ↔ z .assurance := by
  constructor
  · intro g
    by_cases e : z .death
    · obtain ⟨_,_,_,a,_⟩ := g 2 (by simp [code,e])
      exact a.1
    · exact m e
  · intro g d p
    have t := (dies_code z h).mp ⟨d,p⟩
    obtain ⟨x,a⟩ := u t g
    have e : 2 = d := Option.some.inj (by simpa [code,t] using p)
    subst d
    exact ⟨x,1,by decide,⟨g,rfl⟩,a⟩

theorem cast (e : (∀ i, z i) → q) : (∀ i, marks z i) → q := by
  intro g
  apply e
  intro i
  have h := g (index i)
  cases i <;> exact h

abbrev model := code z (Appointment.trial (marks z) q).hearing

theorem response (m : admissible z) (h : (∀ i, z i) → q) : answers (model z q) = z := by
  have w := Appointment.response _ _ (cast z q h)
  have seen (i) := congrFun w (index i)
  funext i
  cases i with
  | death => exact propext (dies_code z _)
  | assurance =>
    apply propext
    apply assurance_code z _ m
    intro d a
    apply (Appointment.someName _ _).mpr
    intro c k l
    apply cast z q h
    intro j
    cases j with
    | king => exact k
    | later => exact l
    | promise => exact a
    | trueToWord => exact d
    | _ => exact c _ (by decide)
  | rise => exact seen .rise
  | alive => exact seen .alive
  | remains => exact seen .remains
  | honor => exact seen .honor
  | enter => exact seen .enter
  | retain => exact seen .retain
  | david => exact seen .david
  | king => exact seen .king
  | later => exact seen .later

theorem spectrum :
    (∃ w, answers w = z ∧ (goal w ↔ q)) ↔ admissible z ∧ ((∀ i, z i) → q) := by
  constructor
  · rintro ⟨w,rfl,g⟩
    exact ⟨vacant w,fun a => g.mp (all w a).1⟩
  · rintro ⟨a,b⟩
    exact ⟨_,response z q a b,Appointment.positive _ _⟩

theorem duo (m : admissible z) (n : ¬∀ i, z i) :
    ∃ a b, answers a = z ∧ answers b = z ∧ goal a ∧ ¬goal b := by
  obtain ⟨a,g,k⟩ := (spectrum z True).mpr ⟨m,fun _ => trivial⟩
  obtain ⟨b,u,v⟩ := (spectrum z False).mpr ⟨m,n⟩
  exact ⟨a,b,g,u,k.mpr trivial,v.mp⟩

theorem alias_table (b : (Query → Prop) → Prop) :
    (∃ p : (Query → Prop) → Prop, ∀ w, b (answers w) → (p (answers w) ↔ goal w)) ↔
      ∀ x, admissible x → b x → ∀ i, x i := by
  constructor
  · rintro ⟨p,g⟩ x m k
    apply Classical.byContradiction
    intro n
    obtain ⟨a,d,h,e,j,u⟩ := duo _ m n
    have y := g a (h.symm ▸ k)
    have l := g d (e.symm ▸ k)
    rw [h] at y
    rw [e] at l
    exact u (l.mp (y.mpr j))
  · intro b1
    exact ⟨fun _ => True,fun w k => ⟨fun _ => (all w (b1 _ (vacant w) k)).1,fun _ => trivial⟩⟩

end
end Basis.Simeon
