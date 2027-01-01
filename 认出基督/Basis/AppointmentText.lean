import Basis.Letters

namespace Basis.Deed.Text
open Letters
set_option maxHeartbeats 13200000
set_option maxRecDepth 12500

/- Parallel text check only. The reasoning about agency and evidence
does not import this module. The words of a prayer report its stated
purpose, not the intentions of its addressee. -/
def question := "犹太人围着他，说：「你叫我们犹疑不定到几时呢？你若是基督，就明明地告诉我们。」" -- JHN 10:24
def reply := "耶稣回答说：「我已经告诉你们，你们不信。我奉我父之名所行的事可以为我作见证；" -- JHN 10:25
def testimony := "但我有比约翰更大的见证；因为父交给我要我成就的事，就是我所做的事，这便见证我是父所差来的。" -- JHN 5:36
def belief := "我若行了，你们纵然不信我，也当信这些事，叫你们又知道又明白父在我里面，我也在父里面。」" -- JHN 10:38
def loved := "她姊妹两个就打发人去见耶稣，说：「主啊，你所爱的人病了。」" -- JHN 11:3
def dead := "耶稣就明明地告诉他们说：「拉撒路死了。" -- JHN 11:14
def delay := "耶稣到了，就知道拉撒路在坟墓里已经四天了。" -- JHN 11:17
def prayer := "他们就把石头挪开。耶稣举目[望天]，说：「父啊，我感谢你，因为你已经听我。" -- JHN 11:41
def aim := "我也知道你常听我，但我说这话是为周围站着的众人，叫他们信是你差了我来。」" -- JHN 11:42
def call := "说了这话，就大声呼叫说：「拉撒路出来！」" -- JHN 11:43
def endOfScene := "那死人就出来了，手脚裹着布，脸上包着手巾。耶稣对他们说：「解开，叫他走！」" -- JHN 11:44
def supper := "有人在那里给耶稣预备筵席；马大伺候，拉撒路也在那同耶稣坐席的人中。" -- JHN 12:2
def chosen := "因为我没有凭着自己讲，惟有差我来的父已经给我命令，叫我说什么，讲什么。" -- JHN 12:49
def sender := "神所差来的就说　神的话，因为　神赐[圣]灵[给他]是没有限量的。" -- JHN 3:34
def falseSign := "「你们中间若有先知或是做梦的起来，向你显个神迹奇事，" -- DEU 13:1
def occurs := "对你说：『我们去随从你素来所不认识的别神，事奉它吧。』他所显的神迹奇事虽有应验，" -- DEU 13:2
def caution := "你也不可听那先知或是那做梦之人的话；因为这是耶和华—你们的　神试验你们，要知道你们是尽心尽性爱耶和华—你们的　神不是。" -- DEU 13:3
def decree := "说：我已经立我的君 在锡安—我的圣山上了。" -- PSA 2:6
def calledSon := "[受膏者说]：我要传[圣]旨。 耶和华曾对我说：你是我的儿子， 我今日生你。" -- PSA 2:7
def pray := "神已经向我们这作儿女的应验，叫耶稣复活了。正如诗篇第二篇上记着说： 你是我的儿子， 我今日生你。" -- ACT 13:33
def sent := "神差他独生子到世间来，使我们借着他得生，　神爱我们的心在此就显明了。" -- 1JN 4:9
def confession := "凡认耶稣为　神儿子的，　神就住在他里面，他也住在　神里面。" -- 1JN 4:15
def becomes := "道成了肉身，住在我们中间，充充满满地有恩典有真理。我们也见过他的荣光，正是父独生子的荣光。" -- JHN 1:14
def appointed := "及至时候满足，　神就差遣他的儿子，为女子所生，且生在律法以下，" -- GAL 4:4
def children := "要把律法以下的人赎出来，叫我们得着儿子的名分。" -- GAL 4:5

theorem prompt :
    has question "你若是基督就明明地告诉我们" ∧ has reply "可以为我作见证" ∧
    has testimony "这便见证我是父所差来的" ∧ has belief "也当信这些事" ∧
    has sender "神所差来的就说神的话" ∧ has chosen "叫我说什么讲什么" := by decide

theorem sequence :
    has dead "拉撒路死了" ∧ has delay "在坟墓里已经四天了" ∧
    has prayer "父啊我感谢你" ∧ has aim "叫他们信是你差了我来" ∧
    has call "说了这话" ∧ has call "拉撒路出来" ∧ has endOfScene "那死人就出来了" ∧
    has endOfScene "拉撒路" = false ∧ has supper "拉撒路也在" := by decide

theorem refusal :
    has falseSign "神迹奇事" ∧ has occurs "虽有应验" ∧
    has caution "你也不可听那先知" ∧ has caution "试验你们" := by decide

theorem context :
    has decree "我已经立我的君" ∧ has calledSon "受膏者" = false ∧
    has calledSon "你是我的儿子" ∧ has pray "你是我的儿子" ∧
    has pray "耶稣" ∧ has pray "我已经立我的君" = false := by decide

theorem adoption :
    has sent "神差他独生子" ∧ has confession "凡认耶稣为神儿子的" ∧
    has confession "独生子" = false ∧ has becomes "父独生子的荣光" ∧
    has appointed "差遣他的儿子" ∧ has children "得着儿子的名分" := by decide

theorem masked :
    [dead,delay,prayer,aim,call,endOfScene,supper].any
      (fun t => has t "基督" || has t "弥赛亚" || has t "受膏") = false := by decide

end Basis.Deed.Text
