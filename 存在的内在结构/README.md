# 存在的内在结构　第三册

[先读结论和八个实验](开始阅读.html)　·　[92 页 PDF](../output/pdf/存在的内在结构.pdf)　·　[逐次研究进度](../研究进度.html)　·　[文字版进度](../研究进度.md)　·　[三册总说明](../README.md)

## 从哪一句话开始

只承认“有一样东西存在”。我们用 Lean 的 `Nonempty X` 表示这个起点。它允许只有一个对象，也允许很多对象。没有先规定哪个人是谁，没有规定发生过什么，也没有把基督教教义放入独立工程。

**在这个起点上，能够无条件推出的完整基督教教义仍为 0 条。** 这次有价值的进展，是有些过去只能给出正反例的问题，已经能精确说出何时可推、何时不可推。下表是四个入口。

|想弄清的事|得到的结果|核对处|
|---|---|---|
|去掉名字，能把对象找回来吗|对非空的两个范围，给出它们全部自映射之间保持复合的双射。必有且只有一个对象间的双射能产生这份对应。对应可以唯一地还原，哪一个对象应当受优待依然没有指定。|第 9–12 页，[Recover](Eidos/Recover.lean)|
|每种情形中总有人有的性质，能全落在同一位身上吗|每一幕都非空，又允许问一切个体性质时，某人兼具这些性质，当且仅当有一幕独独只有他。要说他每一幕都在，需另查出场记录。|第 13–18 页，[Bearer](Eidos/Bearer.lean)|
|两两配对，能不能从规则推出三|至少有两位。每一对输入都要返回群体中的一位，交换顺序不改结果，任意改名都按原规则行事。这种规则存在，当且仅当群体恰有三位。条件的强度由反向证明查出。|第 19–22 页，[Cardinal](Eidos/Cardinal.lean)|
|看见再次出现，可以推出此后永远出现吗|只在固定步进、固定读数、可达完整状态数有上限等明确条件下，才有本书的天数门槛。状态上限并非由非空给出。|第 30–44 页，[Evidence](Eidos/Evidence.lean)、[Common](Eidos/Common.lean)、[Before](Eidos/Before.lean)|

**一个可以亲手试的例子。** 把第 0 天记为亮，第 1、2 天灭。假设至多有四个可达的完整状态，每一步由前一状态唯一决定，读数规则也固定。第 3、4 天都亮，仍然可能第 5 天熄灭。若第 3、4、5 天都亮，以后就必然一直亮。第 36–37 页把两种走法画在一起。把状态数限制撤掉，任意长的有限观察都可能被一个更大的反例骗过。这里的亮灭只是一列读数。

第 45–48 页在有独立身份线索的数学例子里，展示如何同时匹配身份和日历。[对照文件](checks/Comparison.lean)另外接入前两册的模型，核查上册第 8 项和第 17 项中选定的结构或读数。这个匹配不能把三个位次变成三位一体，也不能证明现实中的复活或圣经全部陈述。

## 证明、试错和进度

- [Lean 入口](Eidos.lean)导入 39 个研究模块。[独立工程](Eidos/)共 314 条具名定理和引理。[跨册对照](checks/Comparison.lean)另有 26 条。包括辅助步骤、存在例和反例。逐条白话解释见第 53–92 页，网页点击定理名能查看具体条件、证明和位置。
- [本次复验](verification/result.json)记录 Lean 4.14.0 版本、条数、用时、拒错结果与小模型枚举。[输入清单](verification/inputs.json)逐项记录散列。[定理索引](verification/trace.json)记录原命题与依赖。[公理核查](verification/axioms.log)列出标准基础。独立工程和对照均未新增逻辑公理，个别结论用到命题外延、经典选择或商类型。参数里的前提请看具体定理。
- [内核重放](verification/kernel.log)和[跨册重放](verification/comparison-kernel.log)分别重放 616 和 32 个安全声明。这个口径包括定义和编译生成的辅助项。另有 18 个故意写错的断言，见[拒绝日志](verification/negative-expected.log)和[更正后的通过记录](verification/corrections.log)。
- 第 6–8 页只摘录前 30 条。持续更新的[研究记录](记录/进度.jsonl)按发生顺序保存每次的问题、做法、结果、局限、下一步及相应文件。[阶段构建](verification/stages/)保存各阶段的源码摘要，后来的修订可能改变同一文件。曾经失败的断言也保留在记录中，见第 18、19 条。
- [独立枚举](tools/finite.py)用小例检查边界，不代替一般证明。[阅读页检查](verification/报告检查.json)记录八个实验、所有证明窗口、进度链接、PDF 文字及跳转的核查。

## 复原当时走过的路

[23 次阶段复验](verification/阶段复验.json)每次在不同的空目录重建当时所查的目标和它用到的模块。合计比对 207 个输入摘要，重复用到的文件会重复计数。阶段编号和研究进度编号各有用途。前者对应一次编译，后者记录一次提问或修订，一次提问可涉及多次编译。

第 13 次编译后，有一个引理从一种类型范围推广到任意层级，改动只在 `same_full_state` 的 `Type` 和 `Type _`。复原[当时的文件](记录/阶段13-Hidden.lean.txt)后，整份内容的 SHA-256 与当时留存的[输入摘要](verification/stages/13-Hidden.json)逐字节相符。这个副本只用来重做当时的构建。现在的证明统一用 [Eidos/Hidden.lean](Eidos/Hidden.lean)。

`python tools/check_stages.py --check` 核对各阶段输入、模块依赖和已留存的复验记录。加 `--build` 替代 `--check` 可以分别重编这 23 组目标。这里检验的是各次成功构建。第 18 条中失败的尝试以文字说明保留，未作为成功构建计数。[首个三册测试包的复现结果](verification/三册首次解包.json)对应研究进度第 32 条完成时的版本。

## 怎样重跑

阅读、检索和实验均可离线进行。完整复验请保留三册的相对位置。需要可用的 Lean 4.14.0、Lake 与 Python 3.10 或以上版本，证明部分只用 Lean 附带的库。Windows 双击本目录的 [一键复验](一键复验.cmd) 即可重跑第三册和跨册核对。根目录的 [三册复验](../三册复验.cmd) 顺序重跑三册。

下面的命令从本目录执行。本机已准备好 uv 和 Python 3.12，也可以用同版环境的 `python` 直接运行脚本。

```powershell
uv run --offline --no-project --python 3.12 python tools/verify.py
uv run --offline --no-project --python 3.12 python tools/progress.py --check
uv run --offline --no-project --python 3.12 python tools/book.py --check
```

复验先在空目录只编译 Eidos，再在另一个目录重建对照所需的旧工程，最后接入对照文件。要完全跳过旧册，可在单独副本里运行 `python tools/verify.py --standalone`。两种模式都会写回本目录的复验结果。生成完整阅读页前需要再跑一次不带该参数的完整检查。

追加研究记录后，运行 `python tools/progress.py` 重建根目录的两份进度文件。阅读页和打印版另需 Playwright 和可用的 Chromium，PDF 检查还需要 pypdf 与 PyMuPDF。可设置环境变量 `LOGOS_CHROMIUM` 指向本地浏览器。首次使用须先备好依赖，以下命令使用本机离线缓存。

```powershell
uv run --offline --no-project --python 3.12 --with playwright python tools/book.py --layout --pdf
uv run --offline --no-project --python 3.12 --with playwright --with pypdf --with pymupdf python tools/test_book.py
```

## 留给下一次的可检验问题

固定全部已知观察，把两个候选人互换。若没有一份可独立核对的记录会因此变错，现有观察就还不足以认出那一位。下一步应先找出能区分本人、代答和交接的记录，逐个检查撤去它们后是否重新出现相反的模型。
