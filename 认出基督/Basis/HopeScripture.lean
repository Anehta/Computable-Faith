import Basis.Letters
/- The quoted edition is the local cmn-cu89s TSV. We check wording, not
truth. This file is a separate downstream test of the proposed reading. -/
namespace Basis.Hope.Text
open Basis.Letters
set_option maxHeartbeats 14000000
set_option maxRecDepth 13500

def sent := "因为我从天上降下来，不是要按自己的意思行，乃是要按那差我来者的意思行。" -- JHN 6:38
def receives := "差我来者的意思就是：他所赐给我的，叫我一个也不失落，在末日却叫他复活。" -- JHN 6:39
def wants := "因为我父的意思是叫一切见子而信的人得永生，并且在末日我要叫他复活。」" -- JHN 6:40
def place := "在我父的家里有许多住处；若是没有，我就早已告诉你们了。我去原是为你们预备地方去。" -- JHN 14:2
def withUs := "我若去为你们预备了地方，就必再来接你们到我那里去，我在哪里，叫你们也在那里。" -- JHN 14:3
def seeGlory := "父啊，我在哪里，愿你所赐给我的人也同我在那里，叫他们看见你所赐给我的荣耀；因为创立世界以前，你已经爱我了。" -- JHN 17:24
def hour := "耶稣对他们说：「父凭着自己的权柄所定的时候、日期，不是你们可以知道的。" -- ACT 1:7
def risenCloud := "说了这话，他们正看的时候，他就被取上升，有一朵云彩把他接去，便看不见他了。" -- ACT 1:9
def thisOne := "「加利利人哪，你们为什么站着望天呢？这离开你们被接升天的耶稣，你们见他怎样往天上去，他还要怎样来。」" -- ACT 1:11
def body := "然而，叫耶稣从死里复活者的灵若住在你们心里，那叫基督耶稣从死里复活的，也必借着住在你们心里的[圣]灵，使你们必死的身体又活过来。" -- ROM 8:11
def groans := "我们知道，一切受造之物一同叹息，劳苦，直到如今。" -- ROM 8:22
def wait := "不但如此，就是我们这有[圣]灵初结果子的，也是自己心里叹息，等候得着儿子的名分，乃是我们的身体得赎。" -- ROM 8:23
def firstFruit := "但基督已经从死里复活，成为睡了之人初熟的果子。" -- 1CO 15:20
def sequence := "但各人是按着自己的次序复活：初熟的果子是基督；以后，在他来的时候，是那些属基督的。" -- 1CO 15:23
def lastEnemy := "尽末了所毁灭的仇敌就是死。" -- 1CO 15:26
def imprint := "你们既听见真理的道，就是那叫你们得救的福音，也[信了]基督，既然信他，就受了所应许的圣灵为印记。" -- EPH 1:13
def down := "这圣灵是我们得基业的凭据，直等到　[神]之民被赎，使他的荣耀得着称赞。" -- EPH 1:14
def upon := "因为主必亲自从天降临，有呼叫的声音和天使长的声音，又有　神的号[吹响]；那在基督里死了的人必先复活。" -- 1TH 4:16
def men := "按着定命，人人都有一死，死后且有审判。" -- HEB 9:27
def offering := "像这样，基督既然一次被献，担当了多人的罪，将来要向那等候他的人第二次显现，并与罪无关，乃是为拯救他们。" -- HEB 9:28
def trueWord := "也要坚守我们所承认的指望，不至摇动，因为那应许我们的是信实的。" -- HEB 10:23
def creation := "我又看见一个新天新地；因为先前的天地已经过去了，海也不再有了。" -- REV 21:1
def dwelling := "我听见有大声音从宝座出来说：「看哪，　神的帐幕在人间。他要与人同住，他们要作他的子民。　神要亲自与他们同在，作他们的　神。" -- REV 21:3
def noMore := "神要擦去他们一切的眼泪；不再有死亡，也不再有悲哀、哭号、疼痛，因为以前的事都过去了。」" -- REV 21:4

theorem willRaise :
    has sent "差我来者的意思" ∧ has receives "他所赐给我的" ∧
    has receives "在末日却叫他复活" ∧ has wants "我父的意思" ∧ has wants "得永生" := by decide

theorem firstAndLast :
    has body "叫耶稣从死里复活者的灵" ∧ has body "必死的身体又活过来" ∧
    has groans "一切受造之物" ∧ has wait "身体得赎" ∧ has firstFruit "已经从死里复活" ∧
    has imprint "所应许的圣灵为印记" ∧ has down "得基业的凭据" ∧
    has trueWord "那应许我们的是信实的" ∧ has lastEnemy "仇敌就是死" := by decide

theorem sharedPlace :
    has place "为你们预备地方" ∧ has seeGlory "同我在那里" ∧ has seeGlory "看见" ∧
    has creation "新天新地" ∧ has dwelling "在人间" ∧ has dwelling "与人同住" ∧
    has noMore "不再有死亡" := by decide

theorem explicitSecond :
    has withUs "必再来接你们" ∧ has risenCloud "被取上升" ∧
    has thisOne "被接升天的耶稣" ∧ has thisOne "还要怎样来" ∧
    has upon "主必亲自从天降临" ∧ has sequence "在他来的时候" ∧
    has men "死后且有审判" ∧ has offering "一次被献" ∧
    has offering "第二次显现" ∧ has offering "为拯救他们" ∧
    has hour "日期不是你们可以知道的" := by decide

theorem brackets :
    has wait "圣灵" = false ∧ has wait "灵初结果子" ∧
    has body "圣灵" = false ∧ has imprint "圣灵" := by decide

end Basis.Hope.Text
