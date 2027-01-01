# 道与证明　从存在到基督？

[打开第二册](开始阅读.html)　·　[72 页 PDF](../output/pdf/从存在到基督.pdf)　·　[回到第一册](../研究报告.html)　·　[验证结果](verification/result.json)

## 从两本日记读起

请先假定至少有一样东西存在。甚至再指定一个人，告诉你他曾经活过，第一日死了，第二日仍未复生。第三日怎么办？

|同一个人|生前|第一日|第二日|第三日|以后|
|---|---|---|---|---|---|
|日记甲|活着|已死|未活|活着|每天活着|
|日记乙|活着|已死|未活|未活|一直未活|

两种写法都保住了已知条件。单凭“有”，没有理由只准第一种，也没有理由只准第二种。**仅从非空不能必然推出主耶稣基督的复活，也没有推出他没有复活。** 模型中的人和日历是为了检验理由是否充分。真实历史另需依据。

同样重要的是，第 6–8 页给出了一个正面结果。若只能问“是不是同一个”，连名字都没有，普通一阶逻辑中每个完整的句子都可以改成若干道“至少有几个”的问题。这一整类句子都有能算出答案的检查办法。它覆盖指定语言中任意长度的有限句子，无须枚举世上所有的数学体系。

## 怎样读

- 只看结论可以读第 2、4、9、31、32 页。第 4 页用一杯水讲逻辑后果，第 34 页逐项解释符号。
- 第 10 页起，每一段试着另加条件。比如依赖关系能否一直向前追，两个分支能否会合，有没有与其余部分隔绝的孤岛。前一段的结论不会自动替后一段提供条件。
- 第 23–30 页分开检查去世、何时发言、由谁发言、何时收件、首次恢复和此后是否一直活着。两种后续试验有相同的过去，这是一项额外要求，单份现成记录无法替代它。
- 第 31 页对照上册第 17 项。只比较同一人从受死日起逐日活着与否。即使这一栏能与上册满足全部 31 项的例子一致，也没有由此推出其他各栏。
- 正文读到第 36 页即可。第 37 页是证明查阅目录，后面逐条附中文说明、定理名、文件和行号。PDF 正文页脚的英文名可跳到说明。离线网页点“只读中文”可收起公式框中的记号和页脚源码名。
- [离线网页](开始阅读.html)内含六个实验。可比较椅子数量、改三点图、允许换道、翻动选票、更改发言时间、改变值班人。点“查证明”，试搜“第三日”“轮班”或 `Comparison.arbitrary_name`。每条都能展开源文件。

## 推导从哪里开始，在哪里停下

|要核对的问题|可以直接查的地方|
|---|---|
|究竟假定了什么存在|[Bare.start](Arche/Bare.lean) 把“至少有一样东西等于它自己”逐向证明为非空。允许空类型，才看得出非空是输入。|
|为何只需有限次检查|[Equality](Arche/Equality.lean) 定义语句。[Verdict](Arche/Verdict.lean) 证明算法与任意非空模型的语义等价。[Spectrum](Arche/Spectrum.lean) 给出数量分类、深度界及其反例。|
|为什么每次有人不等于有人每次都在|[Possibility](Arche/Possibility.lean) 与 [Presence](Arche/Presence.lean) 区分量词次序，检验合并缺席和有限起点。|
|哪几条依赖条件足以给出唯一源头|[Dependence](Arche/Dependence.lean) 和 [Forks](Arche/Forks.lean) 检验推导及撤除条件的后果。没有把源头定义为有意志的神。|
|何时能锁定共同传话者|[Bottleneck](Arche/Bottleneck.lean) 检查任意两条完整路线的交会。[Transmission](Arche/Transmission.lean) 追踪消息差别。[Names](Arche/Names.lean) 检查称呼能否认作同一人。|
|同一规则何时只听一个人|[Selection](Arche/Selection.lean) 与 [Chain](Arche/Chain.lean) 处理任意人数。[Cuts](Arche/Cuts.lean) 和 [Network](Arche/Network.lean) 回到路线。[Gift](Arche/Gift.lean) 把价值选择另列。|
|哪条结论直接回答原问题|[Archive.existence_only 和 both_signs](Arche/Archive.lean) 证明非空不足以推出任何以“有人实际死过又活着”为必要条件的目标，并检验这段时间关系的两面。|
|若加新证据能推进到哪里|[History](Arche/History.lean)、[Identification](Arche/Identification.lean) 与 [Lists](Arche/Lists.lean) 说明如何通过新回答、必经岗位、本人发言、固定身份和权限名单确定实验中的一人，另造轮班反例。|
|能否进一步定日和保证持续|[Calendar](Arche/Calendar.lean)、[Coverage](Arche/Coverage.lean) 与 [Sequence](Arche/Sequence.lean) 区分首次日期、零散活动与每天持续。|
|有没有把上册当成公理|[Arche.lean](Arche.lean) 只导入独立工程。[Comparison](checks/Comparison.lean) 在另一个步骤才读 [Logos.Creed](../Logos/Creed.lean)，检验日历与第 17 项的关系。|

## 本机复验

阅读无需安装软件。证明用 Lean 4.14.0 自带的库。完整复验另需 Lake 和 Python 3.10 或更新版本。Windows 可双击本目录的 `一键复验.cmd`。在 PowerShell 中也可以运行

```powershell
& '.\一键复验.cmd' --no-pause
```

只想编译独立推导可运行 `lake build`。只想复验独立工程而完全不读取上册，可在本目录运行 `python tools/verify.py --standalone`。该命令会更新本目录的复验记录。要重新生成包含对照的书，请先在两册并列的完整目录中运行一次默认复验。

- 独立工程 30 个分题文件和 1 个总入口，317 条具名定理和引理。另有 20 条两册对照结果。**这些数字都不是教义条数。**
- [复验程序](tools/verify.py) 把输入复制到临时空目录，重新构建、检查依赖、用同版 Lean 内核重放安全声明。独立工程重放 877 个，另行对照重放 30 个。没有新增逻辑公理。计数不含编译器的不安全执行辅助项。
- 部分证明用到 Lean 标准基础中的 `propext`、`Quot.sound`、`Classical.choice`。定理的假设写在类型和定义中。[证明依赖](verification/trace.json) 和 [内核记录](verification/kernel.log) 可逐项检查。
- [故意写错的 16 句话](verification/negative-input.txt) 应全部被拒绝。[取反后](verification/corrections.txt) 应全部通过。另用 [Python](tools/finite.py) 穷举小例子，与一般数学证明分开计数。
- [正文](docs/正文.txt) 和 [逐条白话](docs/逐条白话.txt) 由中文写成，Lean 核对的对象是形式命题和推理。白话译解以及历史和神学判断仍由读者审查。

## 重排文稿

在本目录运行。只比较现有 HTML 与源文件可用 `python tools/book.py --check`。重排和版面复查另用 Playwright、Chromium、pypdf 和 PyMuPDF。本机已有缓存时可离线运行以下命令。

```powershell
uv run --offline --no-project --python 3.12 --with playwright python tools/book.py --layout --pdf
uv run --offline --no-project --python 3.12 --with playwright --with pypdf --with pymupdf python tools/test_book.py
```

[报告检查](verification/报告检查.json) 记录 PDF 页数、文字、字形、边界、书签和跳转，以及网页在五种宽度下的操作和实验复算。PDF 的排版会受本地字体和浏览器版本影响。
