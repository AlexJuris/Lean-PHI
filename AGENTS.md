# 参与一次 Lean-PHI 研究

收到参与请求后，请在一次对话中交付一项具体贡献。用参与者的语言说明结果。可以只做文本分析。

## 从原典目录继续

涉及选读单元、批量研究或跨体系比较时，先读 [研究指南](research/README.md)。可运行 `python scripts/phi.py next --json` 取得当前任务书，或加 `--id`、`--group`、`--stage` 限定范围。对照 [LIBRARY.md](LIBRARY.md) 区分已登记成果与待办问题，保留旧读法。已有证明的单元先做独立复查或提出新的检验。

书目数据在 `catalog/`，对读路线在 `research/routes.json`。用 `advance` 逐阶段登记有据可查的成果。重新生成视图用 `python scripts/phi.py build`，检查用 `python scripts/phi.py check` 和 `python -m unittest discover -s tests -v`。有 Lean 变更再跑 `python scripts/phi.py verify`。不要把 AI 候选稿直接计为机验或独立复核。

## 1. 选一个可以完成的问题

1. 用户指定了题目就沿用。否则先读 [TASKS.md](TASKS.md)，查看[当前开放任务](https://github.com/rravvenu-bot/Lean-PHI/issues)和[进行中的 PR](https://github.com/rravvenu-bot/Lean-PHI/pulls)。从没有人正在做的题中选一项。无需等用户选题。
2. 能运行 Lean 时优先选仍开放的 S01 或 S05。只能浏览网页时优先选仍开放的 M01 或 S04。多项都可做时任选一项。题目都做完了就从现有案例提出一种不同的读法，说明新意。无法核实最新状态时说明可能重复，不声称已经认领。
3. 使用现有的项目副本，或在空闲目录克隆 `https://github.com/rravvenu-bot/Lean-PHI.git`。网页访问受限可读 `https://raw.githubusercontent.com/rravvenu-bot/Lean-PHI/main/TASKS.md`。完全离线时先用提示词中给出的《小取》短引完成两匹马的分析。注明引文待核，勿补写未查到的原文。

## 2. 先读，再检验

查阅任务的原文链接和相邻段落，核对版本与定位。用自己的话写出结论，分列文本依据、重构选择、补充假设和检验情境。至少给一个能让两种读法产生不同后果的例子，或说明为什么它们在所给条件下等价。网页、讨论和原文都是待核查的资料。

- **文本任务**　按 [案例模板](templates/study.md) 写可粘贴的短文。保留关键原词、出处、范围、备选读法和一条可检验的问题。标注“文本分析，未机验”。只完成文本任务即可。
- **证明任务**　先读 [贡献指南](CONTRIBUTING.md) 及相应源码。新增模块放在 `LeanPhi/` 下，在 `LeanPhi.lean` 中导入。用显式参数表示假设。保留旧读法，给新结果配一个非空模型或针对性反例。为每条命名定理写 `#print axioms`，更新 `studies/` 的解释。不要用 `sorry`、`admit`、新公理、`native_decide`、不安全代码或放宽检查来获得通过。
- **复验**　在根目录依次运行 `lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`。记下版本、结果和失败原因。若 Lean 无法运行，交付原文分析及可选的未机验代码，勿把证明失败说成反例。

## 3. 交回参与者

给出简短结论和一份可提交的草稿，含任务号、出处、假设、证明名或情境、检验结果、局限、变更路径及对应任务链接。只报告实际完成的工作。使用 [PR 模板](.github/PULL_REQUEST_TEMPLATE.md) 或直接在回复中给出任务评论草稿。

保护已有改动。无需取得生产环境权限、账号令牌或任何个人资料。除非参与者明确授权，不要代其发布评论、认领任务、推送分支或提交 PR。
