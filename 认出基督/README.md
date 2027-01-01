# 认出基督　道与证明第五册

[先读系统导读](../output/pdf/我们的形式化系统.pdf)　·　[中文读本](开始阅读.html)　·　[PDF](../output/pdf/认出基督.pdf)　·　[离线研究台](研究台.html)　·　[按时间看进度](../研究进度.html)　·　[复验结果](verification/result.json)

## 今天为什么还等候子再来

在[再来与三位](研究台.html#hope)选择“只给三位同体”。这里暂设三个位格恰为父、子、圣灵且彼此有别。只给同一本体，既无法推出未来相见，连一份应许已经落在具体领受者身上也不能保证。给足十二项后，请再分别撤掉第 11、12 项。每次只留一处不勾。第一种可能在别处相见，第二种可能得了生命却未见中保。

| 须分开检查的事 | 读本 | 能复验的内容 |
| --- | --- | --- |
| 为什么重新表达问题 | [第 66 页](开始阅读.html#p66) | [移走 74](Basis/HistoryDay.lean)保留其余 81 项和另外 30 题，仍容许没有显现。另有一个显现已经早于提问日的模型。 |
| 三位一体用了什么 | [第 67 页](开始阅读.html#p67) | [同一本体和共同作为](Basis/SharedAct.lean)分开检查。仅从配合不能推得同一本体。第 08 题明确把子指向耶稣。 |
| 12 项如何推 | [第 69 页](开始阅读.html#p69) | [中文条件](docs/盼望.txt)、[定义](Basis/CommonHope.lean)、[正向推理](Basis/Fulfilment.lean)、[任意取舍的反例](Basis/FreeHope.lean)、[最少数](Basis/PricesHope.lean)。五个目标分别需 4、5、9、11、12 项。 |
| 相见本身是否等价 | [第 72 页](开始阅读.html#p72) | [单人与双人情况](Basis/PledgeAudit.lean)及[任意两张日历](Basis/SharedTime.lean)。仅在特定背景下互推。不能据此指定年、月、日。 |
| 指认的是谁 | [第 75 页](开始阅读.html#p75) | 旧表中[三项独立工作](Basis/HopeFooting.lean)依次需要 8、9、14 项。[哪位中保将来相见](Basis/ReturnPath.lean)另给三位一体、救恩及时间条件。 |
| 耶稣是基督 | [第 77 页](开始阅读.html#p77) | [称号与升天者身份](Basis/ReturnName.lean)合计 13 项旧条件、13 项答话及选择，再加一次存在。此处的 27 项不含未来相见的额外承诺。 |
| 怎样回到旧问题 | [第 78 页](开始阅读.html#p78) | [显现与日期](Basis/RestoreDay.lean)、[完整的正面和反面例子](Basis/TwoDestinations.lean)。若不加日期对齐规则，不能硬把相见日抄成旧表中指定的日期。 |

[24 节经文逐字核对](Basis/HopeScripture.lean)与正向推导分立。经文来源为仓库中的[中文索引](../data/经文索引.tsv)。程序会另查其中的关键措辞，去除方括号补字再比。引用经文既能说明信仰的根据，也能让读者看到哪些地方已直接说到结论。记载属实与否、解释能否成立，仍需逐项判断。

## 22 题和基督称号

1. 读[第 41 页](开始阅读.html#p41)的 82 项版，打开[合选和撤回](研究台.html#screen)。试选 15 与 16 合在一起，再去掉 51 号事件。顺序、所指、发生和意义各自有不同的作用。
2. 用[答话与选择](研究台.html#choice)先给 W3，再试“因为他是基督才收 W3”。[第 13 页](开始阅读.html#p13)说明，在可以只删这一句且他没有选删的背景下，W3 用在这一处的部分何时等同于回答属实。
3. 这条路径也能撤去旧的 H3 和 H4。9 项辨别材料、9 项答话材料、4 项选择条件加一次存在，共 23 项。若还要原 22 题，合计 96 项。打开[计数证明](研究台.html#proof/Correction.tight)核对。
4. [中文 82 项表](docs/辨认.txt)与[23 道逐题记录](docs/新局部.txt)都能和 Lean 中的表达逐项比较。第 05 题是附带结果。[整套严格变弱](研究台.html#proof/Screen.strict)与[只收额外 11 项](研究台.html#proof/Screen.empty)是两件事。

## 对照另一条路线

1. 打开[查循环](研究台.html#loop)，按“撤回 H3”。原先耶稣审判全体，且这样的人至多一位。此时再说“有一位基督审判全体”，已经和“耶稣是基督”互相推出。只有拿得出独立理由，才不会把待证的话借回来。
2. 打开[认出基督](研究台.html#simeon)，点“只看人选”。前七项给出唯一的合格者。再点“只做排除”。加入两条必要条件，仍可以一个基督也没有。
3. 点“先撤保证”，再收第 10 项。所用保证来自路 2:26，采用“如果西面死去，此前必见过某位基督”的内容为真。另收西面终会去世。两条合起来给出实例。前九项约束了人选，所以称号只能归耶稣，且西面生前见过他。第 27–30 节在证明外对照。
4. 勾上“再给定西面见过耶稣”，四行会变成两行。这时第 10 项就和称号判断等价。在删去这条相遇信息时，保证恰等于“耶稣是基督并且西面见过他”。这条路线避开了 H3、H4，仍要辨别保证与王职解释的依据。书中没有把约定的称号含义扩大成全部救赎或本性教义。

[前九项能推出什么](研究台.html#proof/Appointment.fork)　[称号和相遇](研究台.html#proof/Simeon.exact)　[四个模型](研究台.html#proof/Simeon.cases4)　[代入第四册原命题](研究台.html#proof/Simeon.original)　[没有 H4 的例子](研究台.html#proof/JointWitness.oldNotNeeded)

## 早期方案比较

- 第四册的 22 道整题，在特定 85 项候选中必须直接收下。原题为 01、02、03、06、07、11–16、19–21、24–31。第五册直接引用 [Canon.Free.Data.goal](../少量公理与教义/Canon/Free.lean)，没有偷换这些目标。
- [原题互推](研究台.html#spectrum)考察原来的 31 个命题，允许任意真假判断。它们可能的完整答卷共 1,627,389,952 份。只给旧 22 题时恰有 192 份，额外必得 05。只允许按整题给正面答案，要得到全部 31 题须给 29 题。
- [逐题拆解](研究台.html#cost)的母表是 107 项。只做旧 22 题，沿用该表要 94 项，换用三句再撤掉四项得到 90。再改 23 句、停用 19 与 87，得到 88。数字均未加存在这 1 项。改读受难为叙事顺序时能到 81，但改变了所问内容。
- [88 项版](研究台.html#proof/CloseRead.optimum)在这组候选内的任何充分方案都包含该清单，等长时只能重新排列。可从结论直接收回 63 项，借其他条件再收回 3 项，22 项则无法收回。整表等强于原 22 题再加这 22 项。[恢复旧强度](研究台.html#proof/CloseRead.difference)须把 18 个旧要求补回。单独给新表额外的 22 项时，旧 22 题仍可任意搭配。[逐项审查](研究台.html#input/86)可以看到改写与等价风险。
- [三种职分](研究台.html#roles)的 13 项以同一人、同一使命为前提。若需逐个查同指关系，至少再给六个等号。[正向授称](研究台.html#title)另试两份样本及一项交换规则。单问称号 16 项，连三职 23 项，均未加存在。合格即授称这项规则如果只作用于耶稣，可能又等于结论。它没有用作西面路线的依据。
- [合在一起](开始阅读.html#p245)使用西面路线。保留原 22 题，加称号唯一与生前相遇，含存在 94 项。保留全 31 题时共 113 项。再要三职、主称与个人权柄，合计分别为 102 和 120 项。用同一份记录逐项查下界，允许把不同人员对象限制为不合并。没有预设个人一定承认这份权柄。

“最少”针对已列清单、既定模型及所问目标。单席、日期、关系的含义、如何认人以及同一条规则管多大范围，都会影响数字。凡所用的神学解释都可以再问依据。

## 早期证明索引

| 查什么 | 入口 |
| --- | --- |
| 何时能排除一切其他人 | [LastDay](Basis/LastDay.lean)、[Dynasty](Basis/Dynasty.lean)、[Appointment](Basis/Appointment.lean) |
| 两种应许、哪种答卷能翻转结论 | [PromisePrice](Basis/PromisePrice.lean)、[Simeon](Basis/Simeon.lean)、[SimeonRows](Basis/SimeonRows.lean)、[SimeonPrice](Basis/SimeonPrice.lean) |
| 收窄与倒查 | [CloseRead](Basis/CloseRead.lean)、[Price88](Basis/Price88.lean)、[Audit88](Basis/Audit88.lean)、[Answer88](Basis/Answer88.lean)、[Refund88](Basis/Refund88.lean) |
| 授称、他人和对照 | [Named](Basis/Named.lean)、[DecideTitle](Basis/DecideTitle.lean)、[Rivals](Basis/Rivals.lean)、[Blind](Basis/Blind.lean)、[TextTests](Basis/TextTests.lean) |
| 原来的 22 题与辨认合计 | [Price94](Basis/Price94.lean)、[Scope94](Basis/Scope94.lean)、[Joint113](Basis/Joint113.lean)、[FinalCost](Basis/FinalCost.lean) |
| 定理、行号、实际命题和引用 | [离线检索](研究台.html#proof/Simeon.all)、[机器索引](verification/trace.json)、[模块入口](Basis.lean) |
| 第一版、改写、正式采用及 88 项 | [前提](docs/前提.txt)、[新前提](docs/新前提.txt)、[采用](docs/采用.txt)、[收窄](docs/收窄.txt) |
| 字句与逻辑关系分开核对 | [经文检索](研究台.html#bible)、[全部记录](../data/经文索引.tsv)、[逐字对应](verification/references.json)、[内核表格检查](verification/tables-input.txt) |

## 从干净的源代码重跑

阅读不需要联网或安装。验证需本机已有 Lean 4.14.0、Lake、Python 3.10 或更高版本，保留整个五册目录的相对位置。Windows 双击[一键复验](一键复验.cmd)，或在本目录中执行下列命令。

```powershell
python tools/verify.py
```

核验会更新 verification 下的时间与日志。不使用现有的编译缓存。复制第五册、实际导入的旧模块与 Lake 配置到临时空目录，连旧模块重建。检查单册和完整导入的安全声明，逐条核对 Lean 报告的逻辑公理，生成命题与引用表。另用两个独立程序核对中文底本和检索命中。故意写错的题须全部被拒绝，改正后须全部通过。

- [输入清单](verification/inputs.json)与[结构字段](checks/fields.json)用来核对读取的实际内容。字段没有直接夹带证明不表示模型不含限制。类型、函数形式、单值关系本身也能带来限制。
- [内核重放](checks/Replay.lean)逐模块检查，记录相同辅助项与跳过项。参看[本册日志](verification/kernel.log)、[全部依赖日志](verification/whole.log)、[逐项基础依赖](verification/axioms.log)。项目中不靠新增的 Lean 公理、占位证明或外部原生判定器取得结论。
- [有限复算](tools/finite.py)在 Lean 之外重算表格数字。无限时间、任意人数、对所有解释量化的结论仍由 Lean 证明。
- [校对](tools/crosscheck.py)检查经文字串、题目编号、目录、是否误把对照材料作为推导的上游输入。经文是否足以支持其旁边的神学解释仍由读者判断。
- [读本手稿](docs/读本.md)按段落标签分节，[逐题文字](docs/问题.json)按题号排列。[纸面检查](verification/pdf.json)和[交互检查](verification/报告检查.json)记录正式输出。

若要改读本，先从本目录运行以下命令。生成两份 HTML 只用标准库。后两项需要 Python 环境中已有 Playwright、PyMuPDF、pypdf 和本地 Chromium。可用环境变量 LOGOS_CHROMIUM 指定浏览器程序。浏览器使用离线临时环境。PDF 与阅读页同源，另附章节书签，文件内不写本机专用的地址。

```powershell
python tools/report.py
python tools/desk.py
python tools/print_book.py
python tools/ui_test.py
```

单看 PDF 可以从页码回目录。要查定理全文，打开配套研究台，输入页脚的 Lean 名字。点击线上对读资料会交给浏览器打开，主文和全部证明可留在本地阅读。
