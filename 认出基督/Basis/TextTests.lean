import Basis.Letters

/-!
Textual controls only. None occurs upstream of a recognition proof.
Word presence does not decide whether a reported assurance is true,
nor does it decide how to read 'forever' or identify its subject.
-/
namespace Basis.TextTests
open Letters
set_option maxHeartbeats 6700000
set_option maxRecDepth 9000

def givenTitle := "因今天在大卫的城里，为你们生了救主，就是主基督。" -- LUK 2:11
def waiting := "在耶路撒冷有一个人，名叫西面；这人又公义又虔诚，素常盼望以色列的安慰[者]来到，又有圣灵在他身上。" -- LUK 2:25
def saying := "他得了圣灵的启示，知道自己未死以前，必看见主所立的基督。" -- LUK 2:26
def temple := "他受了[圣]灵的感动，进入圣殿，正遇见耶稣的父母抱着孩子进来，要照律法的规矩办理。" -- LUK 2:27
def arms := "西面就用手接过他来，称颂　神说：" -- LUK 2:28
def leave := "主啊！如今可以照你的话， 释放仆人安然去世；" -- LUK 2:29
def eyes := "因为我的眼睛已经看见你的救恩—" -- LUK 2:30
def hears := "众人回答说：「我们听见律法上有话说，基督是永存的，你怎么说『人子必须被举起来』呢？这人子是谁呢？」" -- JHN 12:34
def helper := "但保惠师，就是父因我的名所要差来的圣灵，他要将一切的事指教你们，并且要叫你们想起我对你们所说的一切话。" -- JHN 14:26
def sends := "但我要从父那里差保惠师来，就是从父出来真理的圣灵；他来了，就要为我作见证。" -- JHN 15:26
def people := "「你从世上赐给我的人，我已将你的名显明与他们。他们本是你的，你将他们赐给我，他们也遵守了你的道。" -- JHN 17:6
def throne := "他的政权与平安必加增无穷。 他必在大卫的宝座上治理他的国， 以公平公义使国坚定稳固， 从今直到永远。 万军之耶和华的热心必成就这事。" -- ISA 9:7
def servant := "他们必住在我赐给我仆人雅各的地上，就是你们列祖所住之地。他们和他们的子孙，并子孙的子孙，都永远住在那里。我的仆人大卫必作他们的王，直到永远。" -- EZK 37:25
def line := "他的后裔要存到永远； 他的宝座在我面前如日之恒一般，" -- PSA 89:36
def rejected := "但你恼怒你的受膏者， 就丢掉弃绝他。" -- PSA 89:38
def cut := "过了六十二个七，那受膏者必被剪除，一无所有；必有一王的民来毁灭这城和圣所，至终必如洪水冲没。必有争战，一直到底，荒凉的事已经定了。" -- DAN 9:26
def faithful := "也要坚守我们所承认的指望，不至摇动，因为那应许我们的是信实的。" -- HEB 10:23

theorem names :
    has givenTitle "救主就是主基督" = true ∧
    has waiting "名叫西面" = true ∧
    has saying "自己未死以前必看见主所立的基督" = true ∧
    has saying "耶稣" = false ∧
    has saying "西面" = false := by decide

theorem comparison :
    has temple "耶稣的父母抱着孩子" = true ∧ has arms "西面就用手接过他来" = true ∧
    has leave "释放仆人安然去世" = true ∧ has eyes "已经看见你的救恩" = true ∧
    direct temple = false ∧ direct arms = false ∧ direct leave = false ∧ direct eyes = false :=
  by decide

theorem readings :
    has hears "众人回答说" = true ∧ has hears "基督是永存的" = true ∧
    has throne "他必在大卫的宝座上" = true ∧ has throne "从今直到永远" = true ∧
    has servant "我的仆人大卫必作他们的王直到永远" = true ∧
    has line "他的后裔要存到永远" = true ∧ has rejected "你恼怒你的受膏者" = true ∧
    has cut "受膏者必被剪除" = true ∧ has faithful "应许我们的是信实的" = true := by decide

theorem narrower :
    has helper "保惠师就是父因我的名所要差来的圣灵" = true ∧
    has sends "我要从父那里差保惠师来" = true ∧
    has sends "从父出来真理的圣灵" = true ∧
    has people "你从世上赐给我的人" = true := by decide

end Basis.TextTests
