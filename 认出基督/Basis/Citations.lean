import Basis.Clues

/-!
Manually transcribed short lexical anchors. The source transcriptions,
alignment between languages, and identity of the bearer within a text
are separate questions. Hyphens, vowel marks and case play no role in
these exact, explicitly normalized tokens. The Greek alternatives share
one token. The Hebrew tokens are supplied in reading order.
Greek, PsSol 17:32, variants discussed by NETS and NTS
https://www.die-bibel.de/en/bible/LXX/PSS.17
https://ccat.sas.upenn.edu/nets/edition/31-pssal-nets.pdf
Hebrew, 4Q252 V 3-4, Cho 2017, PDF pp. 35-36
https://era.ed.ac.uk/server/api/core/bitstreams/5bc8fbc9-b5bf-44cb-804a-3436ebfca7aa/content#page=35
-/
namespace Basis.Citations
open Letters Clues

def greek (emend : Bool) : List String :=
  ["βασιλευς","αυτων","χριστος",if emend then "κυριου" else "κυριος"]
def hebrew : List String := ["משיח","הצדק","צמח","דויד"]
def tokens := (∀ variant, "χριστος" ∈ greek variant) ∧ "משיח" ∈ hebrew

theorem spelled : tokens := by
  refine ⟨?_,by decide⟩
  intro variant
  cases variant <;> decide

def namedChild := "满了八天，就给孩子行割礼，与他起名叫耶稣；这就是没有成胎以前，天使所起的名。" -- LUK 2:21
def foreverHouse := "他要作雅各家的王，直到永远；他的国也没有穷尽。」" -- LUK 1:33
def inPower := "耶稣满有圣灵的能力，回到加利利；他的名声就传遍了四方。" -- LUK 4:14
def lastPrayer := "耶稣大声喊着说：「父啊！我将我的灵魂交在你手里。」说了这话，气就断了。" -- LUK 23:46
def centurion := "百夫长看见所成的事，就归荣耀与　神，说：「这真是个义人！」" -- LUK 23:47
def rejected := "亚伯拉罕、以撒、雅各的　神，就是我们列祖的　神，已经荣耀了他的仆人耶稣；你们却把他交付彼拉多。彼拉多定意要释放他，你们竟在彼拉多面前弃绝了他。" -- ACT 3:13
def righteous := "你们弃绝了那圣洁公义者，反求着释放一个凶手给你们。" -- ACT 3:14

def titleFree := [birthName,descend,foreverHouse,namedChild,inPower,lastPrayer,
  centurion,rejected,righteous].any direct = false

def phrase : Prop := has birthName "给他起名叫耶稣" ∧ has namedChild "起名叫耶稣" ∧
  has descend "主神要把他祖大卫的位给他" ∧ has foreverHouse "他要作雅各家的王直到永远" ∧
  has foreverHouse "他的国也没有穷尽" ∧ has inPower "耶稣满有圣灵的能力" ∧
  has lastPrayer "耶稣" ∧ has centurion "真是个义人" ∧ has rejected "仆人耶稣" ∧
  has rejected "弃绝了他" ∧ has righteous "弃绝了那圣洁公义者"

set_option maxRecDepth 18000
set_option maxHeartbeats 12000000
theorem no_declaration : titleFree := by unfold titleFree; decide
theorem follows : phrase := by unfold phrase; decide
end Basis.Citations
