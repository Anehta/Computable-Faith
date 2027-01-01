# Credo · 3 · 存在嘅内在结构 · 81–92

[读书指南](README.md) · [一齐读 (5)](lessons.md) · [圣经段落 (66)](scripture.md) · [圣经问答 (265)](questions.md) · [前提 (144)](premises.md) · [结论 (49)](claims.md)

粤语（简体） · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [语言索引](../../LANGUAGES.md)

> 呢份译文有部分系机器翻译，可能会有错。 教人或者分享之前，请先对照原文。 用英文显示嘅地方会有 EN 标记。

呢度沿用原书页码。图解、公式同实验，请对照返原版。

页码 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**排除根本冇嘅样本**

够强嘅前提可能根本实现唔到。呢度另外查咗至少有一部机畀得出呢啲读数。

Evidence.sample\_of\_pattern Evidence.lean 11

任何一张之后永远肯定嘅完整日历，截到任何有限长度都符合相应嘅观察要求。

Evidence.possible Evidence.lean 14

如果 k、m 都系正数，样本出现得到嘅最低上限，就系 k 加上 m 同 2 之中较细嗰个数。

Evidence.useful Evidence.lean 28

样本有实例又足以保证永久恢复，要求上限至少系 k 加 2，而且细过 k 加 m。

Evidence.least\_days Evidence.lean 33

已知上限 n 唔低过 k 加 2，连续睇 n 减 k 加 1 个肯定日，啱啱系最短保证。

Evidence.every\_cut Evidence.lean 48

无论连续睇几多个肯定日，只要容许 k 加 m 个状态，始终仲有实例推翻得到保证。

Evidence.four Evidence.lean 53

四个状态之下，两日肯定同三日肯定两组样本都出现得到，得后面嗰组可以保证永久。

## 82

**可以倒推嘅整数钟**

时钟每步加一。固定零点之后，如果唔准改步进同起点，就冇其他自映射。读数判准仍然可以改。

Shift.reversible Shift.lean 16

喺整数线上面每步加一，唔会合并状态，而且每个位置都有来处。

Shift.forwards Shift.lean 19

由整数零点开始每日加一，去到第几日就到达相应嘅整数。

Shift.unbounded Shift.lean 26

整数时钟永远经过新状态，冇可能畀出有限嘅可达状态数上限。

Shift.commutant Shift.lean 32

凡系保留整数时钟步进嘅自映射，都等于将成条线平移一段固定距离。

Shift.rigid Shift.lean 55

如果仲要保住整数零点，就连平移都只可以留喺原位，每一点都固定唔郁。

Shift.without\_origin Shift.lean 60

冇指定起点嗰阵，如果一种性质喺每种保留步进嘅改名下都唔变，任何两点嘅答案都一样。

Shift.template Shift.lean 70

用整数时钟同一个固定判准，就可以产生任何指定长度嘅中断，之后一直肯定。

Shift.alternative Shift.lean 77

另一个判准由无限远嘅过去直到最后一个中断日都同前者一样，后来就唔再肯定。

Shift.any\_horizon Shift.lean 91

求其拣定一个观察截止日，总可以改用一个去到嗰日都完全一致、跟住即刻转暗嘅判准。

Shift.unforced Shift.lean 103

固定整数时钟同起点之后，净系换判准就可以实现任何一张由零开始嘅日历。

## 83

**睇唔到嘅起始资料**

同一个可逆步进、同一个固定判准。今次嘅分别系起点仲有一个早期读数冇显示出嚟嘅掣。

Hidden.orbit Hidden.lean 18

喺有开关嘅状态里面，行前一步净系改时刻，唔会擅自改动个掣。

Hidden.reversible Hidden.lean 20

就算将开关都计入完整状态，呢个步进仍然可以逐步倒推。

Hidden.state\_at Hidden.lean 25

由某个开关位置起步，过咗几日就到相应日期，个掣嘅位置由头到尾都一样。

Hidden.twin Hidden.lean 33

两种开关设定由过去到最后一个中断日都畀出同样读数，之后一种持续肯定，另一种唔再肯定。

Hidden.both\_gaps Hidden.lean 50

两个起点的确都符合最初肯定、跟住中断嘅纪录，冇靠矛盾前提取巧。

Hidden.two\_outcomes Hidden.lean 54

同一条规律同一个判准之下，一个起点最终一直肯定，另一个连再肯定一次都冇。

Hidden.same\_full\_state Hidden.lean 61

如果两个时刻嘅完整状态真系一样，之后行同样咁多步，每个读数都会相同。

Hidden.externally\_distinct Hidden.lean 67

冇一种转写可以一齐保留每日变化同读数，又可以将第一个起点送到第二个起点。

## 84

**两条轨迹加埋嘅下限**

一张日历如期永久恢复，另一张去到截止日读数都相同，但系唔会永久符合。数吓两条轨迹合埋到过几多个唔同状态。

Diverge.mismatch Diverge.lean 16

同一部机器嘅两段纪录如果开头一样，较早嘅中断格就唔可以同另一段后来见过嘅内部状态混埋。起始格亦要另外查下一格。

Diverge.bad\_segment Diverge.lean 34

最后会失败嗰条轨迹，喺最后一个已知肯定日之前，由零起经过嘅每一格都一定互不相同。

Diverge.aligned Diverge.lean 41

如果两种起点嘅状态喺对应时刻相遇，或者失败嗰条轨迹提早接入成功嗰条嘅持续段，就冇可能按预期分开。

Diverge.apart Diverge.lean 53

持续嗰条轨迹头 k 加 2 格嘅状态，唔可以同另一条头 k 加 m 格里面嘅状态共用。

Diverge.cost Diverge.lean 63

将两批唔重叠嘅状态加埋，同一部机至少要容纳到两倍 k 加 m 加 2 个状态。

## 85

**同一部机可唔可以容纳两种将来？**

同一条有终点嘅直线，两个起点，共用同一套读数。至少见过一次恢复，系呢度嘅关键条件。

Common.offset Common.lean 17

畀两支指针行同一条直线，前面嗰支由第 k 加 m 格起步，去到最后一格就唔再行前。

Common.persistent Common.lean 27

由前面个起点开始，啱啱先中断 k 格，之后一路肯定。

Common.early Common.lean 36

由后面个起点开始，只要已经观察到至少一次恢复，成个样本嘅读数就可以同前者吻合。

Common.extinguished Common.lean 45

行到最后一个观察日嘅下一格，后面支指针会再次报出否定。

Common.witness Common.lean 53

呢两个起点的确喺同一套规律同读数之下出现咗要求嘅分歧。

Common.budget Common.lean 62

嗰条直线有两倍 k 加 m 加 2 个状态，就够装得落两条轨迹。

Common.sharp Common.lean 72

已经见过恢复嘅前提下，共用机器可以产生呢种分歧，正正要求至少两倍 k 加 m 加 2 个状态。

Common.against\_known Common.lean 78

如果已知一个起点会一直肯定，而且合计状态数低过分歧门槛，另一个通过样本嘅起点都一定要符合完整日历。

Common.seven\_or\_eight Common.lean 85

两日答唔系、再见两日答系嗰阵，共用七个状态容纳唔到两种将来，八个就得。

## 86

**仲未见过一次恢复**

呢度专门处理 m 等于零嘅情况，冇硬套上一页要求 m 为正嘅构造。

Before.disjoint Before.lean 9

仲未见到恢复嗰阵，另一条轨迹最初两格都唔可以同持续轨迹所需嘅头 k 加 2 格共用。

Before.cost Before.lean 32

两个起点夹埋，至少要有 k 加 4 个完整状态先有咁嘅歧义。

Before.on\_time Before.lean 62

喺补做嘅例子，由零起步会准时去到终点，跟住停喺嗰度。

Before.waits Before.lean 72

另一支指针由第 k 加 2 格起步，第一步先去到特登设嘅等候格。

Before.range Before.lean 77

如果唔放行，另一支指针由第一步开始就一直停喺等候格。

Before.later Before.lean 87

如果放行，另一支指针会迟一步接返上原本嗰条去终点嘅路。

Before.different Before.lean 98

两种放行设定分别令第二支指针由此唔再肯定，或者比原定日期迟一日恢复。

Before.witness Before.lean 110

容许迟一日同容许唔再恢复呢两种例子，都净系要 k 加 4 个状态就产生到分歧。

Before.zero\_boundary Before.lean 139

仲未见到恢复嗰阵，分歧有模型嘅精确下限就系 k 加 4。

Before.all\_lengths Before.lean 147

一次肯定都未再见到嗰阵，下限系 k 加 4。已经见到嗰阵，下限改为两倍 k 加 m 加 2。

## 87

**由此之后嘅全部读数**

一部机器有指定嘅起点、步进同判准。状态分得开，即系将来有一日读得到唔同嘅结果。

Observer.suffix Observer.lean 27

由行咗 n 步嘅状态重新开始记录，读到嘅就系原纪录由第 n 格起嗰段。

Observer.shift Observer.lean 32

由某个状态行一步先开始读，就啱啱删走佢原本纪录嘅第一格。

Observer.preserves Observer.lean 38

如果一种转写保留步进同读数，佢亦会保留每个状态之后嘅所有读数。

Observer.agreement Observer.lean 44

连起点都对齐埋之后，转写前后成张日历完全一样。

Observer.route Observer.lean 48

保留起点同步进嘅转写，会将两边同一日所在嘅完整状态对应起嚟。

Observer.one\_route Observer.lean 52

如果每个状态都可以由起点去到，就最多得一种转写同时保住起点、步进同读数。

Observer.into\_reduced Observer.lean 58

如果两边嘅状态都去得到，目标嗰边又可以靠将来分辨，咁相同纪录就畀出唯一覆盖成个目标系统嘅转写。

## 88

**点样消除睇唔到嘅差别？**

将每个状态换成由嗰度开始嘅成段将来纪录。唔同纪录畀出最少需要嘅可辨状态，未必揭示晒所有内部状态。

Minimal.reconstruction Minimal.lean 10

两部都删走咗多余状态嘅机器畀出相同纪录，正正等于有唯一嘅完整结构配对。

Minimal.path Minimal.lean 34

用日历嘅后续片段当状态，行 n 步就得到由第 n 格开始嘅片段。

Minimal.actual Minimal.lean 44

用后续片段砌成嘅机器逐日读出嚟嘅日历，正正就系用嚟砌机嗰张原本嘅日历。

Minimal.reduced Minimal.lean 50

呢啲片段全部去得到，任何两个唔同片段迟早有一格读数唔同。

Minimal.compress Minimal.lean 62

如果原本部机器每个状态都去得到，就有唯一方法将佢压缩到净系保留可辨片段嘅机器上面。

Minimal.tails Minimal.lean 67

精简机器嘅状态数唔超过 n，啱啱要求头 n 加 1 个后续片段里面有两个相同。

Minimal.lower Minimal.lean 74

任何产生同一张日历嘅机器，佢嘅可达状态数上限都唔会低过精简机器所需嘅数。

Minimal.exact\_memory Minimal.lean 79

想用最多 n 个状态实现一张日历，净系要查用后续片段造出嚟嘅标准机器装唔装得落。

Minimal.price Minimal.lean 86

如果连续中断 k 格之后永久恢复，而且 k 系正数，精简机器就啱啱要 k 加 2 个状态。

Minimal.invisible Minimal.lean 95

同一张日历可以用有限级台阶实现，亦可以用一世不停行去新位置嘅整数时钟实现。

## 89

**日历可以提供边条身份线索？**

已经独立确定第一个位置。要认出第二位，要分清净系睇有限样本，同埋已知有人符合成张日历呢两种检验。

Identify.source Identify.lean 14

如果第一位嘅已知对照唔可以改，第二个唔同位置嘅来源就一定系另一位合格者。

Identify.one\_match Identify.lean 19

两边各有三位而且第一位已知嗰阵，成张对应表唯一，同另外两位里面啱啱有一人合格等价。

Identify.detect Identify.lean 48

每条轨迹嘅状态数低过观察门槛嗰阵，样本入面得一人合格，就等于得一张符合完整日历嘅对应表。

Identify.known\_source Identify.lean 56

如果已知得一位符合完整日历，两人合计状态又唔够隐藏分歧，样本亦只可以拣中呢一位。

Identify.zero\_known Identify.lean 63

仲未观察到恢复嗰阵，同样已知得一位符合者，如果合计低过 k 加 4 个状态，都可以由样本认出佢。

Recognition.fits Recognition.lean 16

畀两位候选者安排同一个系统里面嘅两个起点，就可以将两条轨迹嘅共同上限用喺三人例子度。

Recognition.distinguishes Recognition.lean 25

喺一对有分歧嘅轨迹里面，啱啱有一个人符合成张日历，但系冇办法净靠有限样本唯一认出佢。

Recognition.sharp Recognition.lean 39

已知啱啱有一位完全符合嗰阵，有限观察一定认得到佢嘅准确上限，要睇有冇见过首次恢复。

Recognition.demo\_small Recognition.lean 58

具体示范里面，由任何一位嘅起点出发，都最多经过四种完整状态。

Recognition.demo\_sample Recognition.lean 68

示范里面，另外两位得一位符合头两日答唔系、第三日到第五日答系。

Recognition. demo\_identifies Recognition.lean 75

喺呢个例子，畀定第一位同另一个唔同嘅第二位置，有限样本就可以唯一确定成张合格对照表。

## 90

**上册原有嘅运算同第 8 项**

以下对照会单独汇入头两册。呢度将本册嘅单值运算同上册嘅生成系统比较，再查三个名可唔可以净系由运算确定。

Calibration.number Comparison.lean 14

新旧两册写「啱啱三位」用嘅讲法唔同，逐项查过，两者完全等价。

Calibration.generation Comparison.lean 23

上册嘅反照同生成条件足以保证里面嘅配对运算符合呢册嘅交换同任意改名要求。

Calibration.all\_choices Comparison.lean 37

呢册运算配上任何两位互不相同嘅起点同对应者，都补得出一个符合上册生成要求嘅系统。

Calibration.forget\_origin Comparison.lean 50

如果唔止一位，唔计上册嘅起点同反照之后，剩低嘅运算符合嘅条件啱啱就系本册呢两条。

Calibration.built\_in Comparison.lean 60

上册嘅解释结构喺定义入面已经有生成条件，附带嘅运算自动符合新规则。

Calibration.eight Comparison.lean 63

由上册第 8 项读得出，父、耶稣、圣灵互不相同，涵盖所讲嘅三位。

Calibration.named\_points Comparison.lean 67

按第 8 项畀定嘅角色解释，将原本嘅组合运算用喺父同耶稣上面，就得到剩低嗰一位。

Calibration.every\_eighth Comparison.lean 76

指定新模型当中两位分别对应父同耶稣之后，第三位嘅对应同成张配对表就唯一。

Calibration.no\_second Comparison.lean 82

如果净系指定父，就算保留晒运算，另一位仍然有对应耶稣同唔对应耶稣两种配法。

## 91

**第 17 项入面每日嘅读数**

只比较上册模型由死亡日开始嗰栏按人性嘅生命读数。上册嘅解释已经附带恢复后持续嘅条件。

Calibration.Days.clock Comparison.lean 100

死亡嗰日计第一日，旧模型由第三日起一直为真嘅纪录，加埋最初嘅肯定先系新式样。

Calibration. Days.projection Comparison.lean 115

同上册第 17 项同 31 项模型对得上嘅呢一栏，加埋最初肯定，就啱啱由第三日起一直肯定。

Calibration. Days.admissible Comparison.lean 121

有一种固定读法可以连第零日一齐对上旧模型嘅一栏日历，啱啱要求第二日嘅完整状态唔再出现。

Calibration.Days.same\_law Comparison.lean 128

只要头两日否定嘅纪录可行，固定规律仍然迫唔到所有合格读法都同第 17 项嘅日历相符。

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

如果行一步唔合并状态，又读出一张包括第零日同第 17 项嘅日历，就唔可以有有限嘅状态数上限。

Calibration. Days.hidden\_state Comparison.lean 139

同一规律同读法之下，过去纪录完全一样嘅两个开关位置，一个同 31 项模型嘅日历对得齐，另一个连第 17 项嘅日历都唔符合。

Calibration.Days.enough Comparison.lean 148

最多得四种状态嗰阵，样本通过到第五日，就揾得到一个 31 项模型同呢栏纪录相符。

Calibration. Days.insufficient Comparison.lean 152

第三日同第四日都着灯嘅四格转盘，对唔上旧第 17 项嘅完整日历。

Calibration. Days.arbitrary\_length Comparison.lean 160

冇状态上限嗰阵，任意咁多日嘅肯定纪录都有两种延续，一种对得上嗰栏，另一种对唔上。

## 92

**将身份同日历一齐比较**

仍然只比一处身分同一栏日历。旧模型满足全部 31 项，唔等于同佢对得上呢两处嘅其他资料亦证明咗全部 31 项。

Calibration.Joint.dated Comparison.lean 182

对一个已经符合第 17 项嘅指定旧模型，本册日历式样就等于第零日为真，而且死后逐日吻合。

Calibration. Joint.coordinate Comparison.lean 188

固定旧模型嘅日历条件之后，同时比较第一位同每日纪录，等价于新工程嘅两个位置配对条件。

Calibration. Joint.identification Comparison.lean 195

如果旧模型满足 31 项，而且每条轨迹最多四种状态，唯一符合样本嗰位正正就畀出唯一嘅单栏身分对照。

Calibration. Joint.actual\_example Comparison.lean 201

实际编译过嘅旧模型入面，的确有一个例子可以同本册示范喺第一位同一栏日历上作唯一对照。

Calibration. Joint.same\_record Comparison.lean 210

改变指定候选者收埋嘅掣，所有人直到第二日嘅纪录仍然相同。

Calibration.Joint.detected Comparison.lean 222

三个人当中一位已经对准第一位嗰阵，打开另一位嘅掣，就可以得到唯一符合旧模型呢两项资料嘅对应。

Calibration.Joint.nobody Comparison.lean 236

喺闩咗掣嘅系统入面，无论拣边个，死后日历都对唔上上册第 17 项。

Calibration. Joint.all\_structure Comparison.lean 241

三人运算、第一位、规律、判准同头两日都一样，第三日嘅分别就可以令一边有唯一配法，另一边配唔到。

页码 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[少量前提同基督教教义](book-4-1.md#1)

[读书指南](README.md) · [一齐读 (5)](lessons.md) · [圣经段落 (66)](scripture.md) · [圣经问答 (265)](questions.md) · [前提 (144)](premises.md) · [结论 (49)](claims.md)
