# Credo · 2 · 单凭存在，可以认出基督吗？ · 41–72

[读书指南](README.md) · [一齐读 (5)](lessons.md) · [圣经段落 (66)](scripture.md) · [圣经问答 (265)](questions.md) · [前提 (144)](premises.md) · [结论 (49)](claims.md)

粤语（简体） · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [语言索引](../../LANGUAGES.md)

> 呢份译文有部分系机器翻译，可能会有错。 教人或者分享之前，请先对照原文。 用英文显示嘅地方会有 EN 标记。

呢度沿用原书页码。图解、公式同实验，请对照返原版。

页码 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**「至少有几个」点样写出嚟？**

先保证数得出指定件数，再将好多个小问题组合成一张按数目查答案嘅表。

Equality.fill\_depth Spectrum.lean 43

连续要求揾多几件唔同对象，就会增加同样咁多层量词。

Equality.makes\_space Spectrum.lean 50

揾到若干个唔同对象，就知任何更短嘅名单都列唔晒佢哋。

Equality.fill\_correct Spectrum.lean 64

手上已有若干个互不相同嘅对象，仲可以揾到足够多嘅新对象，啱啱等于总容量足够。

Equality.atLeast\_correct Spectrum.lean 85

呢度写嘅「至少有咁多」呢句，的确表达咗数量下限。

Equality.capacity Spectrum.lean 88

一间房座位数目固定，坐唔坐得落指定人数，啱啱就睇人数有冇超过座位数。

Equality.sharp Spectrum.lean 98

要验「至少有下一件」，少一个就会答错。一般情况下，检查上限唔可以再降低。

Equality.word\_ok Spectrum.lean 109

将程式入面嘅「系」或者「唔系」写成逻辑句子，答案唔变。

Equality.yes\_branch Spectrum.lean 112

条件成立嗰阵，睇第一个备选答案就够。

Equality.no\_branch Spectrum.lean 117

条件唔成立嗰阵，睇第二个备选答案就够。

## 42

**边啲问题连问都问唔出？**

范围净系包括一阶逻辑、相等同冇其他含义嘅变数。加咗名、颜色或者关系就要重新研究。

Equality.profile\_correct Spectrum.lean 126

将每种数量对应嘅答案编成逐级提问。数量超过设定上限之后，就一路沿用最后嗰格嘅答案。

Equality.profile\_depth Spectrum.lean 140

呢串按数量提问嘅问题，用到嘅嵌套深度唔超过预定上限。

Equality.sizes\_only Spectrum.lean 153

喺纯相等语言里面，每句冇留空位嘅句子都可以用数量门槛嘅组合代替，有限同无限范围都适用。

Equality.spectra Spectrum.lean 165

由对象数目为零开始列出真假。纯相等句表达得到嘅，啱啱就系去到某一项之后唔再改变嘅答卷。

Equality.formula\_fixed Spectrum.lean 189

净系留一个位置等人指认，又冇额外嘅名或者关系嗰阵，整体改名唔会影响判断。

Equality. formulas\_cannot\_name Spectrum.lean 193

如果呢种公式拣中咗唯一一个对象，原本就冇可能有两个唔同对象。

Equality.no\_parity Spectrum.lean 197

冇一句固定嘅纯相等句，可以对大小系任何正整数嘅范围判断数量系咪偶数。

Equality.nat\_room Spectrum.lean 205

无论指定几多个位置，自然数里面总有足够多嘅唔同数。

Equality.no\_finiteness Spectrum.lean 209

凡系喺每一个有限非空范围都成立嘅纯相等句，喺全体自然数组成嘅无限范围亦成立。

## 43

**眼前有，同埋度度都有**

「必然」一直都系相对于畀定嘅全部可能情形。唔可以自动将眼前嘅非空搬到所有情形度。

Possibility.unavoidable Possibility.lean 21

喺每样嘢都要带埋所需条件嘅情形里面，嗰个情形有嘢存在，啱啱就等于共同源头在场。

Possibility.necessary\_iff Possibility.lean 25

每个情形都跟依赖关系嗰阵，共同源头次次都出现，啱啱就要求每种情形都非空。

Possibility. one\_necessary\_source Possibility.lean 30

喺共同源头嘅三条网络条件之上，再加每个世界非空、在场者所需嘅亦在场，就得到一位处处都喺度嘅唯一源头。

Possibility. path\_characterization Possibility.lean 42

如果所有符合依赖关系嘅名单都系有甲必有乙，咁就啱啱表示沿住依赖关系可以由甲行到乙。

Possibility. robust\_necessity Possibility.lean 46

核对晒所有符合依赖关系嘅非空名单，得共同源头系每份名单都缺唔得嘅。

Possibility. no\_modal\_shortcut Possibility.lean 59

就算眼前有嘢存在、图里面有唯一源头，只要仲容许一份空名单，就冇处处都在场嘅对象。

Possibility.shifting Possibility.lean 69

甲乙轮流出现。次次都有人，但冇一个人次次都喺度。

Possibility. common\_by\_omission Possibility.lean 82

每份名单非空，可以同时筛走两份名单各自缺席嘅人，又有一份有限名单，就一定至少有一个人从不缺席。

Possibility.endless\_loss Possibility.lean 106

不断提高整数名单嘅起点。每份都非空，可以继续筛，但每个整数迟早都会筛走。

Possibility. indistinguishable\_doubles Possibility.lean 114

就算跟足全部规定，亦可能有两个人永远一齐出现。净凭常在唔可以话得一个。

## 44

**一齐在场，点解人数仲未定？**

名单可以筛到最细，净系话我哋知留低嘅人次次都喺度。佢哋之间分唔分得开，仲要另查。

Presence.minimum Presence.lean 23

如果可以合并缺席，又有一份有限名单，就揾得到一份啱啱列齐所有常在者、冇其他人嘅名单。

Presence.iff\_minimum Presence.lean 49

有一份有限名单嗰阵，容许合并任何两份缺席资料，啱啱等价于有一份名单只列晒所有常在者。

Presence.unique\_pattern Presence.lean 55

按名单嘅各项条件，至少有一个人常在。常在者嘅出场规律得一种。

Presence.unique\_bearer Presence.lean 61

再要求任何两个唔同嘅人都可以畀某份名单分开，先保证常在者得一个。

Presence.joint\_room Presence.lean 72

喺「有一个可选对象，其余一直在场」嘅例子，总可以同时保留两份名单嘅缺席资料。

Presence.necessary\_room Presence.lean 80

呢个例子入面，除咗嗰个可以唔嚟嘅对象，其他每一位都从不缺席。

Presence.mem\_enum Presence.lean 92

生成嘅有限编号名单，的确将每个编号都列咗入去。

Presence.any\_size Presence.lean 103

想啱啱有几多人一直在场，任何正整数都做得到。就算名单有变化，出场规律仍然可以得一种。

## 45

**一条依赖关系点连成一条路？**

呢度沿箭嘴由结果追到条件。终止、分岔会合同连通，三项分别解决唔同问题。

Path.one Dependence.lean 20

直接依赖一步，都系一条依赖路径。

Path.append Dependence.lean 22

先追得到甲，再由甲追到乙，两段接埋就去到乙。

Path.along Dependence.lean 27

一项性质如果每经过一条边都保留得到，就可以沿住成条有限路径传到另一端。

Ground.pinned Dependence.lean 56

一个冇前提条件嘅点，由佢再向前追都只可以停喺自己度。

Ground.bound Dependence.lean 61

如果每种倒追都会停，就可以由任何一个位置追到某个唔再有前提嘅点。

Ground.normal Dependence.lean 72

如果倒追一定停、每次分岔仲会合到，由同一个出发点追得到嘅最终起点得一个。

Ground.transport Dependence.lean 90

如果倒追一定停而且分岔可合，唔理箭嘴方向时连得埋嘅任何两处，都会追到同一个最终起点。

Ground.one\_source Dependence.lean 100

非空、倒追一定停、分岔可合、全图连通，四项夹埋保证有唯一共同源头。

Forks.without\_contact Forks.lean 11

保留终止同分岔会合，容许两个孤立点，就可以冇共同源头。

Forks.without\_join Forks.lean 28

保留连通同终止，畀一项同时需要两项互不相干嘅条件，亦可以冇共同源头。

## 46

**有源头就一定唔可以无穷倒追？**

最终行得到同一处，同埋无论行边条路最终都会停低，两样要分清。

Ground.near\_forward Dependence.lean 106

原本顺箭嘴行得通嘅路，擦走方向之后仍然行得通。

Ground.near\_backward Dependence.lean 111

原本顺箭嘴行得通嘅路，擦走方向之后亦可以掉转行。

Ground.conditions Dependence.lean 116

有共同源头就冇完全隔绝嘅孤岛，任何一处分岔都可以喺源头会合。

Ground.exact Dependence.lean 122

喺非空而且倒追一定停嘅网络入面，有唯一共同源头同「连通而且每次分岔都会合到」一样强。

Ground.unique\_primitive Dependence.lean 126

已经有一个唔再需要前提嘅共同源头嗰阵，图里面就冇第二个独立起点。

Ground.rank Dependence.lean 129

如果每向前追一步，用自然数标出嘅层级都严格下降，追溯一定会停。

Forks.without\_stop Forks.lean 51

每个数都依赖更大嘅数。幅图连通，分岔可合，但系点追都追唔到起点。

Forks. termination\_not\_required Forks.lean 76

每一步都可以直去零，亦可以一直行向更大嘅数。咁仍然有唯一共同源头，但亦有唔会停嘅路线。

## 47

**喺记录查到啲乜？**

「查得到」净系要求有一种对应方法。冇话任何人已经学识呢个方法，亦冇话决定得到结果。

Info.readable\_iff Information.lean 35

如果两种情况产生同一讯号嗰阵，一道问题嘅答案从来唔变，就可以净系睇讯号查出答案。调返转都成立。

Info.complete\_iff Information.lean 45

讯号足以回答所有关于试验嘅是非题，当且仅当唔同试验总会畀出唔同讯号。

Info.propagate Information.lean 54

有唯一共同源头、倒追会停、下游由输入决定，就可以由源头相同一路推出全网纪录相同。

Info.source\_criterion Information.lean 63

喺上述确定性网络入面，源头足以分辨所有试验，当且仅当全网纪录合埋分得到佢哋。

Info.first\_difference Information.lean 71

如果全网真系有变化，而且下游由输入决定，得源头可以喺所有直接输入唔变嘅时候出现变化。

Info.frozen Information.lean 83

如果下游由输入决定，倒追又会停，固定共同源头就会连成个网络都固定埋。

Info.powers Information.lean 87

讯号分得开所有情形嗰阵，可以将讯号定成每个可能值，就可以实现任何可达情形嘅描述。调返转亦成立。

Info.signal\_not\_control Information.lean 96

同一个显示器分得开两种情况。一个开关两种都转得到，另一个净系转到一种。睇得出唔保证做得到。

Info.internal\_limit Information.lean 106

如果每种状态只准用嚟代表一个问题，至少有一条关于状态嘅是非题呢套代码列唔到。

Info.two\_laws Information.lean 118

两点之间一条单向依赖，就可以同时满足终止、分岔可合同连通。

Info.need\_local\_law Information.lean 129

容许下游自己变嗰阵，就算源头一直唔变，所有纪录合埋仍然可以分得开两种情形。

## 48

**两个人名点样连埋一齐？**

先要求啲线索冇矛盾。每条同一人纪录都可以调返转用，亦可以沿住条链一步步传落去。

Names.rev Names.lean 25

沿住同一人嘅线索由甲行到乙，反过嚟都得。

Names.trans Names.lean 30

甲同乙沿同一人线索连得埋，乙又同丙连得埋，甲亦同丙连得埋。

Names.same Names.lean 32

如果每一条同一人线索都可信，沿住一串咁嘅线揾到嘅仍然系同一个人。

Names.conflict Names.lean 40

两团称呼之间有一条可靠嘅唔同人纪录，两边嘅人就唔可以相同。

Names.card Names.lean 48

两个称呼沿同一人线连得埋，啱啱就等于佢哋各自连得到嘅称呼名单相同。

Names.faithful Names.lean 55

如果冇冲突，就可以将每团连住嘅称呼各自分畀一个唔同嘅人，满足所有线索。

Names.consistent Names.lean 59

将所有称呼分到畀具体嘅人，啱啱要求冇一对讲明唔同人嘅称呼又畀同一人线连埋。

Names.equality Names.lean 65

唔限制可用人数、线索又相容嗰阵，净系沿同一人线行得通嘅两个称呼，先一定指同一个人。

## 49

**几时排除到另一个人？**

先问两个称呼可唔可以合埋。再睇网络入面相似嘅问题，绕唔过某个人，系咪亦排除咗其他成功嘅队伍？

Names.fuse Names.lean 71

将乙嘅编号改成甲嘅编号之后，甲同乙就得到同一个编号。

Names.changed Names.lean 73

净系合并两组编号，原本唔同而家相同嘅编号只可以来自呢两组。

Names.can\_merge Names.lean 82

如果两团之间冇任何唔同人嘅线索，将佢哋合埋当同一个人仍然符合所有已知条件。

Names.inequality Names.lean 92

线索相容嗰阵，两个称呼一定指唔同人，当且仅当两团之间至少有一条唔同人嘅线索。

Names.undecided Names.lean 98

如果既冇同一人嘅链，亦冇唔同人嘅证据，就可以构造一份同一人嘅安排，同一份唔同人嘅安排。

Names.elimination Names.lean 104

如果名单真系列齐所有人，而且其他候选人都已经排除，就可以锁定剩低嗰位。

Network.aligns Network.lean 10

喺试验路网里面，决定守唔守得住所有路线嘅人，正正就系通往所有公开终端都一定要经过嗰个人。

Network.one Network.lean 24

将两个终端都标做人之后，仍然得一位共同必经人。

Network.both\_teams Network.lean 36

共同必经人一个人就守得住全部路线。其他人守住两个终端都可以成功。

Network.weaker Network.lean 44

有唯一共同必经人，分成两队之后都可能两边一齐成功。所以两种条件强度唔同。

## 50

**沿住路线行，边啲位置唔可以漏？**

畀一串位置画出一个准许通行嘅范围。喺里面行得通，就可以研究边啲位置系条条路都需要嘅。

Route.start Routes.lean 19

一个准许通行嘅区域里面行得完某条路，佢就一定包括起点。

Route.last Routes.lean 24

可以喺准许嘅区域里面行完全程，终点都一定喺里面。

Route.relax Routes.lean 29

放宽准许通行嘅范围，原本行得嘅路仍然行得。

Route.prepend Routes.lean 34

喺一条路前面补多一步，再将新起点加落准许范围，就接得成一条更长嘅路。

Route.append Routes.lean 38

两段路喺同一个准许范围内首尾相接，合埋都喺嗰个范围之内。

Route.plain Routes.lean 43

攞走沿途位置嘅限制，原本行得通嘅路线当然仍然行得通。

Route.paths Routes.lean 48

只要有路，准许所有位置通行嗰阵就行得通。

Route.tails Routes.lean 53

行紧一条合格路线嗰阵，由沿途每一处出发，都可以继续行到原本嘅终点。

Route.trim Routes.lean 58

删走由更早嘅出发地根本去唔到嘅位置，唔会破坏经过而家个起点嘅呢一段路。

RouteOrder.closed Routes.lean 71

如果一步一步倒追一定会停，改成每次跨过至少一步亦唔可以无限倒追。

RouteOrder.lower\_of\_ne Routes.lean 80

如果由甲追得到同佢唔同嘅乙，呢条路至少行咗一步。

RouteOrder.no\_loop Routes.lean 85

如果所有倒追都会停，就冇可能行咗几步又返到原位。

## 51

**点样畀必经点排先后？**

由收件处向源头追。如果乙回溯嗰阵一定要经过丙，咁丙就比乙更近源头，或者两者相同。

RouteOrder.antisym Routes.lean 89

如果所有倒追都会停，甲追到乙、乙亦追到甲，就只可能系同一个位置。

RouteOrder.minimal Routes.lean 95

倒追会停嗰阵，求其拣一批非空嘅候选位置，当中总有一个再向前都追唔到其他候选。

RouteOrder.self Routes.lean 108

由某点出发嘅每条路都包括佢自己。

RouteOrder.endpt Routes.lean 109

所有通往指定终点嘅路线都包括嗰个终点。

RouteOrder.transfer Routes.lean 111

如果某个必经点唔系出发点，无论第一步点行，行完仍然绕唔过佢。

RouteOrder.below Routes.lean 114

只要去到源头，就一定去得到必经点。

RouteOrder.comesAfter Routes.lean 117

去源头一定经甲，由甲去源头一定经乙，咁原本条路都一定经乙。

RouteOrder.if\_children Routes.lean 120

仲未去到源头嗰阵，如果第一步无论点拣都绕唔过某点，而家就已经绕唔过佢。

RouteOrder.compare Routes.lean 127

由同一个位置去源头嘅必经点有先后之分，求其拣两个，至少有一个系由另一个去源头嗰阵绕唔过嘅。

RouteOrder.nearest Routes.lean 142

喺一批非空嘅共同必经点里面，拣得出最接近源头嗰位，其余各位去源头都绕唔过佢。

## 52

**两两见面，几时会有一个共同嘅人？**

净系计预先标做人嘅位置。两条路可以经过同一部机器，完全冇共同经手人。

Bottleneck.flip Bottleneck.lean 25

如果甲乙两端都有同一个绕唔过嘅位置，调转两端都一样。

Bottleneck.backwards Bottleneck.lean 29

两条路嘅标记互不重叠，调转先后仍然冇重叠。

Bottleneck.consolidate Bottleneck.lean 35

如果呢边可以拣嘅每个上一步都同对面有共同必经人，当中就揾得到一个两边而家都绕唔过嘅人。

Bottleneck.advance Bottleneck.lean 48

如果双方而家冇共同必经人，未到源头嗰边至少可以向前行一步，仍然保持呢一点。

Bottleneck.lift Bottleneck.lean 55

已经揾到两条人员唔重叠嘅路，要补嗰个位置又唔会同另一条路上嘅人重叠，就可以放心补上呢一步。

Bottleneck.base Bottleneck.lean 63

一端已经系源头，双方又冇共同必经人嗰阵，可以直接拣出两条经手人互不重叠嘅路。

Bottleneck.disjoint\_routes Bottleneck.lean 70

倒追会停嗰阵，如果双方冇共同绕唔过嘅人，就揾得到两条人员完全错开嘅完整路线。

Bottleneck.pair\_iff Bottleneck.lean 92

由两个收件点各拣任何一条回溯路线都有人重叠，啱啱就表示有同一个人两边都绕唔过。

Bottleneck.common Bottleneck.lean 113

有源头、有收件点、倒追一定会停嗰阵，如果任何两条完整路线都有人重叠，就有唯一一位最接近源头嘅共同经手人。

Bottleneck.from\_gate Bottleneck.lean 130

一旦有个人条条路线都要经过，求其拣两条路线当然都遇到佢。

Bottleneck.criterion Bottleneck.lean 133

按畀定嘅路网条件，查任何两条路啲人有冇重叠，等价于查有冇唯一一位最接近源头嘅共同经手人。

Bottleneck.failure Bottleneck.lean 139

如果网络里面揾唔到一个所有路线都绕唔过嘅人，就拣得到两条经手人完全唔重叠嘅路。

## 53

**由收到嘅差别追到发送嗰边**

将所有接收者嘅讯息放埋一齐。如果输入决定输出，输出唔同就可以倒查到上游有一处分别。

Transmission.trace\_change Transmission.lean 22

喺下游由输入决定嘅网络里面，如果收件处纪录有分别，就可以沿一条处处有分别嘅路倒追到源头。

Transmission. carries\_difference Transmission.lean 40

下游分得清两次试验嗰阵，每一个必经岗位嘅纪录亦一定要分得清呢两次试验。

Transmission.clarity Transmission.lean 46

如果收件纪录分得清所有情况，任何共同必经岗位嘅纪录都足以分清全部情况。

Transmission.source\_clear Transmission.lean 54

如果收件纪录分得清所有情况，源头嘅纪录亦足以分清全部情况。

Transmission.read\_together Transmission.lean 58

喺指定条件下，源头同共同岗位可以凭纪录答同一批关于试验嘅是非题。

Transmission.source Transmission.lean 91

喺完整网络条件下，有唯一一个共同源头。佢喺每种情形都出现，纪录足以分清所有试验。

Transmission.channel Transmission.lean 97

对呢种源头，有唯一一个最接近佢嘅共同人员岗位。呢个岗位同源头位置唔同，但系分得开嘅试验一样多。

Transmission.combined Transmission.lean 104

将两条推论放喺同一个网络入面，可以同时确定唯一共同源头同最接近佢嘅共同经手岗位。

Transmission.no\_visibility Transmission.lean 111

如果下游纪录分唔清所有试验，就会有例子系源头分得清、必经岗位就分唔清。

## 54

**无限咁多人点样合并名单？**

先讨论一个一般嘅数学方法。每次加一个人，再容许合并任何一串互相包含嘅名单。

Chain.le\_self Chain.lean 26

一份名单上面嘅人当然全部喺份名单里面。

Chain.antisym Chain.lean 28

两份名单互相包含，列出嘅就系同一班人。

Chain.trans Chain.lean 31

甲名单嘅人全部喺乙里面，乙名单嘅人全部喺丙里面，咁甲名单嘅人亦全部喺丙里面。

Chain.member Chain.lean 34

将几份名单嘅人合埋，每份原本嘅名单都包含喺总名单里面。

Chain.extend Chain.lean 50

加多一个拣中嘅人，唔会删走名单上原本嘅人。

Chain.compareWith Chain.lean 52

同一个符合逐步加入条件嘅阶段比较，其他阶段一系唔大过佢，一系已经包含佢嘅下一步。

Chain.tight Chain.lean 72

按指定方法形成嘅每个阶段，都符合逐步加入嘅条件。

Chain.tower Chain.lean 102

按指定方法逐步扩大嘅名单可以互相比较，任何两份入面一定有一份包含另一份。

Chain.top Chain.lean 108

每次仲有漏咗嘅人，就拣一个新人，再容许合并一层套一层嘅名单，最后就覆盖得到所有人。

Chain.induction Chain.lean 120

一项性质喺空名单成立，加任何一个人仲成立，合并一层套一层嘅名单又成立，咁全体名单都有呢项性质。

## 55

**三条表决要求合埋有几强？**

三条要求系多一票唔会坏事、全体反转投票结果都反转，同埋方表逐行同逐栏汇总得到同一答案。

Selection.endpoints Selection.lean 31

如果多一票唔会坏事，全体反转投票又会令结果反转，冇人赞成就失败，全部人赞成就通过。

Selection.exclusive Selection.lean 36

按呢两条要求，两队互不重叠嘅人唔可以各自单独令议案通过。

Selection.no\_split Selection.lean 40

三条表决规则都成立嗰阵，两队单独过唔到关嘅人，夹埋都过唔到关。

Selection.chain\_limit Selection.lean 68

一串互相包含嘅队伍，无论几长，如果队队都过唔到关，三条规则保证夹埋仍然过唔到。

Selection.single Selection.lean 86

就算有无限咁多人参加，只要符合三条规则，都有一个人可以单靠自己一票令议案通过。

Selection.individual Selection.lean 95

如果多一票唔会坏事，全体反转投票会令结果反转，有一个人单独就过到嘅话，冇佢就一定过唔到。

Selection.identity Selection.lean 106

如果总结果永远跟住甲投嘅票，又永远跟住乙投嘅票，甲乙就系同一个人。

Selection.exactly\_one Selection.lean 109

三条规则一齐保证有唯一一位决定者，总答案一直同佢个人嘅答案相同。

Selection.point\_laws Selection.lean 114

事先定好一位决定者，用佢嘅答案做总答案，的确符合三条规则。

Selection.as\_point Selection.lean 117

如果一条规则喺任何投票都总系同某个人嘅答案相同，佢同直接读取嗰一票就系同一个函数。

Selection.characterization Selection.lean 122

三条表决要求夹埋，同「总系有而且净有一个人嘅票决定结果」一样强。

Selection.no\_anonymous Selection.lean 132

如果有两个唔同嘅人，就唔可以一面满足呢三条要求，一面坚持单独交换任何两个人嘅票都唔会改变总结果。

## 56

**少一条规则，结果可以点变？**

先用几个小例子查三条条件，再分开问「所有人一齐得到帮助」同「每个人各自得到帮助」。

Choices.more\_mono Choices.lean 19

三个人按多数表决已经通过，加多一张赞成票唔会令佢失败。

Choices.more\_dual Choices.lean 25

三人表决将每个人嘅票都反转，多数决嘅结果亦跟住反转。

Choices.table\_result Choices.lean 33

同一张三人方表，先逐行按多数汇总会通过，先逐栏按多数汇总就失败。

Choices.without\_exchange Choices.lean 36

三人多数决符合头两条要求。少咗行列交换呢条，整体结果唔一定由一个人决定。

Choices.without\_dual Choices.lean 46

只要有一个人赞成就通过。呢个做法符合单调同行列交换，但唔保证反转啲票结果就反转，所以亦唔一定要听某一个人。

Choices.without\_mono Choices.lean 62

永远攞某一票嘅反面，可以反转、可以交换次序，但系唔符合多一票唔会坏事，结果亦冇照抄任何一个人嘅票。

Choices.common Choices.lean 82

如果全体成功嘅规则符合三项要求，每个受益者又都冇两队互不相交嘅成功队伍，就揾得到同一个人决定各人嘅成功。

Choices. joint\_can\_hide\_backups Choices.lean 99

即使全体一齐成功净系睇某个人，个别受益者仍然可能另有帮手。所以「全体」同「每个」要分开查。

## 57

**条条路都遇到边个？**

一队人成功，意思系无论行边一条完整路线，都一定遇到队里面至少一个人。

Cuts.increasing Cuts.lean 23

一队人已经守得住全部传递路线嗰阵，再加人手都守得住。

Cuts.presence Cuts.lean 28

有收件点又去到源头嗰阵，某人自己守得住每条路，啱啱等于佢系共同必经人。

Cuts.all\_or\_none Cuts.lean 40

只要一队守唔住，剩低嘅人就一定守得住。呢条要求同任何两条路都有人重叠等价。

Cuts.sole Cuts.lean 61

除咗指定嗰个人，其他人全部联手都守唔住，啱啱就表示有一条路唔会遇到任何其他经手人。

Cuts.exact\_person Cuts.lean 76

所有队伍成唔成功净系睇某个人有冇参加，啱啱要求条条路都遇到佢，而且至少有一条路得佢一个经手人。

Cuts.dual\_point Cuts.lean 89

喺倒追会停嘅有根路网里面，每次分队啱啱得一边成功，当且仅当有一个人人都绕唔过、而且有一条路净系经佢嘅人。

Cuts.coincide Cuts.lean 103

对呢类守路规则，只要每次分队啱啱得一边成功，三条表决要求就已经全部成立。

Cuts.no\_second Cuts.lean 111

如果每次分队啱啱得一边成功，就冇可能有两个唔同嘅人各自单独守得住全部路线。

## 58

**有能力帮人，同愿意帮人**

一张券有两种用法。先讲清楚能力同成本，再比较唔同计分方法会点拣。

Gift.singles Gift.lean 23

如果计分唔理任何人嘅名，任何两种得一个人受益嘅结果都应该同分。

Gift.strict\_iff Gift.lean 31

如果单人受益同分、帮多一个人总系更好，另一种安排严格好过得一个人受益，当且仅当有至少两个人受益。

Gift.capacity Gift.lean 57

符合表决条件、各人又冇独立后备队伍嗰阵，有唯一一位参加者，自己就可以令全体成功，而且所有成功队伍都需要佢。

Gift.outcome Gift.lean 74

如果关键参加者自己一个就可以令所有人受益，而佢选择放弃自己嗰份，实际受益嘅就啱啱系其余嘅人。

Gift.offered Gift.lean 78

按呢啲能力同计分前提，可以将自己嗰份好处转畀人嘅关键人得一个。要严格更好，至少要有另外两个人受益。

Gift.still\_more Gift.lean 90

畀指定嘅人额外加分，都可以保留「原本受益嘅一个都唔少，再加多一个就更好」呢条要求。

Gift.reversal Gift.lean 101

喺同样两种换领方法之下，净系畀自己嗰份额外加权就足以反转偏好，同时仍然欢迎多一个人受益。

Roster.sample Roster.lean 10

名单有足够多嘅唔同对象，就可以帮指定数量嘅编号各配一个唔同对象。

Roster.expand Roster.lean 25

如果甲里面每个人都可以对应到乙里面唔同嘅人，乙容纳到嘅唔同人数至少同甲一样多。

Roster.capacity\_of Roster.lean 29

如果所有人都可以喺有限座位里面各占唔同嘅位，就有一个准确人数，啱啱列得出咁多人，但系再多一位就唔得。

Roster.finite\_score Roster.lean 41

任何有限人数都有一种计分法，唔睇名，而且原本嘅人继续受益嗰阵，帮多一个人就更好。

Roster.test\_case Roster.lean 81

三个人嘅换领能力相同，两种都欢迎多一个人受益嘅评价方法，仍然可以对应唔应该交券有相反评价。

## 59

**分开消息嘅时间同生命嘅时间**

两次试验过去嘅输入一样，之后嘅答案唔同。另要求必经岗位只可以由本人活住嗰阵发言。

History.view\_iff History.lean 54

截至某一刻嘅两段纪录完全相同，即系每个唔迟过嗰一刻嘅时刻，纪录都一样。

History.causal History.lean 62

如果任何时刻之前嘅结果都由截至嗰个时候嘅输入决定，成段结果亦由成段输入决定。

History.lost\_signal History.lean 68

喺只准本人活住嗰阵发言嘅岗位，承担者冇生命嗰刻唔会发出讯息。

History.silent History.lean 74

如果旧纪录一致，之后成段时间承担者都冇生命，又冇人代发，咁两次试验喺呢个岗位嘅纪录仍然一致。

History.living\_window History.lean 85

如果旧输入相同，新答案有别，而分别一定经过一个只可以由活人亲自发言嘅岗位，嗰个人中间至少有一刻活住。

History.actual\_again History.lean 94

将已经确认嘅死亡同同一个人后来活住嘅时刻连起嚟，就可以得到死后曾经再活呢段时间关系。

History.same\_bearer History.lean 101

喺完整网络条件下，知道同一位必经者真系死过，又有符合本人发言限制嘅新回应，就推得到佢喺限定期内再活过。

History.next\_slot History.lean 110

如果得到嘅时间范围净系剩低紧接住嗰格，所讲嘅生命活动就发生喺呢格。

History.fresh\_origin History.lean 117

喺下游唔可以无故改变亦唔可以预知将来嘅网络里面，新答案嘅分别一定对应到源头后来出现嘅新分别。

## 60

**将预录同即时回答做成实验**

终端净系接驳到某一个传话岗位。改接线未必改变输出，所以净系睇纪录都有可能揾错必经者。

Relay.src Relay.lean 34

喺传话试验嘅接线入面，每个位置都追得返去同一个唔再依赖其他地方嘅源头。

Relay.graph Relay.lean 43

呢组接线符合追溯会停、分岔可合、全图连通三条条件。

Relay.gate Relay.lean 52

接咗去终端嗰位传话人，喺每条完整路线都绕唔过。

Relay.short Relay.lean 63

每个终端都写得出一条净系用终端、接咗线嘅人同源头三处嘅完整路线。

Relay.unique\_gate Relay.lean 69

沿最短嗰条路线核对，除咗接咗线嘅人，就唔会再有另一位所有路线都绕唔过嘅经手人。

Relay.first Relay.lean 77

呢位传话人就系最接近源头嘅共同经手人。

Relay.signal Relay.lean 91

喺指定时刻发一个讯号，就可以靠讯号纪录分辨两种输入值。

Relay.echo Relay.lean 96

如果接收唔早过发出，两次发送纪录截至某一刻冇分别，延迟送达嘅纪录亦唔会提早出现分别。

Relay.causalPast Relay.lean 106

如果发送唔迟过接收，呢套传话试验就冇用到当时仲未产生嘅输入。

Relay.laws Relay.lean 117

跟先发送、后接收或者同时发生嘅次序，传话试验的确符合列出嘅全部网络条件。

## 61

**时间差点样改变判断？**

呢组将生前记做第 0 格，死亡记做第 1 格，比较第 2 格先收到讯息嘅唔同解释。

Relay.original Relay.lean 128

试验源头喺每种情况都出现，亦可以靠纪录分清所有情况。

Relay.channel Relay.lean 131

试验入面嘅必经岗位同源头位置唔同，同时又传递咗足以分清所有情况嘅资讯。

Relay.chosen\_iff Relay.lean 135

某人系我哋要揾嘅第一位必经者，当且仅当接线实际经过佢。

Relay.timing Relay.lean 141

呢套试验要产生新回应，一定要喺原本嘅截止点之后先发送，亦要喺新期限之前或者当时收到。做到呢两点亦就够。

Relay.involved Relay.lean 170

试验入面所有人员岗位都喺同一刻输出，所以净系准活人发言，啱啱就等于所有呢啲人喺发送嗰阵都活住。

Cases.died Cases.lean 26

两份试验日历里面嘅指定人都曾经活过，第一日已经死咗。

Cases.recovered Cases.lean 30

喺呢两份日历，指定人会唔会再活住，啱啱由之后恢唔恢复嗰个掣决定。

Cases.still Cases.lean 39

冇恢复嗰份日历里面，指定人由第一日起一直冇生命。

Cases.old Cases.lean 57

预先录好嘅方案既容许后来再活，亦容许一直冇再活。两种情况都符合实验条件。

Cases.newTrial Cases.lean 62

当时先产生新答案而且本人恢复咗嘅方案，亦的确满足到完整试验条件。

Cases.late\_but\_old Cases.lean 67

预先录好再寄送嘅例子，无论等几耐都唔符合「旧纪录相同，后来答案分开」嘅新问题条件。

## 62

**一早拣好嘅剧本点样运作？**

最初发出一个编号，自动系统按编号拣出要送嘅答案。呢个构造容许任意查表，冇要求现实里面行得通。

Archive.coding Archive.lean 38

帮每条公开纪录加上统一嘅格式标记，仍然分得出原本边啲内容相同。

Archive.key\_read Archive.lean 42

每次试验用自己嘅编号，读一次呢个编号就分得开唔同试验。

Archive.read Archive.lean 47

如果公开纪录原本冇重复，加上统一发布格式之后仍然冇重复。

Archive.key\_iff Archive.lean 51

喺呢个构造里面，两次唔同试验喺源头或者关键岗位嘅纪录，只会喺发出编号之前保持相同。

Archive.causal\_iff Archive.lean 67

成套纪录可以准时发布又唔提早用将来嘅资料，啱啱要求唔同试验喺编号到达之前冇唔同输出。

Archive.laws Archive.lean 89

唔同试验有唔同纪录，编号到达之前又冇分歧嗰阵，构造出嚟嘅系统就符合传递网络嘅全部要求。

Archive.role Archive.lean 99

预先编排嘅系统仍然有合规嘅共同源头，同埋传递晒全部分辨资讯嘅必经岗位。

Archive.active Archive.lean 105

喺呢个构造里面，只要所有人交付编号嗰阵活住，之后自动发布就唔违反本人只喺活住嗰阵先发言嘅限制。

Archive.fresh\_iff Archive.lean 112

如果跟时间次序，新分别出现，当且仅当编号喺原截止点之后发出，而且公开纪录喺新期限之内有分别。

## 63

**公开记录要几长先够？**

如果冇独立限制几时拣剧本，就算原封不动保留所有公开讯息，都写得出两种相反嘅生命结局。

Archive.recordable Archive.lean 147

畀定每种试验唔同嘅公开纪录，如果一开始就可以分配编号，后来有冇恢复都可以照样送出呢啲纪录。

Archive.no\_public\_test Archive.lean 155

无论公开纪录几长，只要容许预先拣剧本，仍然可以有两张相反嘅生命日历。两张都通过网络检查。

Archive.compatible\_live Archive.lean 163

有啲迟啲先分开嘅纪录，亦可以由后来恢复咗嘅人当时回答，同时符合真正新回应嘅条件。

Archive.remove\_duplicates Archive.lean 171

将完全重复嘅公开纪录合并成一种输出，每次原本嘅试验仍然揾得返自己成段纪录。

Archive.nobody Archive.lean 184

喺一个具体嘅二人故事里面，一个人死后冇恢复，另一个人一直活住，所以冇人死后再活。

Archive.stronger\_target Archive.lean 194

只要容许预先编排，一套纪录就算经过指定嘅个人路线，都保证唔到任何要求有人死后再活嘅更强主张。

Archive.existence\_only Archive.lean 202

只要一项完整主张至少要求有人死后再活，就唔可能喺每一种非空范围同所有生命日历里面都单凭非空本身推出。

Archive.both\_signs Archive.lean 209

喺同一个非空范围，可以安排有人死后再活，亦可以安排冇任何人死后再活。

Archive.all\_logs Archive.lean 217

容许预先拣剧本又唔限制查表能力嗰阵，每组公开纪录都容许相反嘅生命结局，重复纪录都处理得到。

## 64

**同一条消息可以排除啲乜？**

固定公开纪录同固定所有位置嘅完整纪录，系两种唔同嘅检查。两者都未必确定到后来嘅生命状态。

Cases.fresh Cases.lean 70

即场回答嘅例子符合旧纪录完全相同、第二日出现唔同新回应嘅要求。

Cases.same\_visible\_history Cases.lean 73

一早录好同当时先答可以用同一套接线，所有公开终端喺所有时刻嘅纪录完全相同。

Cases.output\_is\_sensitive Cases.lean 79

就算答案可以准确反映两种唔同输入，都有可能系预先录好嘅。

Cases.both Cases.lean 86

固定人名、路线同全网讯息，仍然有一张后来活住、一张从来冇再活嘅生命日历。

Cases.even\_identified Cases.lean 94

就算进一步规定源头位置同传话岗位都由同一个人负责，预先录好嘅例子仍然容许两种相反嘅生命结局。

Cases.strong\_independence Cases.lean 100

呢啲结构条件全部加埋已经确认嘅死亡，仍然唔够保证后来活过，亦唔够保证后来一直冇活过。

Cases.stronger Cases.lean 108

如果一项更强嘅主张一定要包括指定人死后再活，上面实验嘅共同条件亦唔够保证呢项更强嘅主张。

Cases.from\_existence Cases.lean 113

喺呢个具体模型，连更强嘅实验条件都推唔出嗰类主张，就更加唔可以单靠非空推出。

Cases.next\_life Cases.lean 120

知道岗位只准嗰个人亲自发言，第一日佢已经死咗，第二日又出现真正嘅新回应，就确定到佢第二日活住。

## 65

**边日第一次活着？**

程式代答、同一个人担任两个角色、保留纪录换接线，都可以独立试验。日期仲需要上限同下限嘅根据。

Cases.realized Cases.lean 128

上面嘅条件推论有一个真系写得出嚟嘅数学例子，啲前提冇互相冲突。

Cases.machine Cases.lean 131

如果容许机器喺本人死后代发，连的确系后来先畀出嘅新回应，都保证唔到本人后来活住。

Cases.no\_identification Cases.lean 139

同样嘅完整试验、死亡同后来嘅新回应，可以由同一个人负责源头同岗位，亦可以由唔同人负责。

Cases. same\_records\_different\_gate Cases.lean 148

保留晒所有位置嘅讯息纪录，净系改接线，所有路线都要经过嘅人就可以变做另一个人。

Calendar.unique\_time Calendar.lean 19

同一次死亡之后，唔会有两个唔同日子都系首次恢复嘅日子。

Calendar.interval Calendar.lean 22

要证明某一日系首次恢复，一定要排除之前空档已经活过，又要确认到嗰日为止已经活过。两项加埋亦就够。

Calendar.third\_iff Calendar.lean 34

受死嗰日计第一日，第三日首次恢复啱啱就系第二日未活、第三日已活。

Calendar.date Calendar.lean 48

如果确定期限之前嘅日子都冇生命，到期又验到一次必须经本人嘅新回答，就确定到第一次恢复嘅日子。

Calendar.inclusive Calendar.lean 56

将死亡、第二日未活、第三日内嘅新回应同本人限制放喺同一个网络，就得到第三日首次恢复同埋死后曾经再活。

## 66

**一次新嘅回答可以限定到边一日？**

保持答案唔变，净系换生命日历。再揾出边啲格一定要写「活住」，边啲可以留空。

Calendar.dies Calendar.lean 73

构造出嚟嘅日历，无论点拣迟过第一日嘅恢复时间，第一日都符合已死嘅定义。

Calendar.when Calendar.lean 76

由指定日子开始持续恢复嘅日历，首次恢复嘅日子的确就系指定嗰日。

Calendar.test\_at Calendar.lean 84

只要恢复唔迟过发送、发送唔迟过接收，就可以喺呢类实验同时满足死亡、本人发言同传递条件。

Calendar.any\_time Calendar.lean 91

保留同一次新回答同全部发送资料唔变，第一日之后直至回答嗰日，任何一日都可以系首次恢复日。

Calendar.fixed\_data Calendar.lean 98

同样系第三日嘅回答，可以配第二日已经恢复，亦可以配第三日先恢复嘅时间表。

Calendar.actual\_third Calendar.lean 106

一个具体例子同时满足第一日死亡、第二日未活、第三日有新回答兼且首次恢复，讲明啲条件可以一齐成立。

Coverage.sound Coverage.lean 26

「本人活住先可以发言」啱啱要求将本人真系发出内容嘅每个时刻都列入活住嘅时刻。

Coverage.range Coverage.lean 31

畀定已知活住嘅时刻同容许活住嘅范围，合格日历啱啱填喺两条界线之间，仲要保留所有本人发言嘅日子。

Coverage.extremes Coverage.lean 38

只要条件有解，将活住嘅日子填到最低限或者最高限，两种填法都合格。

Coverage.complete Coverage.lean 47

无论提出几多个指定日子，要查佢哋喺所有合格日历里面系咪都成立，净系要查最低同最高两种填法。

## 67

**活动记录可以伸延几远？**

每格都问一次，同埋问过好多次、甚至问过无限咁多次，要分开比较。

Coverage.forced Coverage.lean 57

冇其他生命规律嗰阵，某日一定活住，啱啱就系因为原有嘅生命纪录或者已确认嘅本人发言。

Coverage.excluded Coverage.lean 61

限制相容嗰阵，某日一定冇生命，啱啱等于容许活住嘅范围原本就排除咗嗰日。

Coverage.after\_iff Coverage.lean 65

要保证某日之后至少又活过一次，至少要有后来一日，因为纪录或者本人发言而一定要填「活住」。

Coverage.finite\_limit Coverage.lean 74

如果独立保证同本人输出只去到某个有限日期，总可以喺更远处补一格冇生命，保证唔到永久持续。

Sequence.earlier Sequence.lean 15

如果两次试验嘅旧纪录一直相同，当然亦可以将旧纪录嘅检查点向前移，后面答案嘅分别仍然喺度。

Sequence.forever Sequence.lean 21

死亡、隔日冇生命、必经本人，同埋由第三日起日日都有真正嘅新回答，足以逐日推出由第三日起一直活住。

Sequence.past Sequence.lean 46

每种试验净系喺指定时刻发一次讯号嘅系统，全程可以只用当时已经攞到嘅资料。

Sequence.laws Sequence.lean 53

如果各次试验嘅讯号时刻互不相同，呢套单讯号安排就满足网络要求。

Sequence.base Sequence.lean 67

即使每次试验得一个讯号，亦可以同时有共同源头同传递完整资讯嘅必经岗位。

## 68

**一路有回答同生命持续**

由第三日起逐日检查，可以畀出最强嘅时间保证。确认由边个负责，仲要配合两次有重叠嘅权限纪录。

Sequence.voice Sequence.lean 74

呢组试验严格符合本人发言要求，当且仅当每个发言者喺所有可能发言嘅时刻都活住。

Sequence.ask Sequence.lean 84

将较早发讯号嗰次试验同更迟嗰次比较，可以喺前一次发讯号嗰刻验出新分别。

Sequence.repeated Sequence.lean 100

将试验安排成由第三日起，日日各有一种发讯号嘅可能，就可以逐日检验新回答。

Sequence.achieved Sequence.lean 106

呢个具体例子符合全部网络条件，第一日死亡、第二日未活，由第三日起日日都验得到新回答。

Sequence.intermittence Sequence.lean 120

第三、五、七日咁隔日有符合要求嘅新回答，就算有无限咁多次，中间某一日都仍然可以冇生命。

Identification.utterance Identification.lean 20

两次试验净系隔一格，如果旧纪录全部相同而新答案唔同，必经岗位至少喺其中一次试验嗰格真系发出咗内容。

Identification. earlier\_source Identification.lean 38

喺指定嘅确定性网络，核对全网旧纪录相同，同净系核对共同源头嘅旧纪录相同等价。

Identification.listed Identification.lean 46

如果净系名单上嘅人有资格发讯息，必经岗位喺新回应嗰格就一定要由名单入面嘅人负责。

Identification.identify Identification.lean 54

两个时段各有新回应，同一岗位一直由同一个人负责，两份资格名单得一个可能嘅共同人选，就可以认出佢。

## 69

**点样靠两次试验认出乙？**

讲完揾人嘅一般推论，再固定三名候选人逐项查。名单只讲边个有资格，仲要另行认定边个有行动。

Identification.named\_date Identification.lean 63

由网络同两次回应揾出共同岗位同承担者。另有已确认嘅死亡、第二日未活同本人限制，先推得到第三日首次恢复。

Identification. named\_series Identification.lean 81

再要求由第三日起每一格都验得到新回应，就可以对两份名单认出嘅同一个人推出生命持续。

Lists.overlap Lists.lean 38

两个时段嘅资格表都可以出现嘅人，只可以系乙。

Lists.not\_single Lists.lean 41

两份名单分别都有两个唔同嘅合格者，任何一张单独攞出嚟都冇指明唯一人选。

Lists.past Lists.lean 46

三人试验喺任何时间都冇用到将来先收到嘅资料。

Lists.laws Lists.lean 56

呢张具体嘅三人接线图的确符合所有传递条件。

Lists.pin Lists.lean 69

呢部具体设备里面，只要有人员岗位发出讯号，查接线就确定到系乙所在嘅岗位同嗰次预定嘅时刻。

Lists.access Lists.lean 79

呢部设备嘅每次本人输出都符合对应时刻嘅资格要求。

Lists.personal Lists.lean 84

固定由乙负责嗰阵，设备里面每次人员输出都发生喺相应嘅人活住嗰阵。

Lists.before Lists.lean 89

例子入面乙之前活过，第一日已经死咗，第二日仍然冇生命。

## 70

**轮班反例同上册嘅时间定义**

先验证三个人嘅具体例子，再将生命日历同上册对照。对照项会单独读入上册嘅解释。

Lists.repeated Lists.lean 92

由第三日起，每一格都有两种之前相同、后来分开嘅测试。

Lists.realized Lists.lean 110

实际构造出嚟嘅例子揾得到唯一嘅首个必经岗位，确定负责嘅人系乙，仲推得出佢第三日首次恢复、第四日仍然有生命。

Lists.continued Lists.lean 116

同一份三人实验仲符合逐日继续测试嘅条件，所以推得出由第三日起一直有生命。

Lists.relay Lists.lean 124

改做甲同丙轮更，每条讯息仍然由一个活住又有资格嘅人发出，乙就可以一直冇恢复生命。

Comparison.exact17 Comparison.lean 28

按上册已经规定嘅解释，第 17 项啱啱等价于按人性喺第三日首次恢复生命。

Comparison.transport17 Comparison.lean 36

讲明点样对齐人物同受死日之后，上册第 17 项同新日历里面嘅第三日首次恢复可以互相推出。

Comparison.pattern17 Comparison.lean 41

上册已经规定生命要持续，所以一符合第 17 项，死后每一日嘅状态都跟住确定。

Comparison.projection Comparison.lean 56

净系比较由受死日起计嘅生命日历嗰阵，对得上上册第 17 项嘅日历，亦对得上上册某个全部 31 项都成立嘅例子。呢个结论只涉及呢一栏。

Comparison.instantiates Comparison.lean 68

由第三日起一直活住嘅例子，喺时间栏对得上上册一个满足全部 31 项嘅模型。

## 71

**同上册第 17 项对照**

净系核对由受死起计嘅生命日历。上册其他条件仍然要另外畀出。

Comparison.never Comparison.lean 73

一直冇恢复嗰份日历，对唔上上册第 17 项。

Comparison.old\_independent Comparison.lean 77

同一份预录讯息同同一个人可以配两张日历，一张对得上上册完整例子嘅时间栏，另一张连第 17 项都对唔上。

Comparison. fresh\_independent Comparison.lean 87

就算已经确定有新回答同死后真系恢复咗，首次日期仍然可以唔同。一张日历符合旧模型所需嘅时间条件，另一张唔符合。

Comparison.alternative Comparison.lean 102

如果人物同时间都对好咗，另外查明第二日未活同第三日有本人新回应，就可以按原有解释推出第 17 项。

Comparison.nonvacuous Comparison.lean 111

的确有一组合格资料同时满足头先嘅额外要求，得出结论嘅原因唔系条件互相矛盾。

Comparison.complete\_time Comparison.lean 121

喺逐日有新回答等要求下，所得日历可以对上上册某个完整模型，其他栏仍然由上册嘅例子提供。

Comparison.gaps\_matter Comparison.lean 132

隔日回答嗰张日历，就算第三日首次恢复，亦满足唔到上册规定嘅持续性，所以对唔上第 17 项嘅完整解释。

Comparison.read\_day Comparison.lean 143

求其指定起算日同人物，只要对应关系真系成立，就可以喺两份日历之间核对首次恢复嘅讲法。

## 72

**返到最初嘅非空前提**

喺任何非空范围里面，如果其他数学条件唔限制生命日历，就可以构造出两种相反嘅填法。

Comparison.named\_route Comparison.lean 150

唔预先指定边个岗位起决定作用。用网络、两张资格表同新回应推出承担者同第三日首次恢复，仲要将佢独立对应到上册嘅人物。

Comparison.three\_people Comparison.lean 161

三人例子畀得出一张对得上上册第 17 项嘅日历。对得上嘅系时间栏，冇将实验入面嗰个人认定做历史上嘅耶稣。

Comparison.no\_name\_rescues Comparison.lean 171

喺冇人死后再活嘅例子里面，就算事后任拣名同日子，都揾唔到一个对得上第 17 项嘅安排。

Comparison.necessary\_part Comparison.lean 186

如果某人嘅死亡同生命日历对得上上册一个完整模型，当然亦对得上当中嘅第 17 项。

Comparison.arbitrary\_name Comparison.lean 197

畀定任何候选人，都可以令两张日历截至第二日完全相同。之后一张对得上上册完整例子嘅时间栏，另一张就拣边个都对唔上第 17 项。

Comparison.free\_background Comparison.lean 216

任何额外背景只要有非空例子，亦冇限制生命日历点填，就仍然容许上面两种相反嘅补法。

Comparison. from\_bare\_existence Comparison.lean 224

单靠非空，既保证唔到有人经历第 17 项所需嘅死亡同恢复，亦否定唔到有安排同上册完整例子嘅日历相容。

页码 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[存在嘅内在结构](book-3-1.md#1)

[读书指南](README.md) · [一齐读 (5)](lessons.md) · [圣经段落 (66)](scripture.md) · [圣经问答 (265)](questions.md) · [前提 (144)](premises.md) · [结论 (49)](claims.md)
