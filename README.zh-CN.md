# Credo · 信仰演算

**[English](README.md) · [简体中文读本](read/zh-Hans/README.md) · [繁體中文](read/zh-Hant/README.md) · [选择语言](LANGUAGES.md) · [下载离线版](https://github.com/Anehta/Computable-Faith/releases/latest)**

*Credo* 在拉丁语里是“我信”。我们把一个信仰问题写成一连串可以查验的步骤。你可以从一句结论追溯到它的理由，也可以试着撤掉一个前提，看看哪些结论依然成立。不同语言的读者可以按相同的页码和题号一起读。

## 从一杯水开始

> 耶稣吩咐我们彼此相爱。单凭这道命令，就能断定我们已经做到了吗？

![两种分水方式。一个人把水分给邻舍，另一个人把两杯水都留给自己。](credo/web/lesson-1.svg)

翻到《约翰福音》13 章 34 节。想象两个人听见了同一道命令，一个人把水分给邻舍，另一个人把水全留给自己。这个故事里，哪些话来自经文？若要知道两个人究竟怎样做，还需要什么信息？

- **小组看图共读。** 先看[分水](read/zh-Hans/lessons.md#1)，每个人都说说自己的答案，再展开说明。也可以试试[第三天的记录](read/zh-Hans/lessons.md#2)和[两位君王](read/zh-Hans/lessons.md#3)。
- **按经节查找。** 在[约翰福音索引](read/zh-Hans/scripture.md#jhn)查找 `13:34`。同一行的 `L·1` 是故事，`P·L03` 是[关于人会怎样做的前提](read/zh-Hans/premises.md#l03)，`B·J15` 是查经题。
- **试着撤掉一个理由。** 读[第 52 项结论](read/zh-Hans/claims.md#52)，在离线读本中关掉 L03，保留其余 143 条前提。能保证的结论从 49 项变成 48 项。把两个人的位置互换后，还需要核对哪个方向的爱？

## 五册提纲

五册共 592 页。书名和页码都可以在 GitHub 上直接打开。

| 册 | 从一个问题读起 |
| --- | --- |
| 一 · [从「我」到邻舍](read/zh-Hans/book-1-1.md#1) | 还不知道哪份水归自己时，我愿意留多少给邻舍？[第 4 页](read/zh-Hans/book-1-1.md#4) |
| 二 · [从存在到基督？](read/zh-Hans/book-2-1.md#1) | 只承认有东西存在，能否断定第三天发生了什么？[第 2 页](read/zh-Hans/book-2-1.md#2) |
| 三 · [存在的内在结构](read/zh-Hans/book-3-1.md#1) | 每天有人在位，就一定是同一位君王吗？[第 2 页](read/zh-Hans/book-3-1.md#2) |
| 四 · [少量公理与教义](read/zh-Hans/book-4-1.md#1) | 从“凡受造的都藉道而有”到“道不受造”，中间用了什么？[第 2 页](read/zh-Hans/book-4-1.md#2) |
| 五 · [认出基督](read/zh-Hans/book-5-1.md#1) | 如何从见证认出基督？为什么仍盼望他再来？[第 2 页](read/zh-Hans/book-5-1.md#2) |

另有 [265 道经文题](read/zh-Hans/questions.md)。在[空墓这一题](read/zh-Hans/questions-3.md#r09)中，两份记录都承认墓中没有遗体，也都承认门徒听见了消息，却对耶稣是否复活给出不同判断。展开“核验”之前，先想想还需要哪些见证。

[原版五册导读](五册导读.md) · [17 页入门 PDF](output/pdf/我们的形式化系统.pdf) · [五册原版入口](开始阅读.html) · [144 条定本](公理定本144/README.md) · [定本 PDF](output/pdf/144条公理与49项结论.pdf)

## 计算机能核对什么

只要有一种情形符合全部前提，结论却不成立，这组理由就还不够。找到反例之后，信念本身的真假仍要另行考察。

| 模型中的起点 | 可以保证的结论 |
| --- | ---: |
| 只有 A0，承认至少有一样东西存在 | 0 / 49 |
| 旧表 122 条前提 | 41 / 49 |
| 旧表加 22 条，共 144 条，含 A0 | 49 / 49 |

[144 条前提](read/zh-Hans/premises.md)和 [49 项结论](read/zh-Hans/claims.md)分别编号。49 项中有 3 项也能从其余 46 项推出。数字取决于采用的清单和分题方式。

**Lean 核对形式推理。** 经文怎样理解、历史见证是否可信、我们接受哪些前提、愿不愿意照着去做，都需要人亲自分辨。

## 下载与共读

两个 HTML 读本首次打开默认显示英文。在语言菜单里选“简体中文”即可切换。完整读本在浏览器允许时会记住上次的选择。带有语言标记的链接和小组副本按指定语言打开。

| 下载 | 使用方法 |
| --- | --- |
| [together.html](https://github.com/Anehta/Computable-Faith/releases/latest/download/together.html) | 在浏览器里打开图解五课。可选两种导读语言，另选经文译本，适合手机、小组共读和打印。 |
| [Credo.html](https://github.com/Anehta/Computable-Faith/releases/latest/download/Credo.html) | 单文件完整读本，含五册、经文题、互动推理和校译工具。 |
| [Credo-EPUB.zip](https://github.com/Anehta/Computable-Faith/releases/latest/download/Credo-EPUB.zip) | 解压后打开目录，选择要放到阅读器里的电子书。 |
| [Credo.zip](https://github.com/Anehta/Computable-Faith/releases/latest/download/Credo.zip) | 完整工程，含中文原著和 Lean 源码。请完整解压并保留目录结构。 |
| [SHA256SUMS.txt](https://github.com/Anehta/Computable-Faith/releases/latest/download/SHA256SUMS.txt) | 上述四个文件的 SHA-256 校验值。 |

工程解压后，可从本地打开[中文读本](index.html#zh-Hans/home)、[中英双语共读](together.html#zh-Hans+en/first/source)、[推理试验](index.html#zh-Hans/trial)和[认出基督](index.html#zh-Hans/title)。在 GitHub 上直接阅读请用[图解五课](read/zh-Hans/lessons.md)。

## 语言、经文和复验

- [语言表](LANGUAGES.md)列出 330 个读本版本，按语言标签首段合并为 317 组。330 版有完整导读，161 版收齐 3,096 项研读内容，45 版收齐五册正文，含简体和繁体中文。
- 译稿含机器翻译。缺译处标 `EN` 并显示英文。讲授前请按编号核对原文、专名、否定词和经文出处。可以从[第一课的十句话](index.html#zh-Hans/review/lesson1)开始试译，详见[校译说明](credo/TRANSLATING.md)。
- [圣经语言表](SCRIPTURE.md)单独统计经文。离线节选来自 434 个圣经版本，涉及 362 个语言代码。各版沿用各自的[来源声明和使用条款](credo/source/passages.json)。仅供非商业使用的增补版可按[构建说明](credo/README.md)在本地生成，未收入常规下载包。

在工程根目录运行。前两条只需 Python 3.10 以上，最后一条还需要 Lean 4.14.0 和 Lake。

```sh
python credo/build.py --check
python 公理定本144/audit.py --quick
python 公理定本144/audit.py --whole
```

[构建与来源](credo/README.md) · [读本核验报告](credo/verification.json) · [Lean 证明入口](公理定本144/Edition144.lean)
