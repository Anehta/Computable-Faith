import Basis.Uniform
import Basis.Chain

/-! A failure test outside the two word samples. These verses do
not feed into the recognition proof. The feature comparison is an
explicit reading, never a label assigned by string containment. -/
namespace Basis.Rivals
open Letters Criteria Pair Portfolio
set_option maxHeartbeats 7000000
set_option maxRecDepth 6500

def forecast := "你要生一个儿子，他必作太平的人；我必使他安静，不被四围的仇敌扰乱。他的名要叫所罗门。他在位的日子，我必使以色列人平安康泰。" -- 1CH 22:9
def promise := "他必为我的名建造殿宇。他要作我的子；我要作他的父。他作以色列王；我必坚定他的国位，直到永远。』" -- 1CH 22:10
def choose := "耶和华赐我许多儿子，在我儿子中拣选所罗门坐耶和华的国位，治理以色列人。" -- 1CH 28:5
def condition := "他若恒久遵行我的诫命典章如今日一样，我就必坚定他的国位，直到永远。』" -- 1CH 28:7
def oil := "他们奉耶和华的命再膏大卫的儿子所罗门作王，又膏撒督作祭司。" -- 1CH 29:22
def throne := "于是所罗门坐在耶和华所赐的位上，接续他父亲大卫作王，万事亨通；以色列众人也都听从他。" -- 1CH 29:23
def father := "所罗门坐他父亲大卫的位，他的国甚是坚固。" -- 1KI 2:12
def purpose := "耶和华—你的　神是应当称颂的！他喜悦你，使你坐以色列的国位；因为他永远爱以色列，所以立你作王，使你秉公行义。」" -- 1KI 10:9
def wrong := "所罗门行耶和华眼中看为恶的事，不效法他父亲大卫专心顺从耶和华。" -- 1KI 11:6
def span := "所罗门在耶路撒冷作以色列众人的王共四十年。" -- 1KI 11:42
def succeeded := "所罗门与他列祖同睡，葬在他父亲大卫的城里。他儿子罗波安接续他作王。" -- 1KI 11:43
def cyrus := "我—耶和华所膏的塞鲁士； 我搀扶他的右手， 使列国降伏在他面前。 我也要放松列王的腰带， 使城门在他面前敞开， 不得关闭。 我对他如此说：" -- ISA 45:1

theorem public :
    has forecast "他的名要叫所罗门" = true ∧
    has promise "他作以色列王我必坚定他的国位直到永远" = true ∧
    has choose "拣选所罗门" = true ∧ has condition "他若恒久遵行" = true ∧
    has oil "膏大卫的儿子所罗门作王" = true ∧
    has throne "接续他父亲大卫作王" = true ∧ has father "所罗门坐他父亲大卫的位" = true :=
  by decide

theorem limits :
    has purpose "使你秉公行义" = true ∧ has wrong "所罗门行耶和华眼中看为恶的事" = true ∧
    has span "共四十年" = true ∧ has succeeded "他儿子罗波安接续他作王" = true ∧
    has cyrus "耶和华所膏的塞鲁士" = true := by decide

def comparison (j s d t : Prop) : Profile Mark
  | .expected | .royal | .david | .overIsrael | .granted | .enduring => True
  | .just => j
  | .spirit => s
  | .dynasty => d
  | .staff => t
  | _ => False

theorem diagnose (j s d t) :
    sure (comparison j s d t) ↔ j ∧ (s ∨ (d ∧ t)) := by
  rw [Portfolio.test]
  constructor
  · exact fun k => ⟨k.1 .just (by unfold concord; decide),k.2⟩
  · rintro ⟨g,u⟩
    refine ⟨?_,u⟩
    intro i h
    cases i <;> first | exact g | trivial | revert h; unfold concord; decide

theorem extension (v : Profile Mark)
    (p : below (comparison False False False False) v) :
    sure v ↔ v .just ∧ (v .spirit ∨ (v .dynasty ∧ v .staff)) := by
  rw [Portfolio.test]
  constructor
  · exact fun h => ⟨h.1 .just (by unfold concord; decide),h.2⟩
  · rintro ⟨j,b⟩
    refine ⟨?_,b⟩
    intro i m
    cases i <;> first | exact j | exact p _ trivial | exfalso; revert m; unfold concord; decide

theorem six :
    ¬sure (comparison True False False False) ∧
    sure (comparison True True False False) ∧
    sure (comparison True False True True) := by
  rw [diagnose,diagnose,diagnose]
  decide

theorem not_a_negative :
    ¬sure (comparison False False False False) ∧
    ∃ w, good w ∧ Grounds.qualifies w (comparison False False False False) := by
  refine ⟨fun h => ((diagnose _ _ _ _).mp h).1,fun u => u .royal,?_,?_⟩
  · exact ⟨by unfold psalms; decide,by unfold qumran; decide,fun _ _ _ v => v⟩
  · exact ⟨_,trivial,fun _ h => h⟩

/-- A documented handover blocks continuity from a specified start
but by itself says nothing about an eventual return. -/
theorem stopped {X : Type} (seat : Nat → Option X) (x y : X) (a b : Nat)
    (order : a ≤ b) (m : seat b = some y) (ne : x ≠ y) :
    ¬ ∀ t, a ≤ t → seat t = some x :=
  fun always => ne (Option.some.inj ((always _ order).symm.trans m))

open Classical in
noncomputable def history (r : Prop) (n : Nat) : Option Bool :=
  if n < 40 then some true else if n = 40 then some false else if r then some true else none

theorem later_free (r) :
    (∀ t < 40, history r t = some true) ∧ history r 40 = some false ∧
    (Warrant.tenure (history r) true ↔ r) := by
  refine ⟨fun _ h => if_pos h,by simp [history],?_,fun h =>
    ⟨41,fun t l => by simp [history,show ¬t<40 by omega,show t≠40 by omega,h]⟩⟩
  rintro ⟨n,h⟩
  apply Classical.byContradiction
  intro no
  have g := h (n+41) (by omega)
  simp [history,show ¬n+41<40 by omega,show n+41≠40 by omega,no] at g

end Basis.Rivals
