# Credo · 2 · 从存在到基督？ · 41–72

[导读](README.md) · [一同研读 (5)](lessons.md) · [经文出处 (66)](scripture.md) · [经文问答 (265)](questions.md) · [前提 (144)](premises.md) · [结论 (49)](claims.md)

简体中文 · [English](../en/book-2-2.md) · [语言索引](../../LANGUAGES.md)

阅读版沿用原书页码。图示、公式和实验请对照原版。

页码 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**“至少有几个”怎样写出来**

先保证能数出指定件数，再把许多个小问题组合成一张按数目查答案的表。

Equality.fill\_depth Spectrum.lean 43

连续要求多找几件不同对象，会增加同样多层量词。

Equality.makes\_space Spectrum.lean 50

已经找出若干不同对象，就知道任何更短的名单都无法列全它们。

Equality.fill\_correct Spectrum.lean 64

若手上已有若干互不相同的对象，还能再找出足够多的新对象，恰好等于总容量足够。

Equality.atLeast\_correct Spectrum.lean 85

这里写出的“至少有这么多”这句话，确实表达了数量下限。

Equality.capacity Spectrum.lean 88

一个有固定数目座位的房间能否坐下指定人数，恰好取决于人数是否超过座位数。

Equality.sharp Spectrum.lean 98

要检验“至少有下一件”，少一个就会答错。一般情况下，检查上限不能再降。

Equality.word\_ok Spectrum.lean 109

把程序里的“是”或“否”写成逻辑句子，答案保留不变。

Equality.yes\_branch Spectrum.lean 112

条件成立时，看第一个备选答案就够了。

Equality.no\_branch Spectrum.lean 117

条件不成立时，看第二个备选答案就够了。

## 42

**哪些问题连问也问不出来**

范围只包括一阶逻辑、相等和没有其他含义的变量。引入名字、颜色或关系就要重新研究。

Equality.profile\_correct Spectrum.lean 126

把每种数量对应的答案编成逐级提问。数量超过设定上限时，最后一格的答案就一直沿用。

Equality.profile\_depth Spectrum.lean 140

这串按数量提问的问题，所用的嵌套深度不超过预定上限。

Equality.sizes\_only Spectrum.lean 153

在纯相等语言中，每个不留空位的句子都能用数量门槛的组合代替，有限或无限范围都适用。

Equality.spectra Spectrum.lean 165

按对象数从零起列出真假。能由纯相等句表达的，恰好是到某一项之后不再改变的答卷。

Equality.formula\_fixed Spectrum.lean 189

只留一个待指认的位置，又没有额外名字或关系时，整体换名不会影响判断。

Equality. formulas\_cannot\_name Spectrum.lean 193

如果一条这样的公式选中了唯一一个对象，原来就不可能有两个不同对象。

Equality.no\_parity Spectrum.lean 197

没有一个固定的纯相等句，能对所有正整数大小的范围判断数量是否为偶数。

Equality.nat\_room Spectrum.lean 205

不管指定多少个位置，自然数中总有足够多的不同数。

Equality.no\_finiteness Spectrum.lean 209

凡是对每一个有限非空范围都成立的纯相等句，对所有自然数组成的无限范围也成立。

## 43

**眼前有和处处都有**

“必然”始终相对于给定的全部可能情形。不能把眼前的非空自动搬到所有情形里。

Possibility.unavoidable Possibility.lean 21

在每个事物都必须带上它所需条件的情形里，该情形有东西恰好意味着共同源头在场。

Possibility.necessary\_iff Possibility.lean 25

在依赖都受尊重时，共同源头出现在每一种情形，恰好需要每种情形都非空。

Possibility. one\_necessary\_source Possibility.lean 30

把共同源头的三条网络条件加上每个世界非空、在场者所需的也在场，就能得到一位每处都在的唯一源头。

Possibility. path\_characterization Possibility.lean 42

如果所有遵守依赖关系的名单，只要有甲就必有乙，那恰好说明沿依赖能从甲走到乙。

Possibility. robust\_necessity Possibility.lean 46

检查所有符合依赖关系的非空名单时，只有共同源头是每份名单都不能少的。

Possibility. no\_modal\_shortcut Possibility.lean 59

即使眼前有东西、图中有唯一源头，若还允许一份空名单，也没有每处都在的对象。

Possibility.shifting Possibility.lean 69

甲乙轮流出现。每次都有人，却没有一个人每次都在。

Possibility. common\_by\_omission Possibility.lean 82

每份名单非空，可同时去掉两份名单各自缺席的人，且有一份有限名单，就必有至少一人从不缺席。

Possibility.endless\_loss Possibility.lean 106

不断提高整数名单的起点。每份都非空，能继续筛，但每个整数迟早会被筛掉。

Possibility. indistinguishable\_doubles Possibility.lean 114

所有规定都满足时，也可能有两个人永远一起出现，不能仅凭常在就说只有一个。

## 44

**共同在场，人数为何仍不确定**

名单可以筛到最小，只说明留下的人每次都在。他们之间能否互相分开，还要另查。

Presence.minimum Presence.lean 23

如果能合并缺席并有一份有限名单，可以找到一份恰好只列了全部常在者的名单。

Presence.iff\_minimum Presence.lean 49

有一份有限名单时，允许合并任意两份缺席信息，恰好等价于有一份只列所有常在者的名单。

Presence.unique\_pattern Presence.lean 55

在各项名单条件下，至少一人常在。常在者的出场规律只有一种。

Presence.unique\_bearer Presence.lean 61

再要求任何不同两人都能被某份名单分开，常在者才被保证只有一人。

Presence.joint\_room Presence.lean 72

在“有一个可选对象，其余始终在场”的例子里，总能同时保留两份名单的缺席信息。

Presence.necessary\_room Presence.lean 80

在这个例子里，除了那个可以不来的对象，其他每一位都从不缺席。

Presence.mem\_enum Presence.lean 92

生成的有限编号名单，确实把每个编号都列了进去。

Presence.any\_size Presence.lean 103

想让恰好几个人始终在场，任何正整数都能实现。即使名单有变化，出场规律仍可只有一种。

## 45

**一条依赖怎样连成一条路**

这里沿箭头从结果追向条件。终止、分叉会合与连通三项分别解决不同问题。

Path.one Dependence.lean 20

一步直接依赖也是一条依赖路径。

Path.append Dependence.lean 22

先能追到甲，再从甲追到乙，两段接起来就能到乙。

Path.along Dependence.lean 27

一项性质如果每经过一条边都能保留，就能沿整条有限路径传到另一端。

Ground.pinned Dependence.lean 56

一个没有前提条件的点，从它再向前追只能停在自己。

Ground.bound Dependence.lean 61

如果每一种倒追都会终止，就能从任一位置追到某个不再有前提的点。

Ground.normal Dependence.lean 72

如果倒追必停、每次分叉还能会合，同一个出发点能追到的最终起点只有一个。

Ground.transport Dependence.lean 90

若倒追必停且分叉可合，忽略箭头后相连的任意两处都会追到同一个最终起点。

Ground.one\_source Dependence.lean 100

非空、倒追必停、分叉可合、全图连通这四项合起来保证唯一共同源头。

Forks.without\_contact Forks.lean 11

保留终止和分叉会合，允许两个孤立点，就可以没有共同源头。

Forks.without\_join Forks.lean 28

保留连通和终止，让一项同时需要两项互不相关的条件，也可以没有共同源头。

## 46

**有源头就一定没有无穷倒追吗**

要区分终究能走到同一处，和不管走哪条路都终究会停下。

Ground.near\_forward Dependence.lean 106

原先能沿箭头走通的路，擦掉方向以后仍可通行。

Ground.near\_backward Dependence.lean 111

原先能沿箭头走通的路，擦掉方向以后也能反着走。

Ground.conditions Dependence.lean 116

有共同源头就没有彻底隔绝的孤岛，任意一处分叉也都能在源头会合。

Ground.exact Dependence.lean 122

在非空且倒追必停的网络里，有唯一共同源头与“连通且每次分叉能会合”一样强。

Ground.unique\_primitive Dependence.lean 126

已经有一个不再需要前提的共同源头时，图中没有第二个独立的起点。

Ground.rank Dependence.lean 129

若往前追一步，自然数标出的层级就严格下降，追溯必然终止。

Forks.without\_stop Forks.lean 51

每个数都依赖更大的数。图连通，分叉能合，却永远追不到起点。

Forks. termination\_not\_required Forks.lean 76

允许每一步直接走向零，也允许一直走向更大的数。仍有唯一共同源头，却存在不停的路线。

## 47

**能从记录查到什么**

“能查到”只要求有一种对应方法。没有说任何人已学会这种方法，也没有说可以决定结果。

Info.readable\_iff Information.lean 35

若两个情况产生同一信号时，一个问题的答案从不改变，就能只看信号查出答案。反过来也成立。

Info.complete\_iff Information.lean 45

信号足以回答所有关于试验的是非题，当且仅当不同试验总给出不同的信号。

Info.propagate Information.lean 54

有唯一共同源头、倒追会停、下游由输入决定，就能从源头相同一路推出全网记录相同。

Info.source\_criterion Information.lean 63

在上述确定性网络中，源头足以区分所有试验，当且仅当全网记录合起来能区分它们。

Info.first\_difference Information.lean 71

若全网确实有变化，且下游由输入决定，只有源头能在所有直接输入不变时出现变化。

Info.frozen Information.lean 83

若下游由输入决定且倒追会停，固定共同源头会把全网也固定住。

Info.powers Information.lean 87

当信号能区分所有情形时，能把信号设成每种可能值，就能实现任一可达情形描述。反过来也成立。

Info.signal\_not\_control Information.lean 96

同一个显示器分得清两种情况。一台开关都能切到，另一台只能切到一种。看得出并不保证能做到。

Info.internal\_limit Information.lean 106

若每种状态只准充当一个问题的代码，至少有一个关于状态的是非题没被这套代码列到。

Info.two\_laws Information.lean 118

两个点之间一条单向依赖，就能同时满足终止、分叉可合和连通。

Info.need\_local\_law Information.lean 129

允许下游自己改变时，源头一直不变，所有记录合在一起依然能区分两种情形。

## 48

**两个人名怎样连到一起**

先要求线索不矛盾。每条同人记录都能反过来使用，沿着链条也能一步步传下去。

Names.rev Names.lean 25

沿着同一人的线索从甲能到乙，反过来也可以。

Names.trans Names.lean 30

甲和乙能沿同一人线索相连，乙又和丙相连，甲也和丙相连。

Names.same Names.lean 32

若每一条同人线索都可信，沿一串这样的线找到的仍是同一人。

Names.conflict Names.lean 40

两团称呼之间有一条可靠的不同人记录，两边的人就不能相同。

Names.card Names.lean 48

两个称呼能沿同人线相连，恰好等于它们各自能连到的称呼名单相同。

Names.faithful Names.lean 55

如果没有冲突，就可以把每团相连的称呼各分给一个不同的人，满足所有线索。

Names.consistent Names.lean 59

能够把所有称呼分给具体的人，恰好要求没有一对被明说不同的称呼又被同人线连上。

Names.equality Names.lean 65

不限制可用人数且线索相容时，只有沿同人线可以走通的两个称呼，才一定指向同一个人。

## 49

**什么时候能排除另一个人**

先问两个称呼可否合并。再看网络里的相似问题，某人不可绕过，是否也排除了别的成功队伍？

Names.fuse Names.lean 71

把乙的编号改成甲的编号后，甲和乙得到同一个编号。

Names.changed Names.lean 73

只合并两组编号，原来不同而现在相同的编号只能来自这两组。

Names.can\_merge Names.lean 82

若两团之间没有任何不同人的线索，把它们合为同一人仍满足所有已知条件。

Names.inequality Names.lean 92

线索相容时，两个称呼一定指不同人，当且仅当两团之间至少有一条不同人的线索。

Names.undecided Names.lean 98

如果既没有同人链也没有不同人的证据，就可以构造一份同人安排和一份不同人安排。

Names.elimination Names.lean 104

若名单确实列全了所有人，而且其他所有候选都已排除，就能锁定剩下的那个人。

Network.aligns Network.lean 10

在试验路网里，决定能否守住全部路线的人，正是所有公开终端都必须经过的那个人。

Network.one Network.lean 24

把两个终端也标作人以后，仍然只有一位共同必经人。

Network.both\_teams Network.lean 36

共同必经人可以独自守住全部路线。其余人守住两个终端也能成功。

Network.weaker Network.lean 44

有唯一共同必经人，也可能分成两支队伍后两边都成功。因此两种条件的强度不同。

## 50

**沿路线走，哪些位置不能丢**

给一串位置画一个允许通行的范围。能在其中走通，就能研究哪些位置是每条路都需要的。

Route.start Routes.lean 19

一个允许区域里能走完某条路，它就得包含起点。

Route.last Routes.lean 24

能在允许区域里走完全程，终点也必须在其中。

Route.relax Routes.lean 29

放宽允许通行的范围，原来可走的路仍然可走。

Route.prepend Routes.lean 34

给一条路补上前面的一步，再把新起点加进允许范围，就能接成一条更长的路。

Route.append Routes.lean 38

两段路在同一允许范围里首尾相接，合起来也在该范围里。

Route.plain Routes.lean 43

去掉对沿途位置的限制，原来走通的路线当然仍然通。

Route.paths Routes.lean 48

只要有路，允许一切位置通行时就能走通。

Route.tails Routes.lean 53

走在一条合格路线上时，从沿途每一处出发都能继续走到原终点。

Route.trim Routes.lean 58

删掉从更早的出发地根本到不了的位置，不会破坏经过当前起点的这段路。

RouteOrder.closed Routes.lean 71

如果一步一步倒追一定会停，改成每次跨过至少一步也不能无限倒追。

RouteOrder.lower\_of\_ne Routes.lean 80

若能从甲追到不同的乙，这条路至少走了一步。

RouteOrder.no\_loop Routes.lean 85

若所有倒追都会停，就不能走了若干步又回到原地。

## 51

**怎样给必经点排出先后**

从收件处往源头追。如果丙是乙回溯时必经的一处，那么丙比乙更接近源头，或两者相同。

RouteOrder.antisym Routes.lean 89

若所有倒追都会停，甲能追到乙、乙也能追到甲，只可能是同一个位置。

RouteOrder.minimal Routes.lean 95

倒追会停时，任取一批非空的候选位置，其中总有一个往前再也追不到其他候选。

RouteOrder.self Routes.lean 108

从某点出发的每一条路都包含它自己。

RouteOrder.endpt Routes.lean 109

所有通往指定终点的路线都包含该终点。

RouteOrder.transfer Routes.lean 111

如果某个必经点并非出发点，走完任意第一步之后它仍然绕不过。

RouteOrder.below Routes.lean 114

只要源头可达，必经点也一定可以到达。

RouteOrder.comesAfter Routes.lean 117

要到源头必经甲，从甲到源头必经乙，于是原先的路也必经乙。

RouteOrder.if\_children Routes.lean 120

还没到源头时，如果无论第一步选哪一条都绕不开某点，现在就已经绕不开它。

RouteOrder.compare Routes.lean 127

同一组从一个位置到源头的必经点有先后关系，至少有一个在另一个通往源头的路上绕不过去。

RouteOrder.nearest Routes.lean 142

一批非空的共同必经点中，能选出最靠源头的一位，其余各位通向源头也绕不开它。

## 52

**两两碰面，何时会有共同一人**

只计算预先标作人的位置。路可以经过同一台机器，同时完全没有共同经手人。

Bottleneck.flip Bottleneck.lean 25

若甲乙两端都有同一个绕不过的位置，调换两端仍然如此。

Bottleneck.backwards Bottleneck.lean 29

两条路的标记互不重叠，交换先后仍然互不重叠。

Bottleneck.consolidate Bottleneck.lean 35

若这边可选的每个前一步都和对面有共同必经人，就能从中找出两边目前就都绕不过的同一人。

Bottleneck.advance Bottleneck.lean 48

如果现在双方没有共同必经人，尚未到源头的一边至少能向前走一步而保持这一点。

Bottleneck.lift Bottleneck.lean 55

已找到两条人员不重合的路，且要补的那个位置不会和另一条路上的人相撞，就能安全补上这一步。

Bottleneck.base Bottleneck.lean 63

一端已经是源头而双方又没有共同必经人时，可以直接选出经手人互不重合的两条路。

Bottleneck.disjoint\_routes Bottleneck.lean 70

倒追会停时，若双方没有共同绕不过的人，就能找到人员完全错开的两条完整路线。

Bottleneck.pair\_iff Bottleneck.lean 92

两处收件点之间任意两条回溯路线都有人重合，恰好说明存在两边都绕不过的同一个人。

Bottleneck.common Bottleneck.lean 113

有源头、有收件点、倒追必停时，任意两条完整路线都有人重合，就有唯一一位最靠源头的共同经手人。

Bottleneck.from\_gate Bottleneck.lean 130

一旦有一位每条路线都得经过的人，任取两条路线当然都能遇到他。

Bottleneck.criterion Bottleneck.lean 133

在给定路网条件下，检查任意两路的人员是否重合，与检查有没有唯一一位最靠源头的共同经手人等价。

Bottleneck.failure Bottleneck.lean 139

若网络里找不到任何一位所有路线都绕不过的人，就能挑出两条经手人完全不重合的路。

## 53

**从收到的差别追到发送处**

把所有接收者的消息放在一起。如果输入决定输出，输出不同就能反查到上游的一个差别。

Transmission.trace\_change Transmission.lean 22

在下游由输入决定的网络里，收件处记录有差别，就能沿一条处处有差别的路倒追到源头。

Transmission. carries\_difference Transmission.lean 40

下游能区分两次试验时，每一个必经岗位的记录也必须能够区分这两次试验。

Transmission.clarity Transmission.lean 46

若收件记录可以分清所有情况，任何共同必经岗位的记录都足以区分全部情况。

Transmission.source\_clear Transmission.lean 54

若收件记录可以分清所有情况，源头的记录也足以分清全部情况。

Transmission.read\_together Transmission.lean 58

在给定条件下，源头和共同岗位能据记录回答同一批关于试验的是非题。

Transmission.source Transmission.lean 91

在完整网络条件下，有唯一一个共同源头，它在每种情形里都出现，记录足以区分所有试验。

Transmission.channel Transmission.lean 97

对于这样的源头，存在唯一一个最靠近它的共同人员岗位。这个岗位和源头是不同位置，能分清的试验却一样多。

Transmission.combined Transmission.lean 104

把两条推导放到同一网络里，可以同时确定唯一共同源头和最靠近它的共同经手岗位。

Transmission.no\_visibility Transmission.lean 111

若下游记录不能分清所有试验，源头能分清、必经岗位却分不清的例子就会出现。

## 54

**无限多个人怎样合并名单**

先讨论一项一般的数学办法。每次添一人，再允许汇合任意一串相互包含的名单。

Chain.le\_self Chain.lean 26

一份名单上的人当然都在它自己里面。

Chain.antisym Chain.lean 28

两份名单相互包含，它们列出的是同一批人。

Chain.trans Chain.lean 31

甲名单的人都在乙里，乙名单的人都在丙里，那么甲名单的人也都在丙里。

Chain.member Chain.lean 34

把若干名单中的人合起来，每一份原名单都包含在总名单里。

Chain.extend Chain.lean 50

再添一个选中的人，不会删掉名单上原有的人。

Chain.compareWith Chain.lean 52

与一个符合逐步加入条件的阶段比较，其他阶段要么不比它大，要么已经包含它的下一步。

Chain.tight Chain.lean 72

按指定办法形成的各个阶段都符合逐步加入的条件。

Chain.tower Chain.lean 102

按指定办法逐步扩大的名单互相可比较，任意两份必有一份包含另一份。

Chain.top Chain.lean 108

每次还有漏掉的人就选一个新的人，再允许把彼此嵌套的名单合并，最终能够覆盖全部人。

Chain.induction Chain.lean 120

一项性质对空名单成立，添任一人仍成立，合并嵌套的名单也成立，那么全体名单也有这项性质。

## 55

**三条表决要求合起来多强**

三条要求是多一票不坏事、全体翻票则结果翻转，以及方表按行按列汇总得到同一答案。

Selection.endpoints Selection.lean 31

若多一票不坏事，全部翻票又翻转结果，没人赞成就失败，全体赞成就通过。

Selection.exclusive Selection.lean 36

在这两条要求下，两支互不重合的队伍不能各自单独让议案通过。

Selection.no\_split Selection.lean 40

三条表决规则都成立时，两支单独不过关的队伍，合起来也不过关。

Selection.chain\_limit Selection.lean 68

任意长的一串彼此包含的队伍如果都过不了关，三条规则保证它们合起来仍过不了。

Selection.single Selection.lean 86

哪怕参加人数无限，满足三条规则时也有一个人能单凭自己的一票让议案通过。

Selection.individual Selection.lean 95

多一票不坏事且全体翻票会翻转结果时，若一个人单独就能通过，那么没有他就一定通不过。

Selection.identity Selection.lean 106

如果总结果永远跟着甲投的票，也永远跟着乙投的票，甲乙就是同一个人。

Selection.exactly\_one Selection.lean 109

三条规则共同保证唯一一位决定者，总答案始终和他个人的答案相同。

Selection.point\_laws Selection.lean 114

事先固定一位决定者，让他的答案成为总答案，确实符合三条规则。

Selection.as\_point Selection.lean 117

一项规则若在任何投票中都总与某个人的答案一样，它和直接读取那一票是同一个函数。

Selection.characterization Selection.lean 122

三条表决要求合起来与“总有且只有一人的票决定结果”一样强。

Selection.no\_anonymous Selection.lean 132

如果有两个不同的人，不能既满足这三条要求，又坚持单独交换任意两人的票不会改变总结果。

## 56

**少一条规则，结果可以怎样变**

先用几个小例子检查三条条件，再分开问“所有人一起得到帮助”和“每个人各自得到帮助”。

Choices.more\_mono Choices.lean 19

三人多数决已经通过，再多一张赞成票不会让它失败。

Choices.more\_dual Choices.lean 25

三人表决把每一个人的票都翻过来，多数决的结果也跟着翻转。

Choices.table\_result Choices.lean 33

同一张三人方表，先按行多数汇总会通过，先按列多数汇总却失败。

Choices.without\_exchange Choices.lean 36

三人多数决遵守前两条要求。少了行列交换要求，整体结果不必由一个人决定。

Choices.without\_dual Choices.lean 46

只要有一人赞成就通过。它符合单调和行列交换，却不保证翻票会翻转，因而也不必听某一个人。

Choices.without\_mono Choices.lean 62

总取某一票的反面，能翻转、能交换顺序，却不满足多一票不坏事，结果也没有照抄任何一人的票。

Choices.common Choices.lean 82

若全体成功的规则满足三项要求，且每个受益者都没有两支互不相交的成功队伍，就能找到同一个人决定各人的成功。

Choices. joint\_can\_hide\_backups Choices.lean 99

即使全体都成功只看某一人，单个受益者仍可能另有帮手。所以“全体”和“每个”要分开查。

## 57

**每条路都能遇到谁**

一支队伍成功，意思是随便走哪一条完整路线，总能遇见队中至少一人。

Cuts.increasing Cuts.lean 23

一支队伍已经能守住所有传递路线时，再添人手也能守住。

Cuts.presence Cuts.lean 28

有收件点和可达源头时，某人能独自守住每条路，恰好等于他是共同必经人。

Cuts.all\_or\_none Cuts.lean 40

只要一队守不住，余下的人就一定守得住。这条要求与任意两条路都有人重合等价。

Cuts.sole Cuts.lean 61

除了指定人以外的所有人联合都守不住，恰好意味着有一条路不遇到任何其他经手人。

Cuts.exact\_person Cuts.lean 76

所有队伍的成败只看某人是否参加，恰好要求每条路都遇到他，并且至少有一条路只有他这一位经手人。

Cuts.dual\_point Cuts.lean 89

在倒追会停的有根路网中，每次分队恰好有一边成功，当且仅当有一个人人绕不开且有一条路仅经过他的人。

Cuts.coincide Cuts.lean 103

对这类守路规则，只要每次分队恰好一边成功，三条表决要求就已经全部成立。

Cuts.no\_second Cuts.lean 111

若每次分队恰好一边成功，不可能有两个不同的人能各自独守全部路线。

## 58

**能帮人和愿意帮人**

一张券有两种用法。先把能力和成本说清楚，再比较不同打分办法的选择。

Gift.singles Gift.lean 23

若打分不在乎任何人的姓名，任何两种仅有一人受益的结果就应同分。

Gift.strict\_iff Gift.lean 31

若单人受益同分、再帮一人总更好，另一种安排严格胜过只有一人受益，当且仅当至少有两人受益。

Gift.capacity Gift.lean 57

满足表决条件且各人没有独立后备队伍时，有唯一一位单独能带来全体成功、而所有成功团队都需要的参与者。

Gift.outcome Gift.lean 74

若关键参与者能单独让所有人受益，而他选择放弃自己那份，那么实际受益者恰好是其余人。

Gift.offered Gift.lean 78

在这些能力和打分前提下，能把自己的好处转给他人的那位关键人唯一。严格更好的门槛是另有至少两人受益。

Gift.still\_more Gift.lean 90

给指定人额外加分，也可以保留“原来的受益者一个不少，再增加一个就更好”的要求。

Gift.reversal Gift.lean 101

在同样的两种兑换方式下，只给自己额外加权就能让偏好倒转，而且仍然欢迎多一人受益。

Roster.sample Roster.lean 10

名单有足够多不同对象，就能给指定数量的编号各配一个不同对象。

Roster.expand Roster.lean 25

若甲里的每个人都能对应到乙里不同的人，乙能容纳的不同人数至少和甲一样多。

Roster.capacity\_of Roster.lean 29

若所有人都能各占一个不同的有限座位，就有个精确人数，刚好能列出这么多人却不能再多一位。

Roster.finite\_score Roster.lean 41

任意有限人数下，都有一种评分法，不看姓名，而且原来的人仍受益时多帮到一人就更好。

Roster.test\_case Roster.lean 81

三个人同样的兑换能力，两种都欢迎多一人受益的评价法，仍能对该不该交券作出相反评价。

## 59

**把消息时间和生命时间分开**

两个试验之间，过去的输入一样，之后的答案不同。另要求必经岗位只能由本人活着时发言。

History.view\_iff History.lean 54

截至某时刻的两段记录完全相同，就是说每一个不晚于它的时刻都记录相同。

History.causal History.lean 62

若任何时刻之前的结果都由截至那时的输入决定，整段结果也由整段输入决定。

History.lost\_signal History.lean 68

在只准本人活着时发言的岗位，承担者没有生命的那一刻不会发出消息。

History.silent History.lean 74

如果旧记录一致、此后整段时间承担者都没有生命，而且没有代发，那么两次试验在此岗位上的记录仍然一致。

History.living\_window History.lean 85

若旧输入相同而新回答有别，且差别必经一个只能由活人亲自发言的岗位，那么该岗位的人中间至少有一刻活着。

History.actual\_again History.lean 94

把已经确认的死亡与同一个人后来活着的时刻连起来，就能得到死后曾经再活这段时间关系。

History.same\_bearer History.lean 101

在完整网络条件下，已知同一位必经者确实死过，又有符合本人发言约束的新回应，就能推出他在限定期内再度活过。

History.next\_slot History.lean 110

若得到的时间范围只剩紧接着的一格，所说的生命活动就发生在这一格。

History.fresh\_origin History.lean 117

在下游不能无故改变也不能预知未来的网络里，新的回答差别必须对应源头后来出现的新差别。

## 60

**把预录和即时回答做成试验**

终端只接到某个传话岗位。改变接线未必会改变输出，所以看记录也可能找错必经者。

Relay.src Relay.lean 34

在传话试验的接线上，每个位置都能回溯到同一个不再依赖别处的源头。

Relay.graph Relay.lean 43

这组接线满足追溯会停、分叉能合、全图连通三条条件。

Relay.gate Relay.lean 52

被接到终端的那位传话者，在每条完整路线里都绕不过。

Relay.short Relay.lean 63

对每个终端，都能写出只用终端、已接线的人和源头三处的完整路线。

Relay.unique\_gate Relay.lean 69

沿最短那条路线核对，除了已接线的人，不会再有另一位所有路线都绕不过的经手人。

Relay.first Relay.lean 77

这位传话者就是最靠源头的共同经手人。

Relay.signal Relay.lean 91

在指定时刻发一个信号，两种输入值就能由信号记录分辨。

Relay.echo Relay.lean 96

接收不早于发出时，两次发送记录截至某时没有差别，延迟送达的记录也不会提前产生差别。

Relay.causalPast Relay.lean 106

发送不晚于接收时，这套传话试验没有使用当时尚未产生的输入。

Relay.laws Relay.lean 117

按先发送、后接收或同时发生的顺序，传话试验确实满足所列的全部网络条件。

## 61

**时间差怎样改变判断**

本组把生前记作第 0 格，死亡记作第 1 格，比较第 2 格才收到消息的不同解释。

Relay.original Relay.lean 128

试验源头在每种情况都出现，并能凭记录区分所有情况。

Relay.channel Relay.lean 131

试验里的必经岗位既与源头处在不同位置，又传递了足以区分所有情况的信息。

Relay.chosen\_iff Relay.lean 135

某人是所求的第一位必经者，当且仅当接线实际上经过他。

Relay.timing Relay.lean 141

在这套试验中，要产生新回应，必须在原截止点之后才发送，并且在新期限前或当时收到。这样做也足够。

Relay.involved Relay.lean 170

由于试验中各个人员岗位都在同一时刻输出，只能活人发言的要求恰好等于所有这些人在发送时都活着。

Cases.died Cases.lean 26

两份试验日历里的指定人都曾经活过、第一日已死。

Cases.recovered Cases.lean 30

这两份日历中，指定人会不会再度活着，恰好由以后是否恢复的开关决定。

Cases.still Cases.lean 39

在没有恢复的那份日历里，指定人从第一日起一直没有生命。

Cases.old Cases.lean 57

提前录好的方案既容许后来再活，也容许始终不再活。两种情况都符合实验条件。

Cases.newTrial Cases.lean 62

当时才产生新回答并且本人恢复的方案也确实能满足完整试验条件。

Cases.late\_but\_old Cases.lean 67

提前录好再寄送的例子无论等多久都不符合“旧记录相同而后来答案分开”的新问题条件。

## 62

**提前选好的剧本怎样运作**

在最初发一个编号，自动系统按编号选出要送的回答。这种构造允许任意查表，并不要求现实中可行。

Archive.coding Archive.lean 38

给每一条公开记录加上统一的格式标记，仍能分辨原先哪些内容相同。

Archive.key\_read Archive.lean 42

每个试验用自己的编号，读一次这个编号就能区分不同试验。

Archive.read Archive.lean 47

若公开记录本来就不重复，给它们套上统一发布格式后依然不重复。

Archive.key\_iff Archive.lean 51

在这个构造里，两个不同试验在源头或关键岗位的记录只会在发出编号之前保持相同。

Archive.causal\_iff Archive.lean 67

整套记录可以按时发布且不提前使用未来信息，恰好需要不同试验在编号到达前没有不同输出。

Archive.laws Archive.lean 89

当不同试验有不同记录，且编号到达前没有分歧，所构造的系统满足传递网络的全部要求。

Archive.role Archive.lean 99

预编排系统仍然有合法的共同源头和传递全部区分信息的必经岗位。

Archive.active Archive.lean 105

在这个构造里，只要所有人在交付编号时活着，以后的自动发布就不违反本人只在活着时才发言的限制。

Archive.fresh\_iff Archive.lean 112

若遵守时间顺序，新差别出现当且仅当编号在原截止点之后发出且公开记录在新期限以内有差别。

## 63

**公开记录有多长才够**

如果没有独立限制挑选剧本的时刻，即使把所有公开消息原样保留，也可以写出两种相反的生命结局。

Archive.recordable Archive.lean 147

给定每种试验不同的公开记录，若允许一开始就分配编号，后来有无恢复都能原样送出这些记录。

Archive.no\_public\_test Archive.lean 155

任意长的公开记录，只要允许预先选剧本，仍可有两种相反的生命日历。它们都通过网络检查。

Archive.compatible\_live Archive.lean 163

某些延后才分开的记录，也可以由后来恢复的人在当时回答，并且满足真正的新回应条件。

Archive.remove\_duplicates Archive.lean 171

把完全重复的公开记录合并为一种输出，每个原试验仍能找回自己的整段记录。

Archive.nobody Archive.lean 184

在一个具体的两人故事中，一人死后没有恢复，另一人一直活着，所以没有任何人死后再活。

Archive.stronger\_target Archive.lean 194

只要容许预编排，一套记录即使经过指定的个人路线，也不能保证任何要求有人死后再活的更强主张。

Archive.existence\_only Archive.lean 202

只要一个完整主张至少要求有人死后再活，就不可能在每一种非空范围和所有生命日历里都由非空本身推出。

Archive.both\_signs Archive.lean 209

在同一非空范围里，可以安排有人死后再活，也可以安排没有任何人死后再活。

Archive.all\_logs Archive.lean 217

允许预先选剧本且不限制查表能力时，每一组公开记录都允许相反的生命结局，重复记录也能处理。

## 64

**同一条消息能排除什么**

把公开记录固定和把所有位置的完整记录固定是不同检查。两者都未必能确定后来的生命状态。

Cases.fresh Cases.lean 70

现场回答的例子符合旧记录完全相同、第二日出现不同新回应的要求。

Cases.same\_visible\_history Cases.lean 73

早已录好和当时才回答可以用同一接线，所有公开终端在所有时刻的记录完全相同。

Cases.output\_is\_sensitive Cases.lean 79

即使回答能准确反映两种不同输入，也有可能是提前录好的。

Cases.both Cases.lean 86

把人名、路线和全网消息固定下来，仍然存在一种后来活着和一种从未再活的生命日历。

Cases.even\_identified Cases.lean 94

即使进一步规定源头位置和传话岗位由同一人承担，提前录好的例子仍允许两种相反的生命结局。

Cases.strong\_independence Cases.lean 100

所有这些结构条件加上已经确认的死亡，仍不足以保证后来活过，也不足以保证后来一直未活。

Cases.stronger Cases.lean 108

若一项更强的主张必须包含指定人死后再活，那么上述实验的公共条件也不足以保证这项更强主张。

Cases.from\_existence Cases.lean 113

在这个具体模型里，连更强的实验条件都不足以推出的那类主张，更不能只靠非空来推出。

Cases.next\_life Cases.lean 120

已知岗位只能由该人亲自发言、第一日他已死，并且第二日出现真正新回应，就能确定他第二日活着。

## 65

**哪天首次活着**

程序代答、同一人担任两个角色、同样的记录换接线都可单独试验。日期还需要上下两端的依据。

Cases.realized Cases.lean 128

上述条件推理有一个真实可写出的数学例子，前提没有彼此冲突。

Cases.machine Cases.lean 131

若允许机器在本人死后代发，连确实是后来才给出的新回应，也不能保证本人后来活着。

Cases.no\_identification Cases.lean 139

同样的完整试验、死亡和后来新回应，可以让源头和岗位由同一人承担，也可以由不同人承担。

Cases. same\_records\_different\_gate Cases.lean 148

保留所有位置的消息记录，只改变接线，所有路线都必须经过的人就能变成另一个人。

Calendar.unique\_time Calendar.lean 19

同一次死亡之后，不会有两个不同日期都是首次恢复的日期。

Calendar.interval Calendar.lean 22

要证明某日是首次恢复，必须排除之前的空档已经活过，并确认到该日为止已经活过。两项合起来也够用。

Calendar.third\_iff Calendar.lean 34

受死日算第一日时，第三日首次恢复恰好意味着第二日未活、第三日已活。

Calendar.date Calendar.lean 48

若确定早于期限的日子都没有生命，到期又验证了本人必经的一次新回答，就能确定第一次恢复的日子。

Calendar.inclusive Calendar.lean 56

把死亡、第二日未活、第三日内的新回应和本人限制放进同一网络，就能得到第三日首次恢复且此后曾活过。

## 66

**一次新回答能限定到哪一天**

让回答不变，只更换生命日历。再找出哪些格子必须写“活着”，哪些可以空着。

Calendar.dies Calendar.lean 73

构造的日历无论如何选择晚于第一日的恢复时间，第一日都符合已死的定义。

Calendar.when Calendar.lean 76

按指定日期开始持续恢复的日历，首次恢复的日期确实就是指定日期。

Calendar.test\_at Calendar.lean 84

只要恢复不晚于发送、发送不晚于接收，就能在这一类实验里同时满足死亡、本人发言及传递条件。

Calendar.any\_time Calendar.lean 91

保持同一次新回答和全部发送数据不变，第一日之后直到回答日的任何一天都能作为首次恢复日。

Calendar.fixed\_data Calendar.lean 98

同样的第三日回答，既能配上第二日已经恢复，也能配上第三日才恢复的时间表。

Calendar.actual\_third Calendar.lean 106

一个具体例子同时满足第一日死亡、第二日未活、第三日有新回答并首次恢复，说明条件可以一起成立。

Coverage.sound Coverage.lean 26

“本人活着才能发言”恰好要求把每个本人确实发出内容的时刻列入活着的时刻。

Coverage.range Coverage.lean 31

给定已知活着的时刻和允许活着的范围，合格日历恰好填在两条界线之间，还须保留所有本人发言的日子。

Coverage.extremes Coverage.lean 38

只要条件有解，把生命日子填到最低限或最高限，两种填法都合格。

Coverage.complete Coverage.lean 47

无论提出多少个指定日期，要检查它们在所有合格日历里是否都成立，只需检查最低和最高两种填法。

## 67

**活动记录能延伸到多远**

把每格都问一次，和问过很多次，甚至问过无限多次，分开比较。

Coverage.forced Coverage.lean 57

没有别的生命规律时，某日一定活着，恰好来自原有的生命记录或已确认的本人发言。

Coverage.excluded Coverage.lean 61

在约束相容时，某日必定没有生命，恰好等于允许的生命范围本来就排除了那天。

Coverage.after\_iff Coverage.lean 65

要保证在某天之后至少又活过一次，至少要有往后的一天被记录或本人发言强制为活着。

Coverage.finite\_limit Coverage.lean 74

若独立保证和本人输出只到某个有限日期为止，总能在更远处补一格没有生命，不能保证永久持续。

Sequence.earlier Sequence.lean 15

若两次试验的旧记录一直相同，当然也能把旧记录的检查点往前移，后面的回答差别仍然在。

Sequence.forever Sequence.lean 21

死亡、隔天没有生命、本人必经以及从第三日起每天都有真正新回答，足以逐日推出第三日起持续活着。

Sequence.past Sequence.lean 46

每种试验只在指定时刻发一次信号的系统，可以全程只用当时已取得的信息。

Sequence.laws Sequence.lean 53

若各试验的信号时刻互不相同，这套单信号安排就满足网络要求。

Sequence.base Sequence.lean 67

即便每次试验只有一个信号，也可以同时具备共同源头和传递完整信息的必经岗位。

## 68

**一直有回答与生命持续**

从第三日起逐日检查能给出最强的时间保证。确认由谁承担，还得结合两次有重合的权限记录。

Sequence.voice Sequence.lean 74

这组试验严格符合本人发言要求，当且仅当每个发言者在所有可能发言的时刻都活着。

Sequence.ask Sequence.lean 84

把信号较早的一次试验同更晚的一次比较，可以在前一次发信的时刻验出新差别。

Sequence.repeated Sequence.lean 100

把试验安排成从第三日起每天各有一种发信的可能，就能逐日检验新回答。

Sequence.achieved Sequence.lean 106

给出了满足全部网络条件、第一日死亡、第二日未活、从第三日起每天可检验新回答的具体例子。

Sequence.intermittence Sequence.lean 120

第三、五、七日这样无限多次有符合要求的新回答，仍可以让中间某一天没有生命。

Identification.utterance Identification.lean 20

在只差一格的试验里，若旧记录全同而新回答不同，必经岗位至少在一种试验中于该格真正发出了内容。

Identification. earlier\_source Identification.lean 38

在给定的确定性网络里，核对全网旧记录相同，和仅核对共同源头的旧记录相同等价。

Identification.listed Identification.lean 46

如果只有在名单里的人有资格发出消息，必经岗位在新回应的那一格必须由名单中的人承担。

Identification.identify Identification.lean 54

两个时段各有新回应，同一岗位始终由同一人承担，两份资格名单只有一个可能共同人选，就能认出他。

## 69

**怎样从两次试验认出乙**

在找人的一般推理之后，固定三名候选人逐项检查。名单仅说明谁有资格，仍须另外认定谁在行动。

Identification.named\_date Identification.lean 63

从网络和两次回应找出共同岗位及承担者。另有已确认的死亡、第二日未活和本人限制，才能推出第三日首次恢复。

Identification. named\_series Identification.lean 81

再要求从第三日起每格都能检验新回应，就能对两份名单识别出的同一人推出持续生命。

Lists.overlap Lists.lean 38

能同时出现在两个时段资格表中的人，只能是乙。

Lists.not\_single Lists.lean 41

两份名单分别都有两个不同的合格者，任何一张单独拿出来都没有点名唯一人选。

Lists.past Lists.lean 46

三人试验在任何时间都没有使用未来才到达的信息。

Lists.laws Lists.lean 56

这张具体的三人接线图确实满足全部传递条件。

Lists.pin Lists.lean 69

这个具体设备里，只要某个人员岗位发出信号，查接线就能确定是乙所在的岗位和当次预定的时刻。

Lists.access Lists.lean 79

该设备的每一次本人输出都符合对应时刻的资格要求。

Lists.personal Lists.lean 84

固定由乙承担时，设备里每一次人员输出都发生在对应人活着的时候。

Lists.before Lists.lean 89

例子里乙先前活过，第一日已经死亡，第二日仍没有生命。

## 70

**轮班反例与上册的时间定义**

先验证三人的具体例子，再把生命日历与上册相对照。对照项单独读入上册的解释。

Lists.repeated Lists.lean 92

从第三日起，每一格都存在两种从此前相同到后来分开的测试。

Lists.realized Lists.lean 110

实际构造的例子能找到唯一的首个必经岗位，确定承担者是乙，并推出他的第三日首次恢复和第四日仍有生命。

Lists.continued Lists.lean 116

同一份三人实验还满足逐日继续测试的条件，因而可推出第三日起持续有生命。

Lists.relay Lists.lean 124

改成甲和丙轮班，每条消息仍由一名活着且有资格的人发出，乙却可以始终没有恢复生命。

Comparison.exact17 Comparison.lean 28

在上册已经规定的解释下，第 17 项恰好等价于按人性在第三日首次恢复生命。

Comparison.transport17 Comparison.lean 36

明确对齐人物和受死日后，上册第 17 项与新日历里的第三日首次恢复可以相互推出。

Comparison.pattern17 Comparison.lean 41

上册已有生命持续的规定，所以一旦满足第 17 项，死后每一天的状态都随之确定。

Comparison.projection Comparison.lean 56

只比较受死日起的生命日历时，能对上上册第 17 项的日历，也能对上上册某个全部 31 项都成立的例子。这个结论只涉及这一栏。

Comparison.instantiates Comparison.lean 68

第三日起持续活着的例子，在时间栏上能够匹配上册一个满足全部 31 项的模型。

## 71

**与上册第 17 项的对照**

只核对受死起的生命日历。上册其余条件仍须另外给出。

Comparison.never Comparison.lean 73

始终未恢复的那份日历，无法匹配上册第 17 项。

Comparison.old\_independent Comparison.lean 77

同一份预录消息及同一个人可以配上两张日历，一张与上册全例的时间栏匹配，另一张连第 17 项也对不上。

Comparison. fresh\_independent Comparison.lean 87

新回答和死后确实恢复都已确定时，仍然可能首次日期不同，一张日历满足旧模型所需时间条件，另一张不满足。

Comparison.alternative Comparison.lean 102

若已把人物和时间对好，另外查明第二日未活及第三日的本人新回应，便能在原有解释下推出第 17 项。

Comparison.nonvacuous Comparison.lean 111

确实存在一组合格数据同时满足刚才的额外要求，不会因为条件相互矛盾才得到结论。

Comparison.complete\_time Comparison.lean 121

在逐日新回答等要求下，得到的日历可以匹配上册某个完整模型，只是其他栏仍由上册的例子提供。

Comparison.gaps\_matter Comparison.lean 132

隔日回答的日历即便第三日首次恢复，也无法满足上册规定的持续性，所以不能匹配第 17 项的完整解释。

Comparison.read\_day Comparison.lean 143

任意指定起算日和人物，只要对应关系确实成立，就能在两份日历之间核对首次恢复的说法。

## 72

**回到最初的非空前提**

在任意非空范围里，若其他数学条件不限制生命日历，就能构造两种相反的填写方式。

Comparison.named\_route Comparison.lean 150

不先指定哪个岗位起决定作用。用网络、两张资格表和新回应推出承担者与第三日首次恢复，另需把他独立对应到上册的人物。

Comparison.three\_people Comparison.lean 161

三人的例子能给出一张与上册第 17 项匹配的日历。这是时间栏匹配，未把实验中的人认定为历史上的耶稣。

Comparison.no\_name\_rescues Comparison.lean 171

在没有任何人死亡后再活的例子里，即使事后自由挑选名字和日期，也找不到匹配的第 17 项。

Comparison.necessary\_part Comparison.lean 186

若某人的死亡与生命日历能对应一个上册完整模型，它当然也能对应其中的第 17 项。

Comparison.arbitrary\_name Comparison.lean 197

给定任何候选人，都能让两张日历截至第二日完全相同。此后其中一张匹配上册全例的时间栏，另一张对谁都不匹配第 17 项。

Comparison.free\_background Comparison.lean 216

任何额外背景只要有非空实例且没有限制怎样填写生命日历，就仍然允许上述两种相反的补法。

Comparison. from\_bare\_existence Comparison.lean 224

仅凭非空，既不能保证有人经历第 17 项所需的死亡与恢复，也不能否定存在与上册全例的日历相容的安排。

页码 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[存在的内在结构](book-3-1.md#1)

[导读](README.md) · [一同研读 (5)](lessons.md) · [经文出处 (66)](scripture.md) · [经文问答 (265)](questions.md) · [前提 (144)](premises.md) · [结论 (49)](claims.md)
