import Logos.Logic

/- Generated from data/论证/05_Prophets.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- P01 · 受苦仆人与医治的读法
   接受彼得前书对仆人的基督论识别后，受伤使人得医治的述语落在基督身上。
   A = 以赛亚描述的仆人受伤使“我们”得医治
   B = 把这名仆人识别为基督
   C = 在此解释中基督的受苦与我们得医治相联
   经 ISA 53:4-5  A  先保留诗句中未以名字标明的指称。
   释 1PE 2:21-23, ACT 8:32-35  B  依据使徒传统将受苦者指向耶稣。
   释   ((A ∧ B) → C)  同一对象容许把这个述语传递给所识别的人。
   目标经节不进入前提。该推导不排除以赛亚书的其他历史解释，也不保证每项疾病立即痊愈。
-/
def P01 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem P01_audit : Audited P01 :=
  certify P01 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- P02 · 新约、内在律法与赦罪
   在耶利米所说的新约应许内，律法内在化与罪得赦免并存。
   A = 属于应许所指的新约群体
   B = 在那些日子以后与主立此约
   C = 律法写在心上
   D = 罪孽得到赦免
   经 JER 31:31-32  (A → B)  应许的对象和约的性质。
   经 JER 31:33  (B → C)  内在律法的应许。
   经 JER 31:34  (B → D)  不再记念罪恶的应许。
   保留耶利米原文的以色列家、犹大家称谓，不从这里推出任何群体被取代。
-/
def P02 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2)),
  (.arrow (.atom 1) (.atom 3))
], (.arrow (.atom 0) (.both (.atom 2) (.atom 3)))⟩
theorem P02_audit : Audited P02 :=
  certify P02 [true, true, true, true] [
    [true, false, false, false],
    [true, true, false, true],
    [true, true, true, false]] (by decide)

/- P03 · 悲哀会持续到永远吗
   在哀歌所诉诸的应许下，今日悲伤不能推出主会永远弃绝。
   A = 经历经文所论的忧愁
   B = 仍将蒙怜悯
   C = 被永远弃绝且再无怜悯
   经 LAM 3:31-33  (A → B)  诗人诉诸主丰盛的慈爱。
   释   (B → ¬C)  再无怜悯与仍将蒙怜悯冲突。
   “终有怜悯”没有给出悲痛何时终结的日期。
-/
def P03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem P03_audit : Audited P03 :=
  certify P03 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- P04 · 新心与行动
   在这段复兴应许中，赐下新心和灵带来遵行的更新。
   A = 领受这段应许的整全更新
   B = 有神的灵住在其中
   C = 受到引导去遵行神的律例
   经 EZK 36:25-27  (A → B)  将赐新心和赐灵放回同一应许。
   经 EZK 36:27  (B → C)  在此应许中赐灵的行动与遵行相接。
   应许针对经文中的群体，未断言个体此后毫无过犯。
-/
def P04 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem P04_audit : Audited P04 :=
  certify P04 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- P05 · 即使没有获救
   三人的宣告构成反例，效忠不必以一定脱困为条件。
   A = 三人承诺在未脱困时仍不事奉别神
   B = 即使未脱困也有忠诚的承诺
   C = 所有忠诚的承诺都以必然脱困为条件
   经 DAN 3:17-18  A  把“即或不然”作为反事实承诺。
   释   (A → B)  三人提供一个承诺的见证。
   释   (C → ¬B)  全称的结果条件不允许这种承诺。
   就其表明的承诺而言。没有由后来获救倒推人人必然脱困。
-/
def P05 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 2) (.neg (.atom 1)))
], (.neg (.atom 2))⟩
theorem P05_audit : Audited P05 :=
  certify P05 [true, true, false] [
    [false, false, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- P06 · 怜悯和献祭的轻重
   按何西阿与耶稣的批评，若缺乏怜悯，单靠祭仪不能证明已经尽了应尽之义。
   A = 只保留仪式而忽略怜悯
   B = 轻忽了经文中较重的要求
   C = 已经尽了经文所说全部责任
   释 HOS 6:6, MAT 9:13  (A → B)  把优先次序读为不可让仪式代替怜悯。
   释   (B → ¬C)  有一项必要责任未尽就没有尽全责。
   没有从先知的责备推出敬拜形式自身无价值。
-/
def P06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem P06_audit : Audited P06 :=
  certify P06 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- P07 · 求告与得救
   按彼得对约珥预言的引用，在该应许中求告主名者列在获救应许内。
   A = 在这段宣告所指的日子真诚求告主名
   B = 属于约珥所说的求告者
   C = 落在得救应许之下
   释 ACT 2:16-21  (A → B)  使徒把预言应用到所宣告的日子。
   经 JOL 2:32  (B → C)  先知记述这项应许。
   没有把“求告”简化成念出音节，也未把充分条件倒转成必要条件。
-/
def P07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem P07_audit : Audited P07 :=
  certify P07 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- P08 · 公义能用节期补足吗
   若照先知斥责的方式一边庆节一边持续欺压，不能说已经做到神所要求的一切。
   A = 举行节期仍持续欺压
   B = 缺少所要求的公义
   C = 已经做到耶和华所要求的一切
   释 AMO 5:21-24  (A → B)  把公义的缺失放在礼仪受责备的上下文中。
   经 MIC 6:8  (C → ¬B)  行公义是经文列出的必要项。
   只论礼仪不足以代替公义。
-/
def P08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 2) (.neg (.atom 1)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem P08_audit : Audited P08 :=
  certify P08 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- P09 · 旁观者的位置
   对兄弟遭难而幸灾乐祸、趁机掠夺者，旁观身份不能保证无辜。
   A = 处在先知所谴责的以东行为之中
   B = 触犯不可幸灾乐祸、掠夺的具体要求
   C = 不能仅以旁观者身份主张无辜
   经 OBA 1:11-14  (A → B)  具体过错属于谴责的内容。
   释   (B → C)  旁观这一描述不能消去已经实施的过错。
   俄巴底亚针对以东的行动，路加的祭司和利未人没有被指为掠夺者。
-/
def P09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem P09_audit : Audited P09 :=
  certify P09 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- P10 · 约拿与那鸿所写的尼尼微
   从一次蒙怜悯和一次受审判，能否断定同一群体在完全相同条件与时间下同时被赦免和定罪？
   A = 约拿记中尼尼微悔改后所宣告的灾没有降下
   B = 那鸿书有针对尼尼微的审判宣告
   C = 两段描述相同时间、对象和条件下的相反裁决
   经 JON 3:10  A  叙事写到转离恶道。
   经 NAM 1:1, NAM 3:1-7  B  另一卷书控诉强暴与欺骗。
   两卷书的叙事条件须先对齐。城市同名本身没有给出时间、行为与对象的同一性。
-/
def P10 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem P10_open : Open P10 :=
  certify_open P10 [true, true, true] [true, true, false] (by decide)

/- P11 · 喜乐要以丰收为条件吗
   哈巴谷表明的信靠容许在没有收成时仍以神为乐。
   A = 诗人设想没有收成仍以主为乐
   B = 存在不以丰收为必要条件的信靠宣告
   C = 每个这样的信靠宣告都要求先有丰收
   经 HAB 3:17-18  A  保留“虽然”与“然而”的结构。
   释   (A → B)  允许诗人作为实例。
   释   (C → ¬B)  必要条件主张排除反例。
   此处处理的是所宣告的态度，不要求每位经历苦难的人当下有同样的感受。
-/
def P11 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 2) (.neg (.atom 1)))
], (.neg (.atom 2))⟩
theorem P11_audit : Audited P11 :=
  certify P11 [true, true, false] [
    [false, false, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- P12 · 重建中的同在
   在哈该劝勉的重建场合，神与百姓同在是他们可以刚强工作的理由。
   A = 是当时受命重建的人
   B = 获赐主同在的应许
   C = 有可据以刚强工作的理由
   经 HAG 1:13-14  (A → B)  应许与受命者同在。
   经 HAG 2:4-5  (B → C)  劝勉给出同在这个理由。
   将西番雅留作平行阅读，未经论证不把两卷书化成同一场景。
-/
def P12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem P12_audit : Audited P12 :=
  certify P12 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- P13 · 谦和之王与入城
   依照福音书自己给出的对应，耶稣骑驴入城被理解为谦和君王的形象。
   A = 撒迦利亚以骑驴描写谦和君王
   B = 耶稣以福音书所说的方式骑驴进城
   C = 福音书把这次入城与谦和之王相连
   经 ZEC 9:9  A  以先知图像为比较项。
   经 MAT 21:6-9  B  采用马太的入城叙事。
   释 MAT 21:4-5  ((A ∧ B) → C)  采纳作者对先知和事件的联系。
   形象对应本身不足以排除刻意践行、文学塑造等历史解释。
-/
def P13 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem P13_audit : Audited P13 :=
  certify P13 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- P14 · 彼此诡诈与同一位父
   按玛拉基的责问，在同一盟约群体中彼此诡诈侵犯了共同的约。
   A = 双方承认同一位创造者与父
   B = 彼此行诡诈
   C = 双方负有盟约中的忠诚责任
   D = 彼此诡诈侵犯这项责任
   释 MAL 2:10  (A → C)  采用先知把共同归属与盟约责任相连的读法。
   释   ((B ∧ C) → D)  带着忠诚责任行诡诈构成违约。
   限制在先知责问的约内。共同起源单独尚不足以推出伦理义务。
-/
def P14 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 2)),
  (.arrow (.both (.atom 1) (.atom 2)) (.atom 3))
], (.arrow (.both (.atom 0) (.atom 1)) (.atom 3))⟩
theorem P14_audit : Audited P14 :=
  certify P14 [true, true, true, true] [
    [true, true, false, false],
    [true, true, true, false]] (by decide)

/- P15 · 除去刑罚与不必惧怕
   在西番雅所描写的复兴场景中，主在民中是劝勉他们不必惧怕的理由。
   A = 处于先知所指的复兴场景
   B = 主作王住在百姓中间
   C = 有经文给出的不必惧怕的理由
   经 ZEP 3:14-15  (A → B)  除去刑罚并与民同在。
   经 ZEP 3:16-17  (B → C)  劝勉由同在和拯救支持。
   按对锡安的安慰来读，未把危险从经验世界抹掉。
-/
def P15 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem P15_audit : Audited P15 :=
  certify P15 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

end Logos.Readings
