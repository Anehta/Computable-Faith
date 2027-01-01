import Basis.Letters
import Basis.Shepherds
namespace Basis.Outcomes.Text
open Letters
set_option maxHeartbeats 14000000
set_option maxRecDepth 13200

/- Literal controls. In particular an explanation given by
the narrator and a reported clarification by the speaker are
not silently treated as the same event. -/
def sleep := "耶稣说了这话，随后对他们说：「我们的朋友拉撒路睡了，我去叫醒他。」" -- JHN 11:11
def guess := "门徒说：「主啊，他若睡了，就必好了。」" -- JHN 11:12
def mistake := "耶稣这话是指着他死说的，他们却以为是说照常睡了。" -- JHN 11:13
def plainly := "耶稣就明明地告诉他们说：「拉撒路死了。" -- JHN 11:14
def leave := "我没有在那里就欢喜，这是为你们的缘故，好叫你们相信。[如今]我们可以往他那里去吧。」" -- JHN 11:15
def tomb := "耶稣到了，就知道拉撒路在坟墓里已经四天了。" -- JHN 11:17
def days := "耶稣说：「你们把石头挪开。」那死人的姊姊马大对他说：「主啊，他现在必是臭了，因为他[死了]已经四天了。」" -- JHN 11:39
def building := "耶稣回答说：「你们拆毁这殿，我三日内要再建立起来。」" -- JHN 2:19
def years := "犹太人便说：「这殿是四十六年才造成的，你三日内就再建立起来吗？」" -- JHN 2:20
def narrator := "但耶稣这话是以他的身体为殿。" -- JHN 2:21
def later := "所以到他从死里复活以后，门徒就想起他说过这话，便信了圣经和耶稣所说的。" -- JHN 2:22
def meal := "耶稣说：「我有食物吃，是你们不知道的。」" -- JHN 4:32
def discussion := "门徒就彼此对问说：「莫非有人拿什么给他吃吗？」" -- JHN 4:33
def purpose := "耶稣说：「我的食物就是遵行差我来者的旨意，做成他的工。" -- JHN 4:34
def claim := "犹太人回答说：「我们说你是撒马利亚人，并且是鬼附着的，这话岂不正对吗？」" -- JHN 8:48
def reply := "耶稣说：「我不是鬼附着的；我尊敬我的父，你们倒轻慢我。" -- JHN 8:49
def Official := "耶稣又到了加利利的迦拿，就是他从前变水为酒的地方。有一个大臣，他的儿子在迦百农患病。" -- JHN 4:46
def request := "那大臣说：「先生，求你趁着我的孩子还没有死就下去。」" -- JHN 4:49
def yourSon := "耶稣对他说：「回去吧，你的儿子活了！」那人信耶稣所说的话就回去了。" -- JHN 4:50
def living := "正下去的时候，他的仆人迎见他，说他的儿子活了。" -- JHN 4:51
def question := "他就问什么时候见好的。他们说：「昨日未时热就退了。」" -- JHN 4:52
def hour := "他便知道这正是耶稣对他说「你儿子活了」的时候；他自己和全家就都信了。" -- JHN 4:53
def vow := "彼得说：「主啊，我为什么现在不能跟你去？我愿意为你舍命！」" -- JHN 13:37
def predict := "耶稣说：「你愿意为我舍命吗？我实实在在地告诉你，鸡叫以先，你要三次不认我。」" -- JHN 13:38
def one := "那看门的使女对彼得说：「你不也是这人的门徒吗？」他说：「我不是。」" -- JHN 18:17
def two := "西门·彼得正站着烤火，有人对他说：「你不也是他的门徒吗？」彼得不承认，说：「我不是。」" -- JHN 18:25
def asked := "有大祭司的一个仆人，是彼得削掉耳朵那人的亲属，说：「我不是看见你同他在园子里吗？」" -- JHN 18:26
def three := "彼得又不承认。立时鸡就叫了。" -- JHN 18:27

theorem whoClarified :
    has sleep "拉撒路睡了" = true ∧ has guess "他若睡了" = true ∧
    has mistake "却以为是说照常睡了" = true ∧ has plainly "明明地告诉他们" = true ∧
    has plainly "拉撒路死了" = true ∧ has leave "我没有在那里" = true ∧
    has tomb "在坟墓里已经四天了" = true ∧ has days "因为他已经四天了" = true ∧
    has building "拆毁这殿" = true ∧ has years "四十六年" = true ∧
    has narrator "以他的身体为殿" = true ∧ has narrator "耶稣说" = false ∧
    has later "门徒就想起" = true := by decide

theorem askedAbout :
    has meal "有食物吃" = true ∧ has discussion "彼此对问" = true ∧
    has purpose "我的食物就是遵行" = true ∧ has claim "撒马利亚人" = true ∧
    has claim "鬼附着的" = true ∧ has reply "我不是鬼附着的" = true ∧
    has reply "撒马利亚人" = false := by decide

theorem home :
    has Official "大臣" = true ∧ has request "孩子还没有死" = true ∧
    has yourSon "你的儿子活了" = true ∧ has yourSon "未时" = false ∧
    has living "仆人" = true ∧ has question "昨日未时热就退了" = true ∧
    has hour "这正是" = true ∧ has hour "你儿子活了" = true := by decide

theorem peter :
    has vow "舍命" = true ∧ has predict "鸡叫以先你要三次不认我" = true ∧
    has one "我不是" = true ∧ has two "彼得不承认" = true ∧
    has asked "在园子里" = true ∧ has three "彼得又不承认立时鸡就叫了" = true := by decide

theorem notice :
    has Shepherds.signal "包着布卧在槽里" = true ∧ has Shepherds.found "卧在槽里" = true ∧
    has Shepherds.found "包着布" = false := by decide

def checks := [sleep,guess,mistake,plainly,leave,tomb,days,building,years,narrator,later,meal,discussion,purpose,claim,reply,Official,request,yourSon,living,question,hour,vow,predict,one,two,asked,three,Shepherds.signal,Shepherds.found]

theorem blind : checks.length = 30 ∧
    checks.any (fun s => has s "基督" || has s "弥赛亚" || has s "受膏") = false := by decide

end Basis.Outcomes.Text
