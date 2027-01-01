import Basis.RefundCost

/-!
Keep the exact 22 goals and the same Setting. No equality between
the two birth records, and no global uniqueness of origin. Distinguish
a replacement which merely narrows a rule, a source read at a different
place, and a rule obtained from several earlier commitments.
-/
namespace Basis.CloseRead
open Canon.Free Previous Logos
set_option maxHeartbeats 6500000
set_option maxRecDepth 6000

variable (v : Setting)

def changed := [Key.namesake,Key.given,Key.raiseGoal,Key.mother,Key.virgin,Key.early,
  Key.agency,Key.divineBearer,Key.twoKinds,Key.divinity,Key.trulyDead,Key.honor,
  Key.installation,Key.returnPledge,Key.succession,Key.sourceSpirit,Key.revere,
  Key.praise,Key.sourceText,Key.noExile,Key.inhabit,Key.noTears,Key.noDeath]
def omitKeys := [Key.sameChild,Key.justOne]
def menu := Short.menu.filter (fun k => decide (k ∉ omitKeys))

def check (k : Key) : Prop :=
  let a := v.a
  -- 18 在说受孕的这一条里，孩子名叫耶稣
  if k = .namesake then (a.named a.conceived = some a.jesus) else
  -- 29 至少有一位受托给子的人
  if k = .given then (∃ i, a.people i) else
  -- 31 对受生者和受托的人，给生命的使命含使其复起
  if k = .raiseGoal then (∀ p i, a.begotten p → a.people i → a.goalLife p i → a.goalRaise p i) else
  -- 32 所生孩子的母亲是马利亚
  if k = .mother then (a.mother a.delivered = a.mary) else
  -- 33 在所生孩子的记录中，马利亚是童女
  if k = .virgin then (a.virgin a.mary a.delivered) else
  -- 34 所生孩子的记录把受孕放在同房以前
  if k = .early then (a.beforeUnion a.delivered) else
  -- 35 所生孩子的记录把来源归给保惠师
  if k = .agency then (a.source a.delivered = a.helper) else
  -- 39 受生者从取人性的起点起承载神性
  if k = .divineBearer then (∀ p, a.begotten p → ∀ t, a.start ≤ t → a.bears p a.deity t) else
  -- 41 从这个起点算，受生者所承载的本性限于神性和人性
  if k = .twoKinds then (∀ p n t, a.begotten p → a.start ≤ t → a.bears p n t → n = a.deity ∨ n = a.humanity) else
  -- 48 受生者承载神性就满足代表的神性判据
  if k = .divinity then (∀ p t, a.begotten p → a.bears p a.deity t → a.divine (some p)) else
  -- 60 这次断气若属实，在该记录时刻当事人按人性不活
  if k = .trulyDead then (∀ p, a.deadAt a.expiry → a.who a.expiry = some p → ¬a.lives p (a.tick a.expiry)) else
  -- 72 若耶稣这天升天，他就在这天得尊荣
  if k = .honor then (a.ascends a.jesus a.ascent → a.seat a.jesus a.ascent) else
  -- 73 若耶稣这天得尊荣，他就在这天登位
  if k = .installation then (a.seat a.jesus a.ascent → a.throne a.ascent = some a.jesus) else
  -- 74 若耶稣这天升天，他就会在所论的日子再来
  if k = .returnPledge then (a.ascends a.jesus a.ascent → a.appears a.jesus a.coming) else
  -- 81 只从升天日算起，在位者次日仍活着就不换人
  if k = .succession then (∀ p t, a.ascent ≤ t → a.throne t = some p → a.lives p (t+1) → a.throne (t+1) = some p) else
  -- 86 凡兼有从父发出和由耶稣差遣这两重关系者，都是圣灵
  if k = .sourceSpirit then (∀ x, a.origin a.father x → a.mission a.jesus x → x = a.spirit) else
  -- 89 只问父、耶稣和圣灵，若其本体是共同根据就当敬拜
  if k = .revere then (∀ p, (p = a.father ∨ p = a.jesus ∨ p = a.spirit) → a.Common (a.essence p) → a.worship p) else
  -- 90 只问这三位，配得敬拜就配得荣耀
  if k = .praise then (∀ p, (p = a.father ∨ p = a.jesus ∨ p = a.spirit) → a.worship p → a.glory p) else
  -- 93 先知若受圣灵感动说出这里的话，这句话归于圣灵
  if k = .sourceText then (a.moved a.spirit a.prophet → a.speaks a.prophet a.firstWord → a.behind a.spirit a.firstWord) else
  -- 115 只问蒙接纳者，新创造中的同住延续到次日
  if k = .noExile then (∀ i t, a.welcomed i → a.beginning ≤ t → a.home i t → a.home i (t+1)) else
  -- 116 只问蒙接纳者，新创造中的同住带来生命
  if k = .inhabit then (∀ i t, a.welcomed i → a.beginning ≤ t → a.home i t → a.alive i t) else
  -- 117 只问蒙接纳者，新创造中的同住排除眼泪
  if k = .noTears then (∀ i t, a.welcomed i → a.beginning ≤ t → a.home i t → ¬a.tears i t) else
  -- 118 只问蒙接纳者，新创造中的同住排除死亡
  if k = .noDeath then (∀ i t, a.welcomed i → a.beginning ≤ t → a.home i t → ¬a.perishes i t) else
  Short.useAt v k

def accept (xs : List Key) := ∀ k ∈ xs, check v k
def price (xs : List Key) := Canon.Enough check fragment xs

theorem mem (k) : k ∈ menu ↔ k ∈ Short.menu ∧ k ∉ omitKeys := by simp [menu]
theorem size : menu.length = 88 ∧ menu.Nodup ∧ changed.length = 23 ∧
    changed.Nodup ∧ changed ⊆ menu :=
  ⟨rfl,Short.size.2.filter _,rfl,by decide,by
    simp only [changed,List.cons_subset,List.nil_subset,and_true]
    repeat' apply And.intro
    all_goals rw [mem,Short.member]; decide⟩

theorem same (k) (n : k ∉ changed) : check v k = Short.useAt v k := by
  simp only [changed,List.mem_cons,List.not_mem_nil,or_false,not_or] at n
  obtain ⟨n18,n29,n31,n32,n33,n34,n35,n39,n41,n48,n60,n72,n73,n74,n81,n86,n89,n90,n93,n115,n116,n117,n118⟩ := n
  simp only [check,n18,n29,n31,n32,n33,n34,n35,n39,n41,n48,n60,n72,n73,n74,n81,n86,n89,n90,n93,n115,n116,n117,n118,↓reduceIte]

theorem weaken (k) (prev : Short.useAt v k) (eq : v.a.conceived = v.a.delivered)
    (one : asks v .justOne) (give : k = .given → ∃ i, v.a.people i) : check v k := by
  by_cases m : k ∈ changed
  · simp only [changed,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · change v.a.named v.a.conceived = some v.a.jesus
      rw [eq]
      exact prev
    · exact give rfl
    · exact fun p i _ => prev p i
    · change v.a.mother v.a.delivered = v.a.mary
      rw [← eq]
      exact prev
    · change v.a.virgin v.a.mary v.a.delivered
      rw [← eq]
      exact prev
    · change v.a.beforeUnion v.a.delivered
      rw [← eq]
      exact prev
    · change v.a.source v.a.delivered = v.a.helper
      rw [← eq]
      exact prev
    · exact fun p g t _ => prev p g t
    · exact fun p n t _ _ => prev p n t
    · exact fun p t _ => prev p t
    · exact fun p => prev _ p
    · exact prev v.a.jesus
    · exact prev v.a.jesus
    · exact prev v.a.jesus
    · exact fun p t _ => prev p t
    · exact fun _ g _ => one _ _ g prev
    · exact fun p _ => prev p
    · exact fun p _ => prev p
    · exact prev _ _ _
    · exact fun i t _ => prev i t
    · exact fun i t _ _ => prev i t
    · exact fun i t _ => prev i t
    · exact fun i t _ => prev i t
  · rw [same _ _ m]
    exact prev

theorem before (h : Short.allows v Short.menu) : accept v menu :=
  fun k m => weaken v k (h k ((mem _).mp m).1)
    (h .sameChild (by decide)) (h .justOne (by decide)) (fun _ => by
      obtain ⟨i,a,t⟩ := (show asks v .penitent from h .penitent (by decide))
      exact ⟨i,h .given (by decide) i a t⟩)

end Basis.CloseRead
