import Basis.Letters
namespace Basis.Jordan.Text
open Letters
set_option maxHeartbeats 12800000
set_option maxRecDepth 12900

/- The texts are observations about language only. In particular,
neither the queue of questions nor a likeness to flame supplies
a biconditional for the title. -/
def opening := "次日，约翰看见耶稣来到他那里，就说：「看哪，　神的羔羊，除去世人罪孽的！" -- JHN 1:29
def later := "这就是我曾说：『有一位在我以后来、反成了在我以前的，因他本来在我以前。』" -- JHN 1:30
def earlier := "我先前不认识他，如今我来用水施洗，为要叫他显明给以色列人。」" -- JHN 1:31
def dove := "约翰又作见证说：「我曾看见圣灵，仿佛鸽子从天降下，住在他的身上。" -- JHN 1:32
def signal := "我先前不认识他，只是那差我来用水施洗的、对我说：『你看见圣灵降下来，住在谁的身上，谁就是用圣灵施洗的。』" -- JHN 1:33
def wonder := "百姓指望[基督来]的时候，人都心里猜疑，或者约翰是基督。" -- LUK 3:15
def baptism := "约翰说：「我是用水给你们施洗，但有一位能力比我更大的要来，我就是给他解鞋带也不配。他要用圣灵与火给你们施洗。" -- LUK 3:16
def chaff := "他手里拿着簸箕，要扬净他的场，把麦子收在仓里，把糠用不灭的火烧尽了。」" -- LUK 3:17
def prayer := "众百姓都受了洗，耶稣也受了洗。正祷告的时候，天就开了，" -- LUK 3:21
def shape := "圣灵降临在他身上，形状仿佛鸽子；又有声音从天上来，说：「你是我的爱子，我喜悦你。」" -- LUK 3:22
def tongues := "又有舌头如火焰显现出来，分开落在他们各人头上。" -- ACT 2:3
def filled := "他们就都被圣灵充满，按着[圣]灵所赐的口才说起别国的话来。" -- ACT 2:4
def raised := "这耶稣，　神已经叫他复活了，我们都为这事作见证。" -- ACT 2:32
def pour := "他既被　神的右手高举，又从父受了所应许的圣灵，就把你们所看见所听见的，浇灌下来。" -- ACT 2:33
def recall := "我一开讲，圣灵便降在他们身上，正像当初降在我们身上一样。" -- ACT 11:15
def contrast := "我就想起主的话说：『约翰是用水施洗，但你们要受圣灵的洗。』" -- ACT 11:16
def hears := "约翰在监里听见基督所做的事，就打发[两个]门徒去，" -- MAT 11:2
def coming := "问他说：「那将要来的是你吗？还是我们等候别人呢？」" -- MAT 11:3
def facts := "耶稣回答说：「你们去，把所听见、所看见的事告诉约翰。" -- MAT 11:4
def healing := "就是瞎子看见，瘸子行走，长大麻风的洁净，聋子听见，死人复活，穷人有福音传给他们。" -- MAT 11:5
def finalWord := "凡不因我跌倒的就有福了！」" -- MAT 11:6

theorem sign :
    has opening "约翰看见耶稣" ∧ has later "这就是我曾说" ∧
    has earlier "我先前不认识他" ∧ has dove "我曾看见圣灵" ∧
    has dove "从天降下住在他的身上" ∧ has signal "那差我来用水施洗的对我说" ∧
    has signal "你看见圣灵降下来住在谁的身上谁就是用圣灵施洗的" ∧
    has signal "火" = false := by decide

theorem question :
    has wonder "或者约翰是基督" ∧ has wonder "基督来" = false ∧
    has baptism "比我更大的要来" ∧ has baptism "用圣灵与火给你们施洗" ∧
    has baptism "基督" = false ∧ has chaff "把糠用不灭的火烧尽了" ∧
    has prayer "耶稣也受了洗" ∧ has shape "圣灵降临在他身上" ∧
    has shape "形状仿佛鸽子" ∧ has shape "住在" = false := by decide

theorem comparison :
    has tongues "舌头如火焰" ∧ has tongues "施洗" = false ∧
    has filled "被圣灵充满" ∧ has raised "这耶稣" ∧
    has pour "从父受了所应许的圣灵" ∧ has pour "浇灌下来" ∧
    has pour "火" = false ∧ has recall "正像当初降在我们身上一样" ∧
    has contrast "你们要受圣灵的洗" ∧ has contrast "火" = false := by decide

theorem wait :
    has hears "听见基督所做的事" ∧ has coming "那将要来的是你吗" ∧
    has coming "等候别人" ∧ has facts "把所听见所看见的事告诉约翰" ∧
    has healing "瞎子看见瘸子行走" ∧ has healing "死人复活" ∧
    has finalWord "不因我跌倒" := by decide

def reports := [opening,later,earlier,dove,signal,baptism,chaff,prayer,shape,
    tongues,filled,raised,pour,recall,contrast,coming,facts,healing,finalWord]
theorem noTitle : reports.length = 19 ∧
    reports.any (fun s => has s "基督" || has s "弥赛亚" || has s "受膏") = false := by decide

end Basis.Jordan.Text
