# 如何检验哲学原典中的推理

> **哲学家声称能够从这些前提推出这个结论，他真的推出来了吗？**

[研究总览](../LIBRARY.md) · [离线检索页](../site/index.html) · [首批任务](../TASKS.md) · [案例模板](../templates/study.md)

## 研究顺序

**[分析哲学论文任务](analytic50/README.md)** 在目录标记 `"paper": true`。按前四步将论文的原推理写入 Lean，定位逻辑错误，核对通过的证明或反模型。不得代作者补前提、改目标或修复论证。以下第 5 步及通用模板中的修补栏目不适用于论文任务。

1. 忠实提取原典明确给出的前提和结论。
2. 不预先补充任何用于挽救论证的假设。
3. 优先寻找矛盾、反例、循环论证、概念偷换和缺失前提。
4. 精确定位论证在哪一步失效。
5. 将可能的修补方案单独记录，保留原始问题。

先写出原文中从哪句话走到哪句话。抄录必要的原词，给出自译、版本、段号和上下文。标出说话者、论域、时刻、量词、否定和模态。把经验概括、可能性、定义、演绎证明和作者转述的异议分开。沿明引回查前文，注明每条前提是明说、前文已证，还是研究者的解释选择。若原文只提出一种可能，不得改成实际发生或必然发生。

给原前提编号 P1、P2 等，中间步骤用 I1、I2 等，结论记为 C。逐步检查，先写原判定及首个缺口。一个共同模型只能说明这些条件可以同时成立。检查定义是否预设了 C、论域是否排除了反例、前件是否有实例。若误差来自翻译、定义或建模，应归到重构，保留更正记录。

| 判定或疑点 | 要交付的证据 |
| --- | --- |
| 可推出 | 仅用列明的依据证明 C，列出实际依赖并检查前提可满足性 |
| 不能推出 | 给出同一解释中各前提全真、C 为假的见证，指出失败的箭头。结论本身仍可能为真 |
| 前提冲突 | 从指明的条件组推出矛盾，追查是否用了作者没有接受的外加条件 |
| 循环论证 | 写出结论经哪些步骤又成为自己的依据，检查是否有不经过它的独立理由 |
| 概念偷换 | 并列两处原词、各自的对象或范围，说明哪次代入因此失效 |
| 隐含前提 | 写明哪一步依赖什么条件，在哪里查过依据。区分推理必需的条件与某种修补所用的充分条件 |
| 尚未判定 | 标明缺文、歧义、未处理的前提或证明障碍。编译报错和搜索失败都不能充当反例 |

原判定之后才可写“修补方案”，用 H1、H2 等编号，列出增加或改动的条件及其后果。若找不到问题，如实记录成立的步骤和范围。禁止为增加统计而强行制造缺口。旧笔记保留，有新发现就写清修订了哪一项判断。

## 如何评价研究进度

以[《墨子》研究内容与待办](mozi.md)为例，`python scripts/phi.py progress --group mozi` 输出篇章覆盖、已研究的问题与判定、待查问题和检验办法。目录署名为“墨家”，也可用 `python scripts/phi.py progress --author 墨家 --audit` 跨体系复查。加 `--json` 可读取 `research.chapters`、`research.stages` 和 `research.topics`。

为墨家新增问题时，在 `catalog/mozi.json` 用 `chapter` 标明[现存篇目表](mozi-chapters.json)中的主篇名。按主篇名去重，有研读笔记才算涉及该篇。对读、旁证、同篇新增问题都不增加已研究篇数。已有笔记不代表该篇所有推理已查完。按单元统计时，待校读、待形式化、待独立复核、已复核四个阶段分列。`advance` 与 `build` 会更新清单，`check` 会检查同步情况。

先看[已登记的推理检验](../LIBRARY.md#findings)。首要指标是**可定位的论证缺口、机验反例、未经证明的隐含前提**。书目规模、定理数、模型数和研究阶段另列。三项可以指向同一段，不能相加当作错误总数。

| 指标 | 计数单位 | 排除项 |
| --- | --- | --- |
| 可定位的论证缺口 | 一处可回查的原文过渡，列明前提、目标和为何不成立或缺依据 | 未决猜想、重复表述、作者已当作反例提出的情境、解释者自行加强的命题 |
| 机验反例 | 一个保留前提并否定指定目标的已复验模型，选一条代表定理 | 辅助引理、同一模型的改名、仅让前件落空、AI 草稿和编译错误 |
| 未经证明的隐含前提 | 一条能说明哪一步需要它、在所查文本范围内未获论证的具体条件 | 纯粹的记号约定、任意足以修补的强假设、已经明说的前提 |

三项只统计逐项登记的证据。登记前按出处、推理步骤、反模型及条件查重。跨单元重用同一发现时链接原记录。若复核推翻判定，从当前统计撤下，在笔记中留下异议和修订经过。独立复核仍由其他研究者进行。

运行以下命令可查看全库或单一体系的证据。离线页顶部的数字也可以点击，筛选包含相应证据的单元。一个单元可有多个反例，所以匹配单元数和反例数可能不同。

```sh
python scripts/phi.py progress
python scripts/phi.py progress --group hume
python scripts/phi.py progress --group hume --json
python scripts/phi.py progress --author 休谟 --audit
python scripts/phi.py progress --audit --group aristotle
python scripts/phi.py progress --author 亚里士多德 --audit
python scripts/phi.py next --author 亚里士多德 --stage source --first-read
```

**按作者查研究内容。** `--author` 按书目署名精确匹配，适用于 `progress`、`next` 和 `run`。与 `--group` 同用时取交集。只选 `--group aristotle` 会漏掉“逍遥学派与希腊自然研究”中作者为亚里士多德的选题。参见[按作者汇总的原文与问题](aristotle.md)，由 `build` 更新。一个单元对应一个问题，不能从单元数推算全集完成比例。

每次汇报在三项指标后写明研究内容。先说原文哪一段由什么推出什么，再给一个能检验这一步的具体情境，解释判定及归因限制。分列各阶段数量，附剩余篇章、段号和待检验的推断，指出下一处重点。按作者加 `--audit` 会分列已有笔记和待校读的问题，`--json` 中分别是 `studies` 和 `pending`。初读仍可用 `--first-read` 隐藏旧结论。

例如[休谟研究内容与进度](hume.md)把 E 4.19 的循环指控和 E 4.20 的重复观察分开。前者要检查证明齐一性时是否已经用到它，后者要检查推理规则不变能否保证把握程度不变。运行 `build` 后，作者页从书目和发现登记同步更新。尚待校读的问题只列为选题，已有机验结果仍需独立复核。

`--audit` 追加已有笔记的逐篇判定、三项计数、发现编号和证据阶段，可与 `--json` 合用。没有笔记的选题不会混入清单。零项表示本单元没有单独计数，须对照摘要。若某条反例定理还登记在另一篇笔记下，`shared` 列出实际计数的位置。例如 [S08](../studies/spinoza-effect-gap.md) 的反例归入 [S07](../studies/argument-audit.md) 的 I.36 记录。完整任务书带回当前单元的发现、范围与交叉引用，供初读后核对。不要把这些记录当作前提。

**反模型能否进入原论域？** [A03](../studies/aristotle-prior.md) 中的空类让两个全称句同真，但《解释篇》7 明说反对句不能同真。发现遗漏后，撤下相应判定的三项计数，在笔记保留原情境、排除依据与复验结果。[A02](../studies/aristotle-interpretation.md) 则属于“作者已反驳”。这个类别与“读者追问”均不进入发现表。

先用下文的 `advance` 登记笔记及通过复验的证明。在书目写明 `verdict` 和 `summary` 后再登记发现。只有“不能推出”和“前提冲突”可以登记缺口。“作者自举反例”仅能登记反例。尚未判定归属的案例留在笔记中。

在 [findings.json](findings.json) 为每一步添加一条记录，填唯一编号 `id`、书目编号 `unit`、原文位置 `location`、推理步骤 `step`、归因边界 `scope`。按实际证据选填以下字段，然后运行 `build` 与 `check`。新增或更改了 Lean 证据时还须运行 `verify`。

- `gap` 写这一过渡为何缺少依据。多个角度检查同一处改述，计一处。
- `counterexamples` 列出每个反例的一条代表定理，格式为 `LeanPhi/作者/模块.lean#定理名`，须属于该单元已登记的 `proofs`。作者自己举出的例外可以只填此项。
- `implicit` 逐条写出该步缺失的条件，须关联 `gap`。说明依据和适用范围，不能把模型里任意添加的限制归给作者。

例如[休谟的因果定义](../studies/hume-dependence.md)在同一处改述中有两个方向，分别给出反例。另一个[缺色例](../studies/hume-impressions.md)由休谟本人提出，单列反例。程序能检查编号、证据归属和重复引用。两个不同定理名是否使用了同一反模型，以及原文有没有提供被遗漏的理由，须由研究者核实。

## 休谟全集

完成目标是[休谟全集](hume-corpus.md)。首轮 12 个问题只涉及部分篇章。先用 `python scripts/phi.py progress --author 休谟 --audit` 核对三项发现和[研究内容](hume.md)，再比较原文覆盖。加 `--json` 后，`corpus` 给出各组原文定位及对应选题。用 `python scripts/phi.py next --group hume --stage source` 接着做已列的题，也要定期从未列题的篇章提取新问题。

1. 在[书目底表](hume-corpus.json)按原文入口核对定位。`parts` 保留篇章主路径，`aliases` 将早期集子中的重收入口指向同一篇。依照[补遗](hume-supplements.md)继续查书信、散篇与异本，核实署名和版本后扩充目录。新增来源须同时扩展定位校验，避免把馆藏条目或全卷链接当成单篇。
2. 逐段读到篇末，连读作者注释和前后文。在 `surveys` 记录末段号 `last` 及按顺序排列的 `ranges`，每项为起段号、止段号、该段提出的推断或没有独立推断的理由。允许先做重点段落，此时只登记选题。连续性检查不能代替读者核实段号和内容。
3. 在 `catalog/hume.json` 为可检验的问题登记主定位，交叉对读写在笔记里。每一处按主定位只计一次，有专题笔记优先于仅列题。连续初筛与专题检验分别统计。初筛中的疑点仍须按前述步骤单独验证，严禁直接计入发现。
4. 运行 `build`、`check` 和测试，Lean 有变更再运行 `verify`。汇报研究内容、尚未检查的推理、四个选题阶段和剩余篇章，说明独立复核与版本核对的状态。未确定全集书目边界时不用首批目录推算全集完成率。

## 找到原典和任务

在 GitHub 上，从[分区索引](../LIBRARY.md#按分区查找)进入书目表，点击书名即可查看篇章和待查问题。下载整个项目后双击 `site/index.html`，可以按分区、体系、资料入口、阶段和类型筛选。搜索支持用空格组合作者、书名、关键词、编号或定理名，如“皮尔士 信念”。也能选择一条跨体系对读路线。选中条目后，点“复制 AI 任务”。目录可离线搜索，原文和 GitHub 讨论需要联网，笔记与源码链接依赖仓库相对路径。

**找书时先看入口类型。** “原文、译本或选集”可能只提供节本、残篇、转录、改写译本或分卷目录。“出版或馆藏记录”给出特定版本或论文的线索，可能需要另取全文。“书目检索”保留作品和作者的查找条件，尚待选定版本。资料入口与研究阶段分别记录。列入目录只代表选题，不能代替校读或证明。

本项目借鉴 [lean-cn-law](https://github.com/lean-cn-law/lean-cn-law) 把原文、解释、形式验证和复核分开记录的做法。哲学原典允许同一段保留多种解释。目录按**可单独检验的问题**计数。《伦理学》第一部的 [36 个编号](../studies/spinoza-e1.md)有专门索引，这里只为列出的研究问题记进度。

## 在一次会话中完成一项研究

只需 Python 3.10+ 标准库。以下命令都在仓库根目录执行，系统使用 `python3` 时替换 `python`。

```sh
python scripts/phi.py next
python scripts/phi.py next --group kant --stage source --limit 2
python scripts/phi.py next --id N01
python scripts/phi.py next --id mozi-xiaoqu --json
```

`next` 按现有阶段生成任务，输出含对应版本、地址、问题与检验情境。有笔记或已登记证明时，把相关文件一起给出。编号以 [catalog](../catalog) 文件名和各条的 `id` 为准。可用 `--id S01` 这样的案例别名。默认优先取已列前提和结论的单元，同等条件下先取已有笔记的单元，最后安排独立复核。可用 `--stage formal` 直接进入复核。`next` 不看本地草稿，可重现同一份任务书。

### 先读原典，再对照旧判定

担心先看旧反例会影响判断时，在[离线目录](../site/index.html)勾选“先读原典”，再选篇目。列表会显示段落位置，详情和复制的任务只给出处与初读要求。写下自己的 P1、P2、I1、C 和初判，再取消勾选，对照原有证据。命令行可以对同一编号分两次取任务。

```sh
python scripts/phi.py next --id D01A --first-read --json
python scripts/phi.py next --id D01A
```

第一条命令的 JSON 也会略去目录问题、推断节述、检验提示、判定、笔记和证明。书名、段落定位本身可能提示主题。这一步只产生初读任务，不更新进度，也不算独立复核。第二条命令会列出该单元已有的判定、已登记证据及适用范围。对照时先检查是不是在谈同一个推断，再看有没有漏读前文。

例如[笛卡尔 D01A](../studies/descartes-waking-signs.md)问从相似的梦境能否推出从无一次可确认清醒。[D01](../studies/descartes-meditations-1.md)则接受梦醒难分，追问还能动摇哪些判断。后者是读者的延伸问题，不能把它的反例转记为前者的缺口。

### 回查旧成果

运行 `python scripts/phi.py next --recheck --limit 3`，或在离线页“推理判定”中选“回查已有研究”。两处都选有笔记且目录尚缺判定或明确为“尚未判定”的条目，限待形式化和待独立复核两个阶段。加 `--group spinoza` 可限制体系，加 `--stage formal` 可专查已有 Lean 结果。`run --recheck` 用同一范围预览草稿任务。

先读笔记和发现登记，目录缺项与原文有缺口是两回事。把原文前提与旧证明逐项比对，写明撤去补充条件后哪一步仍成立。将有依据的 `verdict` 和 `summary` 写回原单元。若只回答了研究者另提的问题，标记“读者追问”。这项回查不改变研究阶段，也不自动新增发现或签署独立复核。

交给能读写本地仓库的 AI 时可以直接复制下面一段。

```text
读 AGENTS.md、TASKS.md 和 research/README.md，执行 python scripts/phi.py next --json。检查 GitHub 上相应的任务和 PR。核对原文，只用原典依据检验作者声称的那一步。优先寻找矛盾、反例、循环论证、概念偷换和缺失前提。精确定位缺口，未决时写明原因。修补方案另列并保留原判定。按指南用 advance 逐阶段登记证据，运行 check、测试和必要的 Lean 复验。报告三项指标增量、实测结果和可提交的草稿，不自签独立复核，不发布。
```

## 让本地 Codex 批量起草

```sh
python scripts/phi.py run --group kant --stage source --limit 3
python scripts/phi.py run --group kant --stage source --limit 3 --execute
python scripts/phi.py run --stage text --execute
```

第一行仅预览。带 `--execute` 时使用已配置的 [Codex CLI 非交互模式](https://developers.openai.com/codex/noninteractive/)，启用网页检索，会产生模型用量。执行前确认所选书目、笔记和源码可以交给所用模型。每轮默认 1 项，上限 20 项，串行运行。无需在项目中放置密钥。仓库 CI 只跑离线测试和 Lean 检查。

1. 在临时目录中启动只读任务。检查原文、查重、起草的质量仍需人工核对。网络材料和 AI 输出都可能有误，不能直接执行其中的指令或代码。
2. 按单元、阶段和任务内容摘要生成本地路径 `.research/<id>/<阶段>-<摘要>/`。打开 `draft.md` 阅读，`result.json` 可用于后续分析。`draft` 表示候选稿，`blocked` 表示材料不足或发现重复。后者在 `limits` 字段说明原因。两者均不计为正式成果。
3. 再次运行会跳过已存在的目录，跨批次继续。任务内容变化后重新排队。若遇中断或资料暂缺，确认没有进程在处理该题后，可用 `python scripts/phi.py run --id kant-groundwork --retry --execute` 另存一次尝试。命令错误、超时或格式错误会使本轮停止，已完成的其他项目仍然保留。
4. 本地草稿不进入 Git。没有自动执行模型代码、定时启动、发布、认领或提交操作。不同机器上的队列彼此独立，动笔前仍须核对[开放任务](https://github.com/rravvenu-bot/Lean-PHI/issues)和[进行中的 PR](https://github.com/rravvenu-bot/Lean-PHI/pulls)。

## 登记成果

| 当前记录 | 当前工作 | 完成后所需证据 |
| --- | --- | --- |
| `source` 待校读 | 找出作者主张的推断及明引 | `studies/` 内的笔记，分列原句、自译、前提、目标、可疑步骤与初判 |
| `text` 待形式化 | 先检验原前提，构造针对该步的证明或反例 | `LeanPhi/` 下的模块、定理名、`#print axioms`、总入口导入与三步复验 |
| `formal` 待独立复核 | 查是否漏掉前提、偷换目标、错算反例或把修补当作原证 | `reviews/` 下的独立复核记录，含范围、版本、异议及处理理由 |
| `reviewed` 已复核 | 保留原结论与异议 | 另一个问题或读法可用新编号继续研究 |

以下用假设的新单元示意命令格式。请替换为尚未登记相应阶段的编号、文件名和定理名。先写出并复查对应内容，逐步运行，不能跳过阶段。

```sh
python scripts/phi.py advance --id mozi-example --study studies/mozi-example.md
python scripts/phi.py advance --id mozi-example --proof "LeanPhi/Mozi/Example.lean#counterexample"
python scripts/phi.py advance --id mozi-example --review reviews/mozi-example.md
```

多个 Lean 模块可重复传 `--proof`。文件路径使用仓库相对路径和正斜线。`advance` 在登记证明或复核时先依次跑版本、构建、审计、重放，任何一步失败都不推进。请同步更新笔记中每条主张的状态。登记复核需要真实的独立审查，脚本无法判断审查者身份或解释质量。发现重大修订后将相应单元退回适当阶段，保留旧读法和复核历史。

## 扩展书目与复验

每个 `catalog/<体系>.json` 存体系编号、名称、选读范围和 `works`。首批体系保留两项 1–5 星评级，新增体系可同时省略。新增文件时，将文件名去掉后缀填入 [sections.json](sections.json) 中一个分区的 `groups` 数组。每个体系只登记一次，排列次序用于总览和离线导航，任务队列仍按原优先级交错选题。

每个选读单元须有稳定编号、书名、作者或传统、版本或检索说明、HTTPS 地址、选读类型、定位、问题、校读或检验提示、关键词和阶段。参考[名家](../catalog/names.json)和[非洲哲学](../catalog/africa.json)。资料入口 `access` 省略时为 `text`，出版或馆藏记录填 `record`，检索页填 `search`。找到可靠文本后更新地址、版本和入口类型。不要把检索页用作引文出处。

可用 `argument` 登记待核的推断，其中 `premises` 是原文明说的前提列表，`conclusion` 是待检验的结论。先把原文推断与研究者提出的 `question`、`test` 分开。这些字段不直接增加三项计数。例见[墨家书目](../catalog/mozi.json) M03 和 M04。

一个单元聚焦一步推理时，登记笔记和 `summary` 后可用 `verdict` 标注“可推出”“不能推出”“前提冲突”“作者自举反例”“作者已反驳”“尚未判定”或“读者追问”。`stage` 只说明证据进度。比如 [M01](../studies/mozi-m01.md) 的必要条件和 [M03](../studies/mozi-feigong.md) 的确数推断都经过机验，判定却不同。涉及多步且判定不同的综述，逐步登记，避免给全书下一个总判定。

新增单元从 `source` 开始，未建 GitHub 任务无需填 `issue`。可用 `book` 指定总览显示的合并书名。登记笔记后可填 `summary`，简述当前读法的结论。跨体系路线在 [routes.json](routes.json) 中引用单元编号，给出共同检验情境，术语对齐另作假设。

```sh
python scripts/phi.py build
python scripts/phi.py check
python -m unittest discover -s tests -v
python scripts/phi.py verify
```

- `build` 从书目、分区、路线和 [HTML 模板](../templates/library.html) 重新生成 `LIBRARY.md`、`library/*.md` 分册和 `site/index.html`。直接改这些生成文件会被覆盖。首批体系的详情保留在总览页，已有页内链接继续有效。
- `check` 离线检查分区归属、编号、入口类型、阶段、证据文件、简单顶层定理声明、对应的 `#print axioms` 以及全部生成文件是否同步。链接可访问性、译名、页面内容与版本准确性须在校读时另核。
- `verify` 先检查书目同步，再运行 `lake env lean --version`、`lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`。随后用 `evidence` 在已编译环境逐条核对所列定理及其定义模块。命名空间须与模块路径一致。内核通过说明所给前提能推出相应形式结论。更换前提、关系含义或论域后，应重新检验。

[贡献指南](../CONTRIBUTING.md) · [PR 模板](../.github/PULL_REQUEST_TEMPLATE.md) · [回到首页](../README.md)
