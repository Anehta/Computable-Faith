# Credo · 3 · 存在的内在结构 · 81–92

[导读](README.md) · [一同研读 (5)](lessons.md) · [经文出处 (66)](scripture.md) · [经文问答 (265)](questions.md) · [前提 (144)](premises.md) · [结论 (49)](claims.md)

简体中文 · [English](../en/book-3-3.md) · [语言索引](../../LANGUAGES.md)

阅读版沿用原书页码。图示、公式和实验请对照原版。

页码 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**排除根本没有的样本**

足够强的前提可能根本无法实现。这里另外检查至少有一台机器能给出这些读数。

Evidence.sample\_of\_pattern Evidence.lean 11

任何一张此后永远肯定的完整日历，截到任意有限长度也符合相应的观察要求。

Evidence.possible Evidence.lean 14

若 k、m 都为正，样本能出现的最低上限是 k 加上 m 与 2 中较小的数。

Evidence.useful Evidence.lean 28

样本有实例并且足以保证永久恢复，要求上限至少为 k 加 2，且小于 k 加 m。

Evidence.least\_days Evidence.lean 33

已知上限 n 不低于 k 加 2，连续看 n 减 k 加 1 个肯定日恰好是最短保证。

Evidence.every\_cut Evidence.lean 48

无论连续看多少个肯定日，只要允许 k 加 m 个状态，总还有能够推翻保证的实例。

Evidence.four Evidence.lean 53

四个状态下，两日肯定和三日肯定两组样本都能发生，只有后一组能保证永久。

## 82

**能倒推的整数时钟**

时钟每一步加一。固定零点后，不许改动步进与起点就没有别的自映射。读数判据仍可改变。

Shift.reversible Shift.lean 16

在整数线上每步加一，不会合并状态，并且每个位置都有来处。

Shift.forwards Shift.lean 19

从整数零点开始每天加一，第几天就到达对应的整数。

Shift.unbounded Shift.lean 26

整数时钟永远经过新状态，不可能给出有限的可达状态数上限。

Shift.commutant Shift.lean 32

凡是保持整数时钟步进的自映射，都等于把整条线平移固定的一段距离。

Shift.rigid Shift.lean 55

若还得保住整数零点，就连平移也只能留在原处，每个点都固定不动。

Shift.without\_origin Shift.lean 60

没有指定起点时，若性质在每种保留步进的换名下都不变，任意两点的答案都一样。

Shift.template Shift.lean 70

整数时钟和一个固定判据就能产生任意指定长度的中断，随后一直肯定。

Shift.alternative Shift.lean 77

另一个判据在无限的过去直到末个中断日都和前者相同，后来却不再肯定。

Shift.any\_horizon Shift.lean 91

任意选定一个观察截止日，总能改用一个在此之前完全一致、紧接着却转暗的判据。

Shift.unforced Shift.lean 103

固定整数时钟与起点后，仅换判据就可以实现任意一张从零开始的日历。

## 83

**看不见的起始信息**

同一个可逆步进和同一个固定判据。这次差别在起点还有一个未被前期读数揭示的开关。

Hidden.orbit Hidden.lean 18

在含有开关的状态里，前进一步只改时刻，不会擅自改动开关。

Hidden.reversible Hidden.lean 20

即使把开关也算进完整状态，这个步进仍然能逐步倒推。

Hidden.state\_at Hidden.lean 25

从某种开关位置起步，过了几天就到达相应日期，开关的位置始终相同。

Hidden.twin Hidden.lean 33

两种开关在过去直到最后一个中断日给出同样读数，以后一种持续肯定，另一种不再肯定。

Hidden.both\_gaps Hidden.lean 50

两个起点都确实符合起初肯定、随后中断的记录，不存在用矛盾前提取巧的问题。

Hidden.two\_outcomes Hidden.lean 54

同一条规律和同一个判据下，一个起点最终一直肯定，另一个连一次再肯定也没有。

Hidden.same\_full\_state Hidden.lean 61

若两个时刻的完整状态真的一样，往后走相同步数的每个读数都相同。

Hidden.externally\_distinct Hidden.lean 67

不存在同时保留每日变化和读数、又能把第一个起点送到第二个起点的转写。

## 84

**两条轨迹的合计下限**

一条日历如期永久恢复，另一条直到截止日读数相同却不永久符合。数两条轨迹合计到过的不同状态。

Diverge.mismatch Diverge.lean 16

同一台机器的两段记录若开头一样，较早的中断格不能和另一段后面的已见内部状态混同，起始格也要另查下一格。

Diverge.bad\_segment Diverge.lean 34

最终会失败的那条轨迹，在最后一个已知肯定日之前，从零开始经过的各格必须两两不同。

Diverge.aligned Diverge.lean 41

若两种起点的状态在对应时刻相遇，或坏轨迹提前接入好轨迹的持续段，就不可能如预计那样分开。

Diverge.apart Diverge.lean 53

持续轨迹前 k 加 2 格的状态，不能和另一条前 k 加 m 格里的状态共用。

Diverge.cost Diverge.lean 63

把这两批互不重叠的状态相加，同一台机器至少要容纳两倍 k 加 m 加 2 个状态。

## 85

**同一台机器能否装下两种未来**

同一条有终点的直线，两个起点，共用同一套读数。已见到至少一次恢复，是这里的关键条件。

Common.offset Common.lean 17

让两台指针走同一条直线，前面一支从第 k 加 m 格起步，走到最后一格便不再前进。

Common.persistent Common.lean 27

从前面的起点开始，正好先中断 k 格，再一直肯定。

Common.early Common.lean 36

从后面的起点开始，只要已经观察到至少一次恢复，读数就能在整个样本里和前者吻合。

Common.extinguished Common.lean 45

走到最后一个观察日的下一格，后面的指针会再次报出否定。

Common.witness Common.lean 53

这两个起点确实在同一套规律和读数下出现了所要求的分歧。

Common.budget Common.lean 62

那条直线上有两倍 k 加 m 加 2 个状态，就足够装下两条轨迹。

Common.sharp Common.lean 72

在见过恢复的前提下，共用机器能产生这种分歧，恰好要求至少两倍 k 加 m 加 2 个状态。

Common.against\_known Common.lean 78

若已知一个起点会一直肯定且合计状态数低于分歧门槛，另一个通过样本的起点也必须符合完整日历。

Common.seven\_or\_eight Common.lean 85

两日为否又见两日为是时，共用七个状态不足以容纳这两种未来，八个就可以。

## 86

**尚未见到一次恢复**

专门处理 m 等于零的情况。没有用上一页中要求 m 为正的构造强行替代。

Before.disjoint Before.lean 9

还没看见恢复时，另一条轨迹最初两格也不能与持续轨迹所需的前 k 加 2 格共用。

Before.cost Before.lean 32

把两个起点合计，至少要有 k 加 4 个完整状态才有这样的歧义。

Before.on\_time Before.lean 62

在补做的例子里，从零起步会按时到终点并停在那里。

Before.waits Before.lean 72

另一支指针从第 k 加 2 格起步，第一步先到了专设的等待格。

Before.range Before.lean 77

若不放行，另一支指针从第一步起就一直停在等待格。

Before.later Before.lean 87

若放行，另一支指针会晚一步接到原来那条通往终点的路上。

Before.different Before.lean 98

两种放行设置分别使第二支指针从此不再肯定，或比原定日期晚一天恢复。

Before.witness Before.lean 110

允许晚一天和允许不再恢复的两种例子，都只要 k 加 4 个状态就能产生分歧。

Before.zero\_boundary Before.lean 139

尚未见到恢复时，分歧有模型的精确下限就是 k 加 4。

Before.all\_lengths Before.lean 147

一次肯定也没再见到时下限为 k 加 4，已经见到时下限改为两倍 k 加 m 加 2。

## 87

**从此以后的全部读数**

一台机器有指定的起点、步进和判据。状态可辨是指未来某一日能读出不同的结果。

Observer.suffix Observer.lean 27

从走过 n 步的状态重新开始记录，读到的就是原记录从第 n 格起的那一段。

Observer.shift Observer.lean 32

从某个状态走一步再开始读，恰好删去它原来记录的第一格。

Observer.preserves Observer.lean 38

若一种转写保留步进和读数，它也会保留每个状态之后所有的读数。

Observer.agreement Observer.lean 44

再把起点也对齐之后，转写前后的整张日历完全相同。

Observer.route Observer.lean 48

保留起点和步进的转写，会把两边同一天所在的完整状态对应起来。

Observer.one\_route Observer.lean 52

若每个状态都能从起点到达，就至多有一种同时保住起点、步进和读数的转写。

Observer.into\_reduced Observer.lean 58

两边状态都可达且目标一侧可用未来区分时，相同记录给出唯一覆盖整个目标系统的转写。

## 88

**怎样去掉看不见的差别**

把每个状态换成从那里开始的整条未来记录。不同记录给出最少所需的可辨状态，未必揭示所有内部状态。

Minimal.reconstruction Minimal.lean 10

两台都已去掉多余状态的机器给出相同记录，恰好等于存在唯一的完整结构配对。

Minimal.path Minimal.lean 34

用日历的后续片段当状态，走 n 步就得到从第 n 格开始的片段。

Minimal.actual Minimal.lean 44

用后续片段搭成的机器逐日读出的日历，恰好就是拿来搭机器的原日历。

Minimal.reduced Minimal.lean 50

这些片段都能到达，任意两个不同片段迟早有一格读数不同。

Minimal.compress Minimal.lean 62

若原机器里每个状态都能到达，就有唯一办法把它压到只保留可辨片段的机器上。

Minimal.tails Minimal.lean 67

精简机器的状态数不超过 n，恰好要求前 n 加 1 个后续片段中有两个相同。

Minimal.lower Minimal.lean 74

任何生成同一日历的机器所能达到的状态数上限，都不会低于精简机器所需的数。

Minimal.exact\_memory Minimal.lean 79

想用至多 n 个状态实现日历，只需检查按后续片段所造的标准机器能不能放下。

Minimal.price Minimal.lean 86

若连续中断 k 格后永久恢复且 k 为正，精简机器恰好需要 k 加 2 个状态。

Minimal.invisible Minimal.lean 95

同一张日历可以由有限台阶实现，也能由一生不停走出新位置的整数时钟实现。

## 89

**日历能提供哪个身份线索**

已经独立确定第一个位置。要辨认第二位，需分清只看有限样本和已知有人符合整张日历这两种检验。

Identify.source Identify.lean 14

若第一位的已知对照不能改变，第二个不同位置的来源必定是另一位合格者。

Identify.one\_match Identify.lean 19

两边各有三位且第一位已知时，整张对应表唯一与另外两位中恰有一人合格等价。

Identify.detect Identify.lean 48

每条轨迹状态数低于观察门槛时，样本中仅一人合格就等同于只有一张符合完整日历的对应表。

Identify.known\_source Identify.lean 56

若已知只有一位符合完整日历且两人合计状态不足以隐藏分歧，样本也只能选中这一位。

Identify.zero\_known Identify.lean 63

若尚未观察到恢复，在同样已知唯一符合者时，合计低于 k 加 4 个状态也能从样本辨认它。

Recognition.fits Recognition.lean 16

给两位候选安排同一系统里的两个起点，就能把两条轨迹的共同上限用在三人例子里。

Recognition.distinguishes Recognition.lean 25

在有分歧的轨迹对里，恰有一人符合全部日历，却无法靠有限样本唯一辨认。

Recognition.sharp Recognition.lean 39

已知恰有一名完整符合者时，有限观察必能辨认他的准确上限，取决于是否已见过首次恢复。

Recognition.demo\_small Recognition.lean 58

具体演示里，从任何一位的起点出发都至多经过四种完整状态。

Recognition.demo\_sample Recognition.lean 68

演示里，另外两位中仅一位符合前两日为否、第三日至第五日为是。

Recognition. demo\_identifies Recognition.lean 75

在该示例中，给定第一位和不同的第二个位置，有限样本便能唯一确定整张合格对照表。

## 90

**上册原有运算与第 8 项**

以下对照单独导入前两册。这里把本册的单值运算与上册生成系统比较，并检查三个名字能否仅由运算确定。

Calibration.number Comparison.lean 14

新旧两册写“恰好三位”所用的表达不同，逐项检验后两者完全等价。

Calibration.generation Comparison.lean 23

上册的反照和生成条件足以保证其中的配对运算满足本册的交换和任意换名要求。

Calibration.all\_choices Comparison.lean 37

本册运算配上任意两位不同的起点和对应者，都能补出符合上册生成要求的系统。

Calibration.forget\_origin Comparison.lean 50

若不止一位，忘掉上册的起点与反照后，剩余运算满足的条件恰好就是本册这两条。

Calibration.built\_in Comparison.lean 60

上册的解释结构在定义中已有生成条件，它所附带的运算自动满足新规则。

Calibration.eight Comparison.lean 63

从上册第 8 项可读出父、耶稣、圣灵互异并覆盖所论的三位。

Calibration.named\_points Comparison.lean 67

在第 8 项给定的角色解释下，原来的组合运算用于父和耶稣，得到剩下那一位。

Calibration.every\_eighth Comparison.lean 76

把新模型中两位分别指定对应父和耶稣后，第三位的对应和整个配对表就唯一。

Calibration.no\_second Comparison.lean 82

若只指定父，即使完整保留运算，另一位仍有对应耶稣和不对应耶稣两种配法。

## 91

**第 17 项中的每日读数**

只比上册模型中从死亡日开始的那一列人的生命读数。上册的解释已附带恢复后持续的条件。

Calibration.Days.clock Comparison.lean 100

死亡当天算第一日，旧第三日起持续为真的记录，加上初始肯定才是新样式。

Calibration. Days.projection Comparison.lean 115

上册第 17 项及 31 项模型能对上的这一列，加上初始肯定，恰好从第三日起持续肯定。

Calibration. Days.admissible Comparison.lean 121

某个固定读法能带着第零日对上旧模型的一列日历，恰好要求第二日的完整状态不再出现。

Calibration.Days.same\_law Comparison.lean 128

只要前两日否定的记录可行，固定规律仍不能迫使所有合格读法都和第 17 项的日历相符。

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

若一步不合并状态，又读出了含第零日和第 17 项的日历，就不能有有限的状态数上限。

Calibration. Days.hidden\_state Comparison.lean 139

同一规律和读法下，过去完全相同的两个开关位置，一个可与 31 项模型的日历对齐，另一个连第 17 项的日历也不符合。

Calibration.Days.enough Comparison.lean 148

至多四种状态时，样本通过到第五日就能找到一个 31 项模型与这一列记录相符。

Calibration. Days.insufficient Comparison.lean 152

第三日和第四日都亮的四格转盘，无法对上旧第 17 项的完整日历。

Calibration. Days.arbitrary\_length Comparison.lean 160

没有状态上限时，任意多日的肯定记录都有两种延续，一种匹配那一列，另一种不匹配。

## 92

**把身份与日历一起比**

仍然只比一处身份和一列日历。旧模型满足全部 31 项，不等于和它对上这两处的其他资料也证明了全部 31 项。

Calibration.Joint.dated Comparison.lean 182

对一个已经满足第 17 项的特定旧模型，本册日历样式等于第零日为真且死后逐日吻合。

Calibration. Joint.coordinate Comparison.lean 188

固定旧模型的日历条件后，同时比第一位和每日记录，等价于新工程的两位置匹配条件。

Calibration. Joint.identification Comparison.lean 195

若旧模型满足 31 项且每条轨迹最多四种状态，唯一符合样本者恰好给出唯一的单列身份对照。

Calibration. Joint.actual\_example Comparison.lean 201

真实编译的旧模型中确有一例，能和本册演示在第一位与一列日历上作唯一对照。

Calibration. Joint.same\_record Comparison.lean 210

改变指定候选的隐蔽开关，所有人直到第二日的记录仍然相同。

Calibration.Joint.detected Comparison.lean 222

三人之一已对准第一位时，打开另一位的开关可以获得唯一符合旧模型这两项信息的对应。

Calibration.Joint.nobody Comparison.lean 236

关闭开关的系统里，无论挑谁，所得死后日历都无法对上上册的第 17 项。

Calibration. Joint.all\_structure Comparison.lean 241

三人运算、第一位、规律、判据和前两日都相同，第三日的差别能让一边唯一匹配，另边无法匹配。

页码 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[少量公理与教义](book-4-1.md#1)

[导读](README.md) · [一同研读 (5)](lessons.md) · [经文出处 (66)](scripture.md) · [经文问答 (265)](questions.md) · [前提 (144)](premises.md) · [结论 (49)](claims.md)
