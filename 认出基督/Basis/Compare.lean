import Basis.Clues
import Basis.Holdout

namespace Basis.Control
open Letters

def prologue := "律法本是借着摩西传的；恩典和真理都是由耶稣基督来的。" -- JHN 1:17
def purpose := "但记这些事要叫你们信耶稣是基督，是　神的儿子，并且叫你们信了他，就可以因他的名得生命。" -- JHN 20:31
def history := "耶稣基督降生的事记在下面：他母亲马利亚已经许配了约瑟，还没有迎娶，马利亚就从圣灵怀了孕。" -- MAT 1:18
def future := "他要作雅各家的王，直到永远；他的国也没有穷尽。」" -- LUK 1:33
def declared := "「故此，以色列全家当确实地知道，你们钉在十字架上的这位耶稣，　神已经立他为主，为基督了。」" -- ACT 2:36
def standing := "但司提反被圣灵充满，定睛望天，看见　神的荣耀，又看见耶稣站在　神的右边，" -- ACT 7:55
def empowered := "神怎样以圣灵和能力膏拿撒勒人耶稣，这都是你们知道的。他周流四方，行善事，医好凡被魔鬼压制的人，因为　神与他同在。" -- ACT 10:38
def cyrus := "我—耶和华所膏的塞鲁士； 我搀扶他的右手， 使列国降伏在他面前。 我也要放松列王的腰带， 使城门在他面前敞开， 不得关闭。 我对他如此说：" -- ISA 45:1
def saul := "撒母耳对扫罗说：「我不同你回去；因为你厌弃耶和华的命令，耶和华也厌弃你作以色列的王。」" -- 1SA 15:26
def kings := "耶和华对撒母耳说：「我既厌弃扫罗作以色列的王，你为他悲伤要到几时呢？你将膏油盛满了角，我差遣你往伯利恒人耶西那里去；因为我在他众子之内，预定一个作王的。」" -- 1SA 16:1
def chosen := "撒母耳就用角里的膏油，在他诸兄中膏了他。从这日起，耶和华的灵就大大感动大卫。撒母耳起身回拉玛去了。" -- 1SA 16:13
def title := "对跟随他的人说：「我的主乃是耶和华的受膏者，我在耶和华面前万不敢伸手害他，因他是耶和华的受膏者。」" -- 1SA 24:6
def handed := "再后，末期到了，那时基督既将一切执政的、掌权的、有能的都毁灭了，就把国交与父　神。" -- 1CO 15:24
def period := "因为基督必要作王，等　神把一切仇敌都放在他的脚下。" -- 1CO 15:25
def shared := "以后再没有咒诅；在城里有　神和羔羊的宝座；他的仆人都要事奉他，" -- REV 22:3

set_option maxRecDepth 16000
set_option maxHeartbeats 7000000

theorem later :
    has prologue "耶稣基督" = true ∧ has purpose "耶稣是基督" = true ∧
    has declared "立他为主为基督" = true ∧ direct history = true := by decide

theorem title_ambiguity :
    has cyrus "所膏的塞鲁士" = true ∧ has chosen "膏了他" = true ∧
    has chosen "大卫" = true ∧ has title "耶和华的受膏者" = true ∧
    has empowered "膏拿撒勒人耶稣" = true := by decide

theorem royal_risks :
    has future "他要作雅各家的王直到永远" = true ∧
    has handed "把国交与父神" = true ∧ has period "基督必要作王" = true ∧
    has shared "神和羔羊的宝座" = true ∧
    has standing "耶稣站在神的右边" = true := by decide

theorem loss :
    has saul "厌弃你作以色列的王" = true ∧
    has kings "厌弃扫罗作以色列的王" = true := by decide

end Basis.Control
