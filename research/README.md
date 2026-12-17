# 让 AI 接着读下一段

[研究总览](../LIBRARY.md) · [离线检索页](../site/index.html) · [首批任务](../TASKS.md) · [案例模板](../templates/study.md)

想按兴趣阅读，下载整个项目后双击 `site/index.html`。可以输入“白马”“必要条件”或定理名，按体系、阶段、类型筛选，也能选择一条跨体系对读路线。选中条目后，点“复制 AI 任务”。目录可离线搜索，原文和 GitHub 讨论需要联网，笔记与源码链接依赖仓库相对路径。

本项目借鉴 [lean-cn-law](https://github.com/lean-cn-law/lean-cn-law) 把原文、解释、形式验证和复核分开记录的做法。哲学原典允许同一段保留多种解释。目录按**可单独检验的问题**计数。《伦理学》第一部的 [36 个编号](../studies/spinoza-e1.md)有专门索引，这里只为列出的研究问题记进度。

## 在一次会话中完成一项研究

只需 Python 3.10+ 标准库。以下命令都在仓库根目录执行，系统使用 `python3` 时替换 `python`。

```sh
python scripts/phi.py next
python scripts/phi.py next --group kant --stage source --limit 2
python scripts/phi.py next --id N01
python scripts/phi.py next --id mozi-xiaoqu --json
```

`next` 按现有阶段生成任务，输出含对应版本、地址、问题与检验情境。有笔记或已登记证明时，把相关文件一起给出。编号以 [catalog](../catalog) 文件名和各条的 `id` 为准。可用 `--id S01` 这样的案例别名。默认先取已有文本的形式化工作，再取待校读的核心单元，最后是复核。相同阶段、类型下按条目在各体系中的位置交错排列。`next` 不看本地草稿，可重现同一份任务书。

交给能读写本地仓库的 AI 时可以直接复制下面一段。

```text
读 AGENTS.md、TASKS.md 和 research/README.md，执行 python scripts/phi.py next --json。检查 GitHub 上相应的任务和 PR，有人正在做就换一项。对照版本、原段和上下文，完成一个单元当前阶段的工作。保留旧解释，给出区分例和假设。材料不够就报告缺口。写入相应的 studies 或 LeanPhi 文件，按指南用 advance 登记已经核实的笔记或通过检查的证明，运行 check 和测试。不要替自己签署独立复核。返回可提交的草稿和实测结果，不发布。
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
| `source` 待校读 | 核对版本与前后文，提出备选读法 | `studies/` 内的笔记，分列原句、自译、假设和区别情境 |
| `text` 待形式化 | 保留读法，构造条件定理和非空实例或反模型 | `LeanPhi/` 下的模块、定理名、`#print axioms`、总入口导入与三步复验 |
| `formal` 待独立复核 | 对照原文、符号和实测结果 | `reviews/` 下的独立复核记录，含范围、版本、异议及处理理由 |
| `reviewed` 已复核 | 保留原结论与异议 | 另一个问题或读法可用新编号继续研究 |

下面以《工具论·前分析篇》为例说明命令格式。文件名和定理名是假设的未来成果。先写出并复查对应内容，逐步运行，不能跳过阶段。

```sh
python scripts/phi.py advance --id aristotle-prior --study studies/aristotle-prior.md
python scripts/phi.py advance --id aristotle-prior --proof "LeanPhi/Aristotle/Prior.lean#barbara,emptyMinor"
python scripts/phi.py advance --id aristotle-prior --review reviews/aristotle-prior.md
```

多个 Lean 模块可重复传 `--proof`。文件路径使用仓库相对路径和正斜线。`advance` 在登记证明或复核时先依次跑版本、构建、审计、重放，任何一步失败都不推进。请同步更新笔记中每条主张的状态。登记复核需要真实的独立审查，脚本无法判断审查者身份或解释质量。发现重大修订后将相应单元退回适当阶段，保留旧读法和复核历史。

## 扩展书目与复验

每个 `catalog/<体系>.json` 存体系编号、名称、两项 1–5 星评级、主线和 `works`。每个选读单元须有稳定编号、书名、作者或传统、所链版本、HTTPS 地址、核心或延伸或对读类型、定位、问题、情境、关键词和阶段。参考[名家](../catalog/names.json)。新增单元从 `source` 开始，未建 GitHub 任务无需填 `issue`。可用 `book` 指定总览显示的合并书名。登记笔记后可填 `summary`，简述当前读法的结论。跨体系路线在 [routes.json](routes.json) 中引用单元编号，给出共同检验情境，术语对齐另作假设。

```sh
python scripts/phi.py build
python scripts/phi.py check
python -m unittest discover -s tests -v
python scripts/phi.py verify
```

- `build` 从书目、路线和 [HTML 模板](../templates/library.html) 重新生成 `LIBRARY.md` 和 `site/index.html`。直接改这两个文件的内容会被覆盖。
- `check` 离线检查编号、阶段、证据文件、简单顶层定理声明、对应的 `#print axioms` 以及两个生成文件是否同步。链接可访问性、译名、页面内容与版本准确性须在校读时另核。
- `verify` 先检查书目同步，再运行 `lake env lean --version`、`lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`。随后用 `evidence` 在已编译环境逐条核对所列定理及其定义模块。命名空间须与模块路径一致。内核通过说明所给前提能推出相应形式结论。更换前提、关系含义或论域后，应重新检验。

[贡献指南](../CONTRIBUTING.md) · [PR 模板](../.github/PULL_REQUEST_TEMPLATE.md) · [回到首页](../README.md)
