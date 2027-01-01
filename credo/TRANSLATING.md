# Help translate Credo · 用你的语言一起读

[Open the editor](../index.html#en/review) · [打开校译页](../index.html#zh-Hans/review) · [Languages · 语言索引](../LANGUAGES.md) · [Outline · 提纲](../README.md)

## A first draft for your group · 先给小组试读

Open `Credo.html` or follow [Lesson 1 in the extracted project](../index.html#en/review/lesson1). The smaller `together.html` is for reading, comparing and printing.

1. Choose a guide you understand. If you need a new edition, choose **Add a language**, enter its language tag and apply it. You can work from that guide alongside English and Chinese.
2. Under **Read together**, select **1**. Start with `loveTitle` and `loveCall`. Ask a listener whether they hear a command to love or a report that we already do. Choose any of the other four lessons the same way. The filter also lists the shared notes and controls.
3. For a new language, add its local name and set `RTL` for right-to-left text if needed. Choose a Bible edition and select **Save a copy · HTML**. Open it to check your words in context. Some writing systems need fonts on the reader’s device.
4. **Local draft** shows how many of the 92 entries you edited. The other lines use the existing translation or English marked `EN`. The draft includes your guide, a parallel reading, English fallback text and the selected built-in Bible passages with their credits. It omits other proposals and user-imported Scripture files.
5. **Save the JSON file separately** to keep editing. To resume, choose the same edition or re-enter the new language tag and open the JSON. Ask a local reader to check names, negation, references and meaning.

打开完整版 `Credo.html`，或完整解压工程后从[第一课](../index.html#zh-Hans/review/lesson1)开始。单独下载的 `together.html` 供阅读、对照和打印。

1. 先选你熟悉的导读语言。若母语尚未收录，展开「新增语言」，填入语言标签并应用。除了中英文，编辑框上方也会显示你所选导读已有的译文。
2. 在「一同研读」中点 **1**。十条内容里，可以先翻译 `loveTitle` 和 `loveCall`，问问同伴能否听出「命令我们去爱」与「我们已经做到」的区别。其他四课也可单独选择。下拉菜单还列出了共用的提示和操作用语。
3. 新语言可填写本地名称。文字从右向左读就选 `RTL`。选择经文译本，点「保存副本 · HTML」。打开文件，检查小组实际看到的标题、经文和问题。设备上可能需要安装相应字体。
4. 试读稿标有「本地试读稿」。数字表示你修改的条数和五课共用的 92 条总数。未改的地方沿用已有译文，缺译时显示带 `EN` 标志的英文。HTML 只带所选导读、对照文字、英文补位和选定的内置经文。其他校译意见和自行导入的圣经文件留在当前标签页。
5. 另存一份 **JSON** 才能继续编辑。下次选中相同的译本，新增语言则重填同一语言标签，再打开 JSON。小组试读后请核对专名、否定词、经文和上下文。

## Try a single sentence

Open the local HTML file, choose a language and follow **Sources → Suggest a correction**. Search for `pL03`. Follow the ID to see the passage in context, then return to the editor. The Chinese and English texts appear together. You can type your suggestion beneath them.

- Filter by chapter, missing translation or proposed changes. A blank field leaves the current wording in place.
- Save a JSON copy before closing or reloading the tab. Open that file in the same edition to resume. Nothing is uploaded. The file contains the language, entry IDs, source pair, previous translations and proposed text.
- For a new edition, expand **Add a language** and supply a tag such as `fr-CA`. Start with the opening story and the limits of the argument. Share only text you are free to contribute.
- Use [book I, page 4](../index.html#fr/page/1-4) and [its French editor](../index.html#fr/review/1-4) to try a book passage. Search for `@1-4` to find the same page. A key beginning with `v.` identifies a passage by the first 16 hex digits of the Chinese text's SHA-256. Identical passages share a translation. Check every context before editing a short heading or a table cell.
- A proposal can include both study and book passages. When opening a new edition, include at least one study entry, such as `loveCall`.

## 先试一句

打开 `index.html`，选你熟悉的语言。到“原始资料”里选“建议修改”，搜索 `pL03`。左边是中文，右边是英文释义，下方是当前译文。手机上三者依次排列。可以按词句、经文题号或条目标识查找。

1. 先顺着条目标识回到正文，读一读这句话在论证里起什么作用。数字、真假和依赖关系由程序读取。
2. 只改需要改的句子。筛选框可以只列英文补位的条目，或只列有改动的条目。
3. 选“保存副本 · JSON”。修改只留在当前标签页，关闭或刷新前记得保存。以后可在同一版的校译页打开这份文件继续。
4. 读本不会上传文件。若愿意分享修改，请自行把建议文件交给维护者。文件中有语言、条目标识、对应的中英文、旧译文和建议译文。不要写进私人信息或未经许可的圣经译文。

五册正文也可以逐页校译。打开[法语第一册第 4 页](../index.html#fr/page/1-4)，再看[本页的校译条目](../index.html#fr/review/1-4)。也可以直接在校译页搜索 `@1-4`。正文标识以 `v.` 开头，后面 16 位对应同一段中文。相同文字在多处出现时，共用同一条译文。请留意表头、否定词和人名在不同上下文中是否仍然合适。

没有你的语言时，在校译页展开“新增语言”，填写语言标签，例如 `fr-CA`。已有版本可以直接在语言菜单选择。新版本至少要有一条导读或研读条目。可从 `loveCall` 与 `lovePoint` 开始。

## What to check · 一句怎样算译对了

| Key · 标识 | Check | 检查点 |
| --- | --- | --- |
| `loveCall` + `lovePoint` | Does the wording preserve the difference between a command and an action? | 命令人去爱，与人已经做到，能否听出不同？ |
| `pL03` + `a52` | Swap the two people and check both directions of the relationship. | 一个方向的行动与彼此相爱不同。检查交换两个人后说的是什么。 |
| `pH03` | The rule must work for any candidate. Avoid assuming the answer. | 这条规则涉及任何候选人，文中不能先认定结论。 |
| `p20`, `p25` + `a09` | Keep “begotten” distinct from “created.” Check the identity of the Word in John. | “受生”“受造”是否有不同的表达？“道”指向谁？ |
| `pB04` + `pB05` | Keep Simeon in Luke 2 distinct from Simon Peter. Check the order of seeing and dying. | 西面去世前所见的，是一位怎样的人？ |
| `dR09` + `sR09` | Lack of support leaves the question open. Keep uncertainty distinct from falsity. | 两份记录都符合所给材料时，应当保留尚不能断定的部分。 |
| `pG01` – `pG05` | Check who, how many, when and where. “Someone each day” and “the same person every day” differ. | 核对同一个人、所有人、某个人、聚集的日子和相见的地点。 |
| `tC010` + `uC010` | Distinguish what a letter stands for from the reason for accepting a premise. | 字母所代表的句子、采用它的理由，应逐条分清。 |

Read the sentence aloud. Ask another reader to restate it in their own words. Use the terms Christians in that language would recognize, and preserve the scope of the argument when traditions differ. Recheck personal names, negation, numbers, verse references and text direction. An automatic check cannot certify theological accuracy.

读出声来，听听普通读者怎样复述。一起查经时，把分歧记在具体的经文和编号上。遇到教派用语差异，保留论证原来的范围，另记备选用词。请让熟悉当地教会用语的人复读，并检查否定词、专名、经节和双向文字排版。

## For editors · 维护者操作

Run from the project root. Preview the differences before accepting them.  
在工程根目录运行。第一条只预览，确认每项修改后才执行第二条。

```sh
python credo/translate.py Credo-fr-proposal.json
python credo/translate.py Credo-fr-proposal.json --apply
python credo/build.py
python credo/verify.py
```

The example uses the private-use test code `qaa`. Replace the example values with the chosen language tag, its three-letter code, four-letter script, local name and English name. Add `--apply` only after review. The Chinese display name is optional.  
新增语言示例使用保留的测试代码 `qaa`。请换成实际的语言资料。先预览，通过内容复核后再加 `--apply`。中文名可省略。

```sh
python credo/translate.py Credo-qaa-proposal.json --new --iso qaa --script Latn --native "Example" --english "Example" --chinese "示例"
```

- 核对 `source/languages.json` 中的文字方向、别名和圣经语言对应。没有可信对应时，将 `link`、`web`、`titles` 留空。检查设备是否有合适的字体。
- 请用读者熟悉的圣经目录核对 `read/<语言标签>/scripture.md` 的卷名。若需更改导读用名，在 `source/languages.json` 对应项填写 `bookLabels`，按 `source/bibles.json` 中的 `order` 排列 66 个不同的显示名。经文编号和原译本信息保持不变。
- Check the book names in `read/<tag>/scripture.md` with readers who use that Bible. To supply local names, set `bookLabels` for the edition in `source/languages.json`. Use 66 distinct labels in the `order` given in `source/bibles.json`. Retain Bible identifiers and translation credits.
- 修订若撞上已改变的原文或旧译，工具会停止。简繁中文与英文研读条目只能预览。英文五册正文可以单独修订，修订后请另查依赖这些文字的其他译稿。
- `--apply` updates the affected files under `locales` and `volumes` and the registry if needed. The tool rejects an unknown or repeated key, mismatched source text or a conflicting prior translation. Both Chinese editions and the English study text require source-level review. Changes confined to the English book text can be applied. Revisit dependent translations after such an edit.
- 发布前运行 [完整测试](README.md) 并在正在修订的语言中重新打开正文。Run the full checks and read the revised passage in context before publishing.
