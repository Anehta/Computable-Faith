import Logos.Logic

/- Generated from data/论证/13_Confession.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- N01 · 天地和一切可见不可见者
   按歌罗西书的全称范围，无论可见与否，受造者都不是独立于基督而来的。
   A = 是可见的受造者
   B = 是不可见的受造者
   C = 属于文中所说被造的万有
   D = 其受造与基督相联
   释   ((A ∨ B) → C)  将所论的两类纳入万有。
   经 COL 1:16  (C → D)  万有藉他造，又为他造。
   这里论受造者如何依靠基督，未用此句单独证明宇宙如何在物理上起始。
-/
def N01 : Argument := ⟨[
  (.arrow (.either (.atom 0) (.atom 1)) (.atom 2)),
  (.arrow (.atom 2) (.atom 3))
], (.arrow (.either (.atom 0) (.atom 1)) (.atom 3))⟩
theorem N01_audit : Audited N01 :=
  certify N01 [true, true, true, true] [
    [false, true, false, false],
    [false, true, true, false]] (by decide)

/- N02 · 全能是否意味着矛盾句也应为真
   称神为全能是否单靠这个称谓就能要求同一命题在同一意义上又真又假？
   A = 经文称神为全能者
   B = 该称号在语义上要求实现逻辑矛盾
   经 REV 1:8  A  只取称谓，不把一个模态逻辑的定义放进字词里。
   B 表示一种关于全能范围的哲学主张。把它当作独立命题，另须检验它能否与具体逻辑相容。
-/
def N02 : Argument := ⟨[
  (.atom 0)
], (.atom 1)⟩
theorem N02_open : Open N02 :=
  certify_open N02 [true, true] [true, false] (by decide)

/- N03 · 独生与被造是否相同
   若已接受子非受造且被称为独生，独生就不可能在此等同于受造。
   A = 子在这里被称为独生
   B = 子是受造物
   C = 在这里独生必然就意味着被造
   经 JHN 3:16-18  A  采用此中文译本的称谓。
   信 JHN 1:1-3  ¬B  接纳子与道同一及道不被造这个解释组合。
   释   (C → (A → B))  将被质疑的字义应用于该称谓。
   “非受造”这里是输入，可另查 C01 的论证和道与子的识别。经文称谓不自动完成永恒受生的形上学。
-/
def N03 : Argument := ⟨[
  (.atom 0),
  (.neg (.atom 1)),
  (.arrow (.atom 2) (.arrow (.atom 0) (.atom 1)))
], (.neg (.atom 2))⟩
theorem N03_audit : Audited N03 :=
  certify N03 [true, false, false] [
    [false, false, true],
    [true, true, true],
    [true, false, true]] (by decide)

/- N04 · 世界以先与永恒受生
   承认创世以前的荣耀和爱，是否就已形式地说明永恒受生的全部含义？
   A = 经文说子在世界未有以先与父同有荣耀
   B = 经文说父在创立世界以前爱子
   C = 已给出永恒受生的完整关系理论
   经 JHN 17:5  A  关于荣耀的祷告。
   经 JHN 17:24  B  关于先在之爱的祷告。
   先在是相关内容，关于位格来源的教义需要另作解释。
-/
def N04 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem N04_open : Open N04 :=
  certify_open N04 [true, true, true] [true, true, false] (by decide)

/- N05 · 降卑与服事的路
   按腓立比书的劝勉，效法基督的心包括放下自我夸耀与顾念他人。
   A = 愿依保罗的劝勉以基督的心为心
   B = 以他取仆人形象的降卑作榜样
   C = 应谦卑并顾念他人
   释 PHP 2:5-8  (A → B)  按相邻经文识别所给榜样。
   规 PHP 2:3-4  (B → C)  用段落开头明确提出的实践要求解释榜样。
   取伦理应用，不把降卑解释成神性在本体上消失。
-/
def N05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem N05_audit : Audited N05 :=
  certify N05 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- N06 · 母亲与所生者的身份
   若马利亚所生的是耶稣，且耶稣即所宣认的主，则称她为主的母亲具有指称根据。
   A = 马利亚是耶稣的母亲
   B = 这位耶稣就是所宣认的主
   C = 马利亚可称为这位主的母亲
   经 MAT 1:16  A  采用家谱中的母子关系。
   经 LUK 2:11, PHP 2:11  B  把这位耶稣认作主。
   释   ((A ∧ B) → C)  在同一位格的称谓间作替换。
   这关乎所生者的位格，不指她是神性本身的起源。
-/
def N06 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem N06_audit : Audited N06 :=
  certify N06 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- N07 · 第三日是见证还是算术结论
   在保罗所传的内容中，同一基督经历死亡、埋葬，并被宣告第三日复活。
   A = 所传内容包括基督受死
   B = 所传内容包括安葬和第三日复活
   C = 同一传述把受死、安葬、第三日复活归于同一基督
   经 1CO 15:3  A  报告层面的受死。
   经 1CO 15:4  B  报告层面的安葬与复活。
   释   ((A ∧ B) → C)  在同一段继续使用同一主语。
   结论严格说的是见证包含什么。没有以日数计算证明复活实际发生。
-/
def N07 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem N07_audit : Audited N07 :=
  certify N07 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- N08 · 升天与坐在右边
   若采取使徒所说的升高与坐在右边的识别，便以基督为诗篇中受尊荣的那一位。
   A = 接受彼得所说耶稣被高举
   B = 把诗中受邀坐右边者识别为基督
   C = 按这一解释，基督是诗中受尊荣者
   释 ACT 2:33-36  (A → B)  依讲论中的引诗与识别。
   经 PSA 110:1  (B → C)  诗中的邀请表明所指的尊荣。
   这里重建使徒的释经，并未把“右边”变成三维空间坐标。
-/
def N08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem N08_audit : Audited N08 :=
  certify N08 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- N09 · 再来、审判与国度
   照两段宣告合读，人子荣耀来临时的审判和其王权的延续相容。
   A = 按这里的认信进入基督荣耀来临的场景
   B = 他要召集万民施行分别
   C = 他的国没有终结
   经 MAT 25:31-33  (A → B)  人子坐在荣耀宝座上的场景。
   释 LUK 1:32-33  (A → C)  把在报信中宣告的王权应用到这位人子。
   采用福音书对人子与耶稣的同一指称，未推定末世各事件间隔。
-/
def N09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem N09_audit : Audited N09 :=
  certify N09 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- N10 · 圣灵与生命
   若那叫耶稣复活者的灵住在人里面，保罗把将来必死身体得生命也放进应许中。
   A = 这人有经文所说叫耶稣复活者的灵内住
   B = 同一赐生命的灵与他有关
   C = 他的必死身体在赐生命的应许内
   释 ROM 8:9-11  (A → B)  把该段的灵视为同一位。
   经 ROM 8:11  (A → (B → C))  按内住条件表述应许。
   此处以保罗的应许为条件。未由生命机能的事实反推圣灵的位格。
-/
def N10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.arrow (.atom 1) (.atom 2)))
], (.arrow (.atom 0) (.atom 2))⟩
theorem N10_audit : Audited N10 :=
  certify N10 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- N11 · 从父出来与圣灵的差遣
   在“从父出来”和“子要差来”之外，是否还须承认特定的永恒发出公式？
   A = 真理的灵从父出来
   B = 子要从父那里差保惠师来
   C = 仅凭前两项已确定“和子”在永恒关系中的特定公式
   经 JHN 15:26  A  发出用语。
   经 JHN 15:26  B  差遣用语。
   两个动作和时态不自动相同。本项不裁判东西方关于和子的争论。
-/
def N11 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem N11_open : Open N11 :=
  certify_open N11 [true, true, true] [true, true, false] (by decide)

/- N12 · 借先知说话
   若一段预言属于这里所描述的圣灵感动之言，就能说其人类说话者与神圣来源之说并不互斥。
   A = 是本段所说被圣灵感动的预言
   B = 有人说出这些话，同时受圣灵推动
   C = 人类说话者与该神圣来源可同时被肯定
   经 2PE 1:20-21  (A → B)  文本并提人的说话与灵的感动。
   释   (B → C)  同一个实例展示两项归属可以并存。
   只对本段规定的预言作判断，不把每一个引述者的每句话都视为神的命令。
-/
def N12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem N12_audit : Audited N12 :=
  certify N12 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- N13 · 同受敬拜的推理
   若接受圣灵完全具有同一神性和敬拜按神性归属这两项解释，便得到圣灵同受敬拜的结论。
   A = 接受圣灵与父子同具完整神性的解释
   B = 圣灵具备此处用作敬拜根据的同一神性
   C = 圣灵与父子同受敬拜
   信 ACT 5:3-4, MAT 28:19  (A → B)  同一本体是信经解释，不能从并列称谓直接得到。
   规 MAT 4:10  (B → C)  补入对完整神性的敬拜一致性。单有“只敬拜神”这个必要条件并不等价于该充分条件。
   这明确是信经式推论。保罗的祝福并未逐字说出本结论。
-/
def N13 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem N13_audit : Audited N13 :=
  certify N13 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- N14 · 教会的圣洁与使徒根基
   按以弗所书的建筑比喻，圣殿的群体有使徒先知的根基，并向圣洁住所成长。
   A = 属于以弗所书所述被建造的群体
   B = 以使徒先知为根基且基督为房角石
   C = 朝主的圣殿与神的居所成长
   经 EPH 2:19-20  (A → B)  建筑的根基。
   经 EPH 2:21-22  (A → C)  联络与建造。
   这不是每个成员无过的断言，也没有指定某种唯一的教会治理模式。
-/
def N14 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem N14_audit : Audited N14 :=
  certify N14 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- N15 · 向万族开放的群体
   若接受启示录所描绘的万族人群，便不能把得赎群体限定为单一民族。
   A = 异象中有各族各民的人
   B = 异象中的得赎者跨越族群
   C = 异象只允许单一民族属于得赎者
   经 REV 7:9-10  A  承认多族群的异象描述。
   释 REV 7:13-14  (A → B)  把所见众人与洗净衣裳者相联。
   释   (B → ¬C)  多族群反驳单一族群的排他限制。
   信经“公”的丰富含义不全等于族群的广度，异象在此只支持一个侧面。
-/
def N15 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem N15_audit : Audited N15 :=
  certify N15 [true, true, false] [
    [false, false, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- N16 · 永生与独生子的恩赐
   在约翰福音三章的应许中，信子者有不至灭亡和得永生两个相联的表述。
   A = 按经文意义信神所赐的独生子
   B = 在这应许所说的意义下灭亡
   C = 得着永生的应许
   经 JHN 3:16  (A → ¬B)  取否定面。
   经 JHN 3:16  (A → C)  取肯定面。
   采用经文的信仰前提和末世用语，不把永生解释为现今肉身免死。
-/
def N16 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 1))),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.neg (.atom 1)) (.atom 2)))⟩
theorem N16_audit : Audited N16 :=
  certify N16 [true, false, true] [
    [true, true, true],
    [true, false, false]] (by decide)

end Logos.Readings
