import Std
/- 《我们的形式化系统》独立复验本
适用 Lean 4.14.0。只需标准库。把本文件另存为 Guide.lean 后可运行 lean Guide.lean。
不需要下载数学库。文件不会访问网络或更改其他文件。

先看第 3 页的三行 example，再看第 10 页的 identityLoop。
前面的课堂例子是小题。后面七节直接取自第五册相应文件，省略原文件的 import。
为能单独运行，只另取第一册的 ExactlyOne 定义。每条前提都在定理的类型中。
本文件不包含经文、历史资料核对、旧 82 项体系及其接回证明。那些要用五册本地工程。
运行后请找末尾的命题和依赖输出。核对所接受的条件与结论，不能凭编译成功判定史实。

读类型时，∀ 表示对每一个，∃ 表示至少存在一个，→ 表示若前项成立则后项成立。
∧ 是两者都真，∨ 是至少有一项为真，¬ 是不成立，↔ 表示可以双向推导。
-/


set_option autoImplicit false
namespace Guide
/- 导读第 3 页。第 0 天是今天。站在甲的角度看，只有“甲在位”和“甲不在位”两种情况。 -/
example (king : Nat → Prop) (today : king 0)
    (keep : ∀ n, king n → king (n+1)) : king 1 :=
  keep 0 today

theorem everyDay (king : Nat → Prop) (today : king 0)
    (keep : ∀ n, king n → king (n+1)) : ∀ n, king n := by
  intro n
  induction n with
  | zero => exact today
  | succ k h => exact keep k h

/- 每一天只有一人，今天在位者明日仍然可以被替换。 -/
inductive Person where | first | second deriving DecidableEq
open Person
def stays (_ : Nat) := first
def changes (n : Nat) := if n = 0 then first else second

def onePerDay (ruler : Nat → Person) := ∀ n, ∃ p, ruler n = p ∧ ∀ q, ruler n = q → p = q
def samePerson (ruler : Nat → Person) := ∃ p, ∀ n, ruler n = p
theorem one (ruler : Nat → Person) : onePerDay ruler :=
  fun _ => ⟨_,rfl,fun _ h => h⟩
theorem twoRecords :
    onePerDay stays ∧ onePerDay changes ∧ stays 0 = changes 0 ∧ samePerson stays ∧ ¬ samePerson changes := by
  refine ⟨one stays,one changes,rfl,⟨first,fun _ => rfl⟩,?_⟩
  rintro ⟨_,h⟩
  exact (by decide : first ≠ second) ((h 0).trans (h 1).symm)

/- 第 4、5 页。最简单的记录只有一个对象。可以任意填写未被公理限制的项目。 -/
def follows {M : Type} (A Q : M → Prop) := ∀ m, A m → Q m
theorem counterexample {M : Type} {A Q : M → Prop} (m : M) (premise : A m) (fails : ¬Q m) :
    ¬follows A Q := fun proof => fails (proof m premise)

def somethingExists (_ : Bool) := ∃ _ : Unit, True
def extra (m : Bool) := m = true
theorem theOpenCell : ¬follows somethingExists extra ∧ ¬follows somethingExists (fun m => ¬extra m) :=
  ⟨counterexample false ⟨(),trivial⟩ (by decide : (false : Bool) ≠ true),
   counterexample true ⟨(),trivial⟩ (fun f => f rfl)⟩

/- 第 10 页。H3 说至少有一位基督审判全体。
这个简化例子只保留这一步的两个背景条件。没有预设基督就在其中。
完整工程另在 Basis.LabelAudit 与 Basis.Post 检查其他背景。 -/
section
variable {Person : Type} (jesus : Person) (judge christ : Person → Prop)

theorem identityLoop (doesJudge : judge jesus)
    (sole : ∀ x y, judge x → judge y → x = y) :
    (∃ p, christ p ∧ judge p) ↔ christ jesus := by
  constructor
  · rintro ⟨p,title,office⟩
    exact sole p jesus office doesJudge ▸ title
  · exact fun title => ⟨jesus,title,doesJudge⟩
end

/- 只给耶稣审判全体，若能有另一位审判者，H3 也不足以认出耶稣。
这里用 false 代表耶稣，true 代表另一位。 -/
theorem notUnique :
    ∃ j c : Bool → Prop, j false ∧ (∃ p, c p ∧ j p) ∧ ¬ c false :=
  ⟨fun _ => True,fun p => p = true,trivial,⟨true,rfl,trivial⟩,by decide⟩

/- 若只给审判者至多一位，没有存在保证，不能凭空推出基督。 -/
theorem noTitle :
    ∃ j c : Unit → Prop, j () ∧ (∀ x y, j x → j y → x = y) ∧ ¬ (∃ p, c p ∧ j p) :=
  ⟨fun _ => True,fun _ => False,trivial,fun _ _ _ _ => rfl,fun ⟨_,no,_⟩ => no⟩

end Guide

/- 第一册定义。恰有一项满足条件。 -/
namespace Logos

universe u v w

def ExactlyOne {X : Type u} (P : X → Prop) : Prop :=
  ∃ x, P x ∧ ∀ y, P y → y = x

end Logos

/- 第 12 至 14 页。世界、人物、日期、三个位格，和十二项条件。
原文件　认出基督/Basis/CommonHope.lean -/

/- A question about what must happen, without a reserved day of return.
Names, places and events may all fail to be as the reader expects. -/
namespace Basis.Hope

structure World where
  Person : Type
  Source : Type
  Human : Type
  father : Person
  son : Person
  spirit : Person
  essence : Person → Source
  mediates : Person → Prop
  given : Human → Prop
  dwells : Person → Human → Prop
  purpose : Source → Human → Prop
  deposit : Source → Human → Prop
  fulfilled : Source → Human → Nat → Prop
  mortality : Nat → Prop
  alive : Human → Nat → Prop
  here : Human → Nat → Prop
  face : Person → Human → Nat → Prop
  now : Nat

inductive Step where
  | oneSon | oneSpirit | entrusted | mediator | will | gift
  | faithful | death | life | home | meeting | pending
  deriving DecidableEq, Repr

def list : List Step := [.oneSon,.oneSpirit,.entrusted,.mediator,.will,.gift,
  .faithful,.death,.life,.pending,.home,.meeting]

theorem register : list.length = 12 ∧ list.Nodup ∧ ∀ i, i ∈ list := by
  refine ⟨rfl,by decide,?_⟩
  intro i
  cases i <;> decide

namespace World
variable (w : World)

/- "Here" refers to the restored human creation. "Face" is an encounter
in person, not merely shared power or an invisible indwelling.
No input states an occurrence of "visible", "finalAt" or a future date. -/
def rule : Step → Prop
  | .oneSon => w.essence w.son = w.essence w.father
  | .oneSpirit => w.essence w.spirit = w.essence w.father
  | .entrusted => ∃ i, w.given i ∧ w.dwells w.spirit i
  | .mediator => w.mediates w.son
  | .will => ∀ i, w.given i → w.purpose (w.essence w.father) i
  | .gift => ∀ i, w.dwells w.spirit i → w.deposit (w.essence w.spirit) i
  | .faithful => ∀ e i, w.purpose e i → w.deposit e i → ∃ d, w.fulfilled e i d
  | .death => ∀ e i d, w.fulfilled e i d → ∀ t, d ≤ t → ¬w.mortality t
  | .life => ∀ e i d, w.fulfilled e i d → ∀ t, d ≤ t → w.alive i t
  | .home => ∀ e i d, w.fulfilled e i d → ∀ t, d ≤ t → w.here i t
  | .meeting => ∀ p i d, w.mediates p → w.fulfilled (w.essence p) i d →
      ∃ t, d ≤ t ∧ w.face p i t
  | .pending => w.mortality w.now

def accepts (xs : List Step) := ∀ k ∈ xs, w.rule k
def all := ∀ k, w.rule k
def promised := ∃ i, w.purpose (w.essence w.father) i ∧ w.deposit (w.essence w.father) i
def achieved := ∃ i d, w.fulfilled (w.essence w.father) i d
def visible (p : w.Person) (t : Nat) := ∃ i, w.here i t ∧ w.face p i t
def finalAt (p : w.Person) (t : Nat) :=
  ∃ i, w.here i t ∧ w.face p i t ∧ ∀ u, t ≤ u → w.alive i u ∧ ¬w.mortality u
def openDay := ∃ t, w.visible w.son t
def future := ∃ t, w.now < t ∧ w.visible w.son t
def finalDay := ∃ t, w.now < t ∧ w.finalAt w.son t

theorem view {p t} (a : w.finalAt p t) : w.visible p t := by
  obtain ⟨i,g,f,_⟩ := a
  exact ⟨i,g,f⟩

theorem forward (a : w.finalDay) : w.future := by
  obtain ⟨d,h,c⟩ := a
  exact ⟨d,h,w.view c⟩

theorem someDay (a : w.future) : w.openDay := by
  obtain ⟨d,_,c⟩ := a
  exact ⟨d,c⟩

theorem still (a : w.rule .pending) {p t} (g : w.finalAt p t) : w.now < t := by
  obtain ⟨_,_,_,h⟩ := g
  exact Nat.lt_of_not_le (fun b => (h w.now b).2 a)

theorem acceptsAll : w.accepts list ↔ w.all :=
  ⟨fun h k => h k (register.2.2 k),fun h k _ => h k⟩

end World
end Basis.Hope

/- 五个目标的正向推理。先读 plan、rescue、person、later、victory。
原文件　认出基督/Basis/Fulfilment.lean -/
namespace Basis.Hope

inductive Aim where
  | promise | rescue | encounter | later | victory
  deriving DecidableEq, Repr

def promiseSteps : List Step := [.oneSpirit,.entrusted,.will,.gift]
def rescueSteps := Step.faithful :: promiseSteps
def contactSteps := [Step.oneSon,.mediator,.home,.meeting] ++ rescueSteps
def timeSteps := [Step.death,.pending] ++ contactSteps

def needed : Aim → List Step
  | .promise => promiseSteps
  | .rescue => rescueSteps
  | .encounter => contactSteps
  | .later => timeSteps
  | .victory => list

namespace World
variable (w : World)
def goal : Aim → Prop
  | .promise => w.promised
  | .rescue => w.achieved
  | .encounter => w.openDay
  | .later => w.future
  | .victory => w.finalDay

theorem plan (h : w.accepts promiseSteps) : w.promised := by
  obtain ⟨i,f,s⟩ := h .entrusted (by decide)
  have joint : w.essence w.spirit = w.essence w.father := h .oneSpirit (by decide)
  exact ⟨i,h .will (by decide) i f,joint ▸ h .gift (by decide) i s⟩

theorem rescue (h : w.accepts rescueSteps) : w.achieved := by
  obtain ⟨i,a,b⟩ := w.plan (fun k m => h k (List.mem_cons_of_mem _ m))
  exact ⟨i,h .faithful (by decide) _ i a b⟩

theorem person (h : w.accepts contactSteps) :
    ∃ i d t, w.fulfilled (w.essence w.father) i d ∧ d ≤ t ∧
      w.here i t ∧ w.face w.son i t := by
  obtain ⟨i,d,g⟩ := w.rescue (fun k m => h k (List.mem_append_right _ m))
  have one : w.essence w.son = w.essence w.father := h .oneSon (by decide)
  obtain ⟨t,b,f⟩ := h .meeting (by decide) w.son i d (h .mediator (by decide)) (one.symm ▸ g)
  exact ⟨i,d,t,g,b,h .home (by decide) _ i d g t b,f⟩

theorem meet (h : w.accepts contactSteps) : w.openDay := by
  obtain ⟨i,_,t,_,_,r,f⟩ := w.person h
  exact ⟨t,i,r,f⟩

theorem later (h : w.accepts timeSteps) : w.future := by
  obtain ⟨i,d,t,g,b,r,f⟩ := w.person (fun k m => h k (List.mem_append_right _ m))
  have before : w.now < d := Nat.lt_of_not_le (fun c =>
    h .death (by decide) _ i d g w.now c (h .pending (by decide)))
  exact ⟨t,Nat.lt_of_lt_of_le before b,i,r,f⟩

theorem victory (h : w.all) : w.finalDay := by
  obtain ⟨i,d,t,g,b,r,f⟩ := w.person (fun k _ => h k)
  have a : w.finalAt w.son t := by
    refine ⟨i,r,f,?_⟩
    intro u ahead
    have le := Nat.le_trans b ahead
    exact ⟨h .life _ _ _ g _ le,h .death _ _ _ g _ le⟩
  exact ⟨t,w.still (h .pending) a,a⟩

theorem sufficient (a : Aim) (h : w.accepts (needed a)) : w.goal a := by
  cases a
  · exact w.plan h
  · exact w.rescue h
  · exact w.meet h
  · exact w.later h
  · exact w.victory (w.acceptsAll.mp h)

end World
end Basis.Hope

/- 任取一份条件清单，构造一份符合已选条件的记录。没有保证的结论可以在此落空。
原文件　认出基督/Basis/FreeHope.lean -/
namespace Basis.Hope

/- A family of countermodels parametrised by *any* selection of laws.
Even the countermodels keep three different personal names. -/
namespace Model
open Classical
noncomputable section
inductive Role where
  | parent | child | breath
  deriving DecidableEq, Repr
abbrev SetOf := Step → Prop
variable (k : SetOf) (n : Nat)
def date := if k .death ∧ k .pending then n+1 else 0
def root : Role → Role
  | .parent => .parent
  | .child => if k .oneSon then .parent else .child
  | .breath => if k .oneSpirit then .parent else .breath

def proposed (e : Role) := k .entrusted ∧ k .will ∧ e = .parent
def assured (e : Role) := k .gift ∧ e = root k .breath
def result (e : Role) (t : Nat) :=
  k .faithful ∧ proposed k e ∧ assured k e ∧ t = date k n

def build : World where
  Person := Role
  Human := Unit
  Source := Role
  father := .parent
  son := .child
  spirit := .breath
  essence := root k
  given _ := k .entrusted
  dwells p _ := p = .breath
  mediates p := p = .child ∧ k .mediator
  purpose e _ := proposed k e
  deposit e _ := assured k e
  fulfilled e _ t := result k n e t
  mortality t := ¬k .death ∨ t < date k n
  alive _ _ := k .life
  here _ _ := k .home
  face p _ t := k .meeting ∧ (p = .child ∧ k .mediator) ∧ result k n (root k p) t
  now := 0

theorem sustained (i) (a : k i) : (build k n).rule i := by
  cases i with
  | oneSon => exact if_pos a
  | oneSpirit => exact if_pos a
  | entrusted => exact ⟨(),a,rfl⟩
  | mediator => exact ⟨rfl,a⟩
  | will => exact fun _ g => ⟨g,a,rfl⟩
  | gift => exact fun _ _ => ⟨a,rfl⟩
  | faithful => exact fun _ _ p b => ⟨date k n,a,p,b,rfl⟩
  | death =>
    intro _ _ d h t l m
    have b : date k n ≤ t := h.2.2.2 ▸ l
    exact m.elim (fun u => u a) (Nat.not_lt_of_ge b)
  | life => exact fun _ _ _ _ _ _ => a
  | home => exact fun _ _ _ _ _ _ => a
  | meeting => exact fun _ _ d p g => ⟨d,Nat.le_refl _,a,p,g⟩
  | pending =>
    by_cases u : k .death
    · right
      change 0 < date k n
      rw [date, if_pos ⟨u,a⟩]
      exact Nat.zero_lt_succ _
    exact .inl u

theorem childRoot (h : root k .child = .parent) : k .oneSon := by
  apply Classical.byContradiction
  intro d
  simp [root,d] at h

theorem spiritRoot (h : root k .breath = .parent) : k .oneSpirit := by
  apply Classical.byContradiction
  intro d
  simp [root,d] at h

def pays (a : Aim) := ∀ i ∈ needed a, k i

theorem pledge (e) (x : proposed k e) (y : assured k e) : pays k .promise := by
  have z := spiritRoot k (y.2.symm.trans x.2.2)
  intro i a
  simp [needed,promiseSteps] at a
  rcases a with rfl|rfl|rfl|rfl
  · exact z
  · exact x.1
  · exact x.2.1
  · exact y.1

theorem kept {e t} (h : result k n e t) : pays k .rescue := by
  intro i m
  rcases List.mem_cons.mp m with rfl|m
  · exact h.1
  exact pledge k e h.2.1 h.2.2.1 _ m

theorem visitor {t} (a : (build k n).visible (build k n).son t) :
    pays k .encounter ∧ t = date k n := by
  obtain ⟨_,g,m,med,r⟩ := a
  refine ⟨?_,r.2.2.2⟩
  intro i h
  rcases List.mem_append.mp h with u|u
  · simp at u
    rcases u with rfl|rfl|rfl|rfl
    · exact childRoot k r.2.1.2.2
    · exact med.2
    · exact g
    · exact m
  exact kept k n r _ u

theorem awaits (a : (build k n).future) : pays k .later := by
  obtain ⟨t,l,h⟩ := a
  obtain ⟨b,f⟩ := visitor k n h
  have pos : 0 < date k n := f ▸ l
  have facts : k .death ∧ k .pending := by
    apply Classical.byContradiction
    intro g
    simp [date,g] at pos
  intro i c
  rcases List.mem_append.mp c with u|u
  · simp at u
    rcases u with rfl|rfl
    · exact facts.1
    · exact facts.2
  exact b i u

theorem realized (a : (build k n).finalDay) : pays k .victory := by
  have r := awaits k n ((build k n).forward a)
  obtain ⟨t,_,_,_,_,l⟩ := a
  intro i _
  have which : i = .life ∨ i ∈ timeSteps := by cases i <;> decide
  rcases which with rfl|u
  · exact (l t (Nat.le_refl _)).1
  exact r i u

theorem converse (a : Aim) (h : (build k n).goal a) : pays k a := by
  cases a with
  | promise =>
    obtain ⟨_,p,g⟩ := h
    exact pledge k _ p g
  | rescue =>
    obtain ⟨_,_,g⟩ := h
    exact kept k n g
  | encounter =>
    obtain ⟨_,g⟩ := h
    exact (visitor k n g).1
  | later => exact awaits k n h
  | victory => exact realized k n h

end
end Model
end Basis.Hope

/- exact 给出五个问题各自所需的条件。noDeadline 说明没有统一的最迟日期。
原文件　认出基督/Basis/PricesHope.lean -/
namespace Basis.Hope
open Model

def different (w : World) := w.father ≠ w.son ∧ w.father ≠ w.spirit ∧ w.son ≠ w.spirit ∧
  ∀ p, p = w.father ∨ p = w.son ∨ p = w.spirit
def claim (a : Aim) (xs : List Step) :=
  ∀ w : World, different w → w.accepts xs → w.goal a

theorem distinct (k n) : different (build k n) := by
  refine ⟨(by decide : Role.parent ≠ .child),(by decide : Role.parent ≠ .breath),(by decide : Role.child ≠ .breath),?_⟩
  intro p
  change Role at p
  cases p <;> simp [build]

theorem exact (a : Aim) (xs : List Step) : claim a xs ↔ needed a ⊆ xs := by
  constructor
  · intro h
    let k := fun i => i ∈ xs
    exact fun {i} g => (converse k 0 a (h _ (distinct k 0)
      (fun j m => sustained k 0 j m))) i g
  intro h w _ keep
  exact w.sufficient a (fun j m => keep j (h m))

theorem jointFailure (xs : List Step) :
    ∃ w, different w ∧ w.accepts xs ∧ ∀ a, w.goal a ↔ needed a ⊆ xs := by
  let k := fun i => i ∈ xs
  have hit : (build k 0).accepts xs := fun i m => sustained k 0 i m
  refine ⟨_,distinct k 0,hit,?_⟩
  intro a
  exact ⟨fun h {_} m => converse k 0 a h _ m,fun g => (exact a xs).mpr g _ (distinct k 0) hit⟩

theorem lengths : (needed .promise).length = 4 ∧ (needed .rescue).length = 5 ∧
    (needed .encounter).length = 9 ∧ (needed .later).length = 11 ∧
    (needed .victory).length = 12 ∧ ∀ a, (needed a).Nodup := by
  refine ⟨rfl,rfl,rfl,rfl,rfl,?_⟩
  intro a
  cases a <;> decide

theorem separateNames :
    ∃ w, different w ∧ w.rule .oneSon ∧ w.rule .oneSpirit ∧ ¬w.achieved ∧ ¬w.future := by
  obtain ⟨w,d,u,x⟩ := jointFailure [.oneSon,.oneSpirit]
  exact ⟨w,d,u _ (by decide),u _ (by decide),fun a => (by decide :
    ¬ (needed .rescue ⊆ [.oneSon,.oneSpirit])) ((x .rescue).mp a),
    fun a => (by decide : ¬ (needed .later ⊆ [.oneSon,.oneSpirit])) ((x .later).mp a)⟩

theorem consistent : ∃ w, different w ∧ w.all :=
  ⟨_,distinct (fun _ => True) 0,fun i => sustained _ 0 i trivial⟩

theorem anyWait (n : Nat) : ∃ w, different w ∧ w.all ∧ w.now = 0 ∧
    ∀ t, w.visible w.son t ↔ t = n+1 := by
  let k : SetOf := fun _ => True
  let w := build k n
  have a : w.all := fun i => sustained k n i trivial
  have day : date k n = n+1 := if_pos ⟨trivial,trivial⟩
  have b (t) (h : w.visible w.son t) : t = n+1 := (visitor k n h).2.trans day
  obtain ⟨t,_,f⟩ := w.forward (w.victory a)
  refine ⟨w,distinct k n,a,rfl,fun j => ⟨b j,?_⟩⟩
  intro e
  exact (e.trans (b _ f).symm).symm ▸ f

theorem noDeadline (n : Nat) :
    ¬∀ w : World, different w → w.all → ∃ t, t ≤ w.now+n ∧ w.visible w.son t := by
  intro h
  obtain ⟨w,d,g,a,e⟩ := anyWait n
  obtain ⟨t,u,m⟩ := h w d g
  rw [a,(e t).mp m] at u
  omega

theorem allButOne (k : Step) :
    ∃ w, different w ∧ (∀ j, j ≠ k → w.rule j) ∧ ¬w.finalDay := by
  let s := fun i => i ≠ k
  exact ⟨_,distinct s 0,sustained s 0,
    fun a => realized s 0 a k (register.2.2 k) rfl⟩

end Basis.Hope

/- 若相见的时刻不确定，什么在场条件能保证碰面？两张日程也可以始终错开。
原文件　认出基督/Basis/SharedTime.lean -/
namespace Basis.Hope

namespace Time
open Classical
def recurrent (P : Nat → Prop) := ∀ n, ∃ t, n ≤ t ∧ P t
def alwaysFrom (d : Nat) (P : Nat → Prop) := ∀ t, d ≤ t → P t
def eventually (P : Nat → Prop) := ∃ d, alwaysFrom d P
def overlap (a b : Nat → Prop) := ∃ t, a t ∧ b t
def first (P : Nat → Prop) (t : Nat) := P t ∧ ∀ s, P s → t ≤ s

/- One unscheduled encounter versus a recurring encounter. These are exact
conditions for a guarantee over *all* timings, not demands on one history. -/
theorem once (a : Nat → Prop) (d : Nat) :
    (∀ b, (∃ u, d ≤ u ∧ b u) → overlap a b) ↔ alwaysFrom d a := by
  constructor
  · intro h t l
    obtain ⟨u,p,rfl⟩ := h (fun s => s = t) ⟨t,l,rfl⟩
    exact p
  intro h b e
  obtain ⟨t,l,p⟩ := e
  exact ⟨t,h t l,p⟩

theorem repeated (a : Nat → Prop) :
    (∀ b, recurrent b → overlap a b) ↔ eventually a := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro empty
    have often : recurrent (fun t => ¬a t) := by
      intro n
      apply Classical.byContradiction
      intro no
      exact empty ⟨n,fun t m => Classical.byContradiction (fun v => no ⟨t,m,v⟩)⟩
    obtain ⟨_,g,b⟩ := h _ often
    exact b g
  rintro ⟨n,c⟩ b e
  obtain ⟨t,l,p⟩ := e n
  exact ⟨t,c t l,p⟩

theorem alternating : ∃ a b, recurrent a ∧ recurrent b ∧ ¬overlap a b := by
  refine ⟨(fun n => n % 2 = 0),(fun n => n % 2 = 1),?_,?_,?_⟩
  · intro n; exact ⟨2*n,by omega,by omega⟩
  · intro n; exact ⟨2*n+1,by omega,by omega⟩
  · rintro ⟨t,h,i⟩; omega

theorem start (P : Nat → Prop) (m : ∃ t, P t) : ∃ t, first P t := by
  have lead : ∀ n, P n → ∃ t, first P t := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro h
      by_cases c : ∃ i, i < n ∧ P i
      · obtain ⟨i,l,p⟩ := c
        exact ih i l p
      exact ⟨n,h,fun u p => Nat.le_of_not_lt (fun b => c ⟨u,b,p⟩)⟩
  exact m.elim lead

theorem unique {P : Nat → Prop} {a b} (x : first P a) (y : first P b) : a = b :=
  Nat.le_antisymm (x.2 b y.1) (y.2 a x.1)

theorem endsTogether (a b : Nat → Prop) (s : eventually a) (v : recurrent b) :
    recurrent (fun t => a t ∧ b t) := by
  obtain ⟨d,m⟩ := s
  intro n
  obtain ⟨t,f,g⟩ := v (n+d)
  exact ⟨t,by omega,m t (by omega),g⟩

end Time

namespace World
variable (w : World)
def opening (t : Nat) := Time.first (w.finalAt w.son) t

theorem beginning (h : w.all) :
    ∃ d, w.opening d ∧ w.now < d ∧ ∀ t, w.opening t → t = d := by
  obtain ⟨u,_,a⟩ := w.victory h
  obtain ⟨d,g⟩ := Time.start (w.finalAt w.son) ⟨u,a⟩
  exact ⟨d,g,w.still (h .pending) g.1,fun _ p => Time.unique p g⟩

theorem onlyMediator (h : w.all) (single : ∀ p, w.mediates p → p = w.son) :
    Logos.ExactlyOne (fun p => w.mediates p ∧ ∃ t, w.now < t ∧ w.finalAt p t) :=
  ⟨w.son,⟨h .mediator,w.victory h⟩,fun p g => single p g.1⟩

end World
end Basis.Hope

/- 共同作为用到两处联系。能配合不表示已经证明了同一本体。
原文件　认出基督/Basis/SharedAct.lean -/

/- A test of which aspect of a shared essence the inference actually uses.
If the entries were independent at the three names, what has to agree? -/
namespace Basis.Hope.World
variable (w : World)
def agreement :=
  (∀ i, w.deposit (w.essence w.spirit) i → w.deposit (w.essence w.father) i) ∧
  (∀ i d, w.fulfilled (w.essence w.father) i d → w.fulfilled (w.essence w.son) i d)

def others := ∀ k, k ≠ Step.oneSon → k ≠ Step.oneSpirit → w.rule k

theorem oneWork (a : w.rule .oneSon) (b : w.rule .oneSpirit) : w.agreement := by
  change w.essence w.son = _ at a
  change w.essence w.spirit = _ at b
  unfold agreement
  rw [a,b]
  exact ⟨fun _ g => g,fun _ _ g => g⟩

theorem paired (a : w.others) (c : w.agreement) : w.finalDay := by
  obtain ⟨i,f,s⟩ := a .entrusted (by decide) (by decide)
  have plan := a .will (by decide) (by decide) i f
  have mark := c.1 i (a .gift (by decide) (by decide) i s)
  obtain ⟨d,b⟩ := a .faithful (by decide) (by decide) _ _ plan mark
  have m := a .mediator (by decide) (by decide)
  obtain ⟨t,l,g⟩ := a .meeting (by decide) (by decide) _ _ _ m (c.2 _ _ b)
  have e : w.finalAt w.son t := by
    refine ⟨i,a .home (by decide) (by decide) _ _ _ b _ l,g,?_⟩
    intro u r
    have k := Nat.le_trans l r
    exact ⟨a .life (by decide) (by decide) _ _ _ b _ k,
      a .death (by decide) (by decide) _ _ _ b _ k⟩
  exact ⟨t,w.still (a .pending (by decide) (by decide)) e,e⟩

end Basis.Hope.World

namespace Basis.Hope.Work
open Model
abbrev aligned : World where
  Person := Role
  Human := Unit
  Source := Role
  father := .parent
  son := .child
  spirit := .breath
  essence p := p
  mediates p := p = .child
  given _ := True
  dwells p _ := p = .breath
  purpose _ _ := True
  deposit _ _ := True
  fulfilled _ _ t := t = 1
  mortality t := t = 0
  alive _ _ := True
  here _ t := 1 ≤ t
  face p _ t := p = .child ∧ t = 1
  now := 0

theorem cooperation :
    ∃ w, different w ∧ w.others ∧ w.agreement ∧ w.finalDay ∧
       ¬ w.rule .oneSon ∧ ¬ w.rule .oneSpirit := by
  have a : aligned.others := by
    intro k x y
    cases k with
    | oneSon => exact (x rfl).elim
    | oneSpirit => exact (y rfl).elim
    | mediator | pending => rfl
    | entrusted => exact ⟨(),trivial,rfl⟩
    | will | gift => exact fun _ _ => trivial
    | faithful => exact fun _ _ _ _ => ⟨1,rfl⟩
    | death => exact fun _ _ _ h _ l =>
        Nat.ne_of_gt (Nat.le_trans (Nat.le_of_eq (Eq.symm h)) l)
    | home => exact fun _ _ _ h _ l => Nat.le_trans (Nat.le_of_eq (Eq.symm h)) l
    | life => exact fun _ _ _ _ _ _ => trivial
    | meeting => exact fun _ _ t m h => ⟨t,Nat.le_refl _,m,h⟩
  have c : aligned.agreement := ⟨fun _ g => g,fun _ _ g => g⟩
  refine ⟨aligned,⟨(by decide : Role.parent ≠ .child),(by decide : Role.parent ≠ .breath),
    (by decide : Role.child ≠ .breath),?_⟩,a,c,aligned.paired a c,
    (by decide : Role.child ≠ .parent),(by decide : Role.breath ≠ .parent)⟩
  intro p
  change Role at p
  cases p <;> simp [aligned]

end Basis.Hope.Work

/- 第 15 页。亲自相见会不会只是换了一种说法？单人等价与两人反例。
原文件　认出基督/Basis/PledgeAudit.lean -/

/- Is a personal meeting just a renaming of the conclusion?
Check it at a *fixed* beneficiary and at the scale of the whole world. -/
namespace Basis.Hope.World
variable (w : World)

def visit (i : w.Human) (d : Nat) := ∃ t, d ≤ t ∧ w.face w.son i t
def withThisOne (i : w.Human) (d : Nat) :=
  ∃ t, d ≤ t ∧ w.now < t ∧ w.here i t ∧ w.face w.son i t ∧
    ∀ u, t ≤ u → w.alive i u ∧ ¬w.mortality u

def settled (i : w.Human) (d : Nat) :=
  (∀ t, d ≤ t → w.here i t) ∧ (∀ t, d ≤ t → w.alive i t) ∧
  (∀ t, d ≤ t → ¬w.mortality t) ∧ w.mortality w.now

theorem localPrice {i d} (f : w.settled i d) :
    w.visit i d ↔ w.withThisOne i d := by
  obtain ⟨home,life,last,still⟩ := f
  constructor
  · rintro ⟨t,h,p⟩
    have time := Nat.lt_of_not_le (fun l : d ≤ w.now => last _ l still)
    exact ⟨t,h,Nat.lt_of_lt_of_le time h,home t h,p,
      fun u l => ⟨life _ (Nat.le_trans h l),last _ (Nat.le_trans h l)⟩⟩
  · rintro ⟨t,l,_,_,g,_⟩
    exact ⟨t,l,g⟩

theorem widen {i d} (f : w.withThisOne i d) : w.finalDay := by
  obtain ⟨t,_,a,h,g,l⟩ := f
  exact ⟨t,a,i,h,g,l⟩

/- No mention of a meeting, of visibility or of a named return date. -/
def singleCase (i : w.Human) (d : Nat) :=
  w.settled i d ∧ (∀ j, j = i) ∧ (∀ t, t < d → w.mortality t) ∧
  w.mediates w.son ∧ (∀ p, w.mediates p → p = w.son) ∧
  (∀ t, w.fulfilled (w.essence w.son) i t ↔ t = d)

theorem samePrice {i d} (a : w.singleCase i d) :
    w.rule .meeting ↔ w.finalDay := by
  obtain ⟨g,j,earlier,m,sole,when⟩ := a
  constructor
  · intro law
    exact w.widen ((w.localPrice g).mp (law w.son i d m ((when d).mpr rfl)))
  · rintro ⟨t,_,k,_,enc,endure⟩ p l u job paid
    have d0 : d ≤ t := Nat.le_of_not_lt (fun b => (endure t (Nat.le_refl _)).2 (earlier t b))
    rw [sole p job,j l] at paid ⊢
    rw [(when u).mp paid]
    rw [j k] at enc
    exact ⟨t,d0,enc⟩

end Basis.Hope.World

namespace Basis.Hope.Audit
open Model

abbrev two (b : Bool) : World where
  Person := Role
  Human := Bool
  Source := Unit
  father := .parent
  son := .child
  spirit := .breath
  essence _ := ()
  mediates p := p = .child
  given _ := True
  dwells p _ := p = .breath
  purpose _ _ := True
  deposit _ _ := True
  fulfilled _ _ t := t = 1
  mortality t := t = 0
  alive _ _ := True
  here _ t := 1 ≤ t
  face p i t := p = .child ∧ t = 1 ∧ (i = false ∨ b = true)
  now := 0

theorem acts (b : Bool) : different (two b) ∧
    (∀ r, r ≠ .meeting → (two b).rule r) ∧ (two b).finalDay := by
  refine ⟨⟨(by decide : Role.parent ≠ .child),(by decide : Role.parent ≠ .breath),
    (by decide : Role.child ≠ .breath),?_⟩,?_,⟨1,(by decide : (0:Nat) < 1),false,Nat.le_refl _,
    ⟨rfl,rfl,.inl rfl⟩,fun t l => ⟨trivial,Nat.ne_of_gt l⟩⟩⟩
  · intro p
    change Role at p
    cases p <;> simp [two]
  · intro r n
    cases r with
    | oneSon | oneSpirit | mediator | pending => rfl
    | entrusted => exact ⟨false,trivial,rfl⟩
    | will | gift => exact fun _ _ => trivial
    | faithful => exact fun _ _ _ _ => ⟨1,rfl⟩
    | life => exact fun _ _ _ _ _ _ => trivial
    | home => exact fun _ _ _ h _ l => Nat.le_trans (Nat.le_of_eq (Eq.symm h)) l
    | death => exact fun _ _ _ h _ l => Nat.ne_of_gt (show 1 ≤ _ from h ▸ l)
    | meeting => exact (n rfl).elim

theorem tooStrong :
    ∃ w, different w ∧ (∀ r, r ≠ .meeting → w.rule r) ∧
      w.finalDay ∧ ¬ w.rule .meeting := by
  obtain ⟨d,h,g⟩ := acts false
  refine ⟨_,d,h,g,?_⟩
  intro law
  obtain ⟨_,_,_,_,a⟩ := law .child true 1 rfl rfl
  cases a <;> contradiction

theorem singleExample (answer : Prop) :
    ∃ w, different w ∧ ∃ i d, w.singleCase i d ∧ (∀ j, j ≠ .meeting → w.rule j) ∧ (w.finalDay ↔ answer) := by
  let k : SetOf := fun i => i = .meeting → answer
  let w := build k 0
  have a (j) (h : j ≠ .meeting) : w.rule j := sustained k 0 j (fun e => (h e).elim)
  have one : date k 0 = 1 := if_pos ⟨by simp [k],by simp [k]⟩
  have q : root k .child = .parent := by simp [root,k]
  have r : root k .breath = .parent := by simp [root,k]
  refine ⟨w,distinct k 0,(),1,⟨⟨fun _ _ => by simp [w,build,k],fun _ _ => by simp [w,build,k],?_,a .pending (by decide)⟩,
    fun _ => rfl,?_,a .mediator (by decide),fun _ h => h.1,?_⟩,a,?_⟩
  · intro t l h
    exact h.elim (fun n => n (by simp [k])) (fun e => (Nat.not_lt_of_ge l) (one ▸ e))
  · exact fun t g => .inr (one.symm ▸ g)
  · intro t
    change result k 0 (root k .child) t ↔ _
    rw [q]
    exact ⟨fun h => h.2.2.2.trans one,fun h =>
      ⟨by simp [k],⟨by simp [k],by simp [k],rfl⟩,⟨by simp [k],r.symm⟩,h.trans one.symm⟩⟩
  · constructor
    · exact fun e => realized k 0 e .meeting (by decide) rfl
    · exact fun z => w.victory (fun r => sustained k 0 r (fun _ => z))

end Basis.Hope.Audit

/- 对照输出。#check 打印命题的类型，#print axioms 打印基础依赖。
这些是系统检查指令，不会假定相应的神学判断。 -/
#check Guide.everyDay
#check Guide.twoRecords
#check Guide.theOpenCell
#check Guide.identityLoop
#check Basis.Hope.World.victory
#check Basis.Hope.exact
#check Basis.Hope.lengths
#check Basis.Hope.separateNames
#check Basis.Hope.allButOne
#check Basis.Hope.noDeadline
#check Basis.Hope.World.samePrice
#check Basis.Hope.Audit.tooStrong
#print axioms Guide.identityLoop
#print axioms Basis.Hope.World.victory
#print axioms Basis.Hope.exact
#print axioms Basis.Hope.World.samePrice
