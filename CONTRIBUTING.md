# 怎样贡献一条可以复查的结果

> **哲学家声称能够从这些前提推出这个结论，他真的推出来了吗？**

沿用[五步研究顺序](research/README.md#研究顺序)。先交原前提下的判定与证据，定位疑点，再单列任何修补方案。研究进度按[论证缺口、机验反例和未经证明的隐含前提](LIBRARY.md#findings)分别登记。未发现问题也应如实报告。

先问作者有没有使用这一步。[A02 海战](studies/aristotle-interpretation.md)所检验的推断被作者亲自否定。[A03 换位](studies/aristotle-prior.md)检验的是作者实际使用的反证。空类反例违反《解释篇》7 的反对关系，已撤回。[A04 技艺类比](studies/aristotle-virtue-aim.md)只对一个条件句登记缺口。用 `python scripts/phi.py progress --audit --group aristotle` 对照三项的归属与计数。

从[原典总览](LIBRARY.md)接题时，先看[自动研究与登记说明](research/README.md)。可用 `python scripts/phi.py next --group hume` 获取一份任务书。改书目请编辑 `catalog/` 下相应的 JSON，再运行 `python scripts/phi.py build`、`python scripts/phi.py check` 和 `python -m unittest discover -s tests -v`。有 Lean 改动再跑 `python scripts/phi.py verify`。书目登记范围仅限本次回答的问题。

欢迎中文或英文。可以只校对一个字、指出一个多余前提、提供一个反例，也可以完成整段论证。请把一项改动的范围控制在其他人可以独立复核的大小。

## 不写代码也可以

打开[任务列表](TASKS.md)，选同一原文的已有讨论。引用关键短语，给出版本、章节和链接，把作者用到的前提和要得出的结论分开写。指出具体哪一步可疑，给出理由或一个保留前提、否定目标的情境。可以将短文贴到已有任务下，或[开一个新问题](https://github.com/rravvenu-bot/Lean-PHI/issues/new/choose)。没有实际执行 Lean 时请标明“未机验”。

例如，对《小取》中的“周”，可以先写清楚修饰谁、哪些人进入量词范围，再提出改变论域后的检验。只说“我认为作者没错”还不足以让他人复查。

## 新增一个 Lean 实验

1. **从现有版本分支。** 在 GitHub 上 fork 仓库，将自己的副本克隆到本地。在仓库根目录使用 `git switch -c study/my-question`。如果只想在本地复验，可以直接按下方的[检查命令](#检查命令)操作。
2. **定位原句。** 复制 [templates/study.md](templates/study.md) 到 `studies/`，或在原案例中增加一个有标题的小节。原文、今译、解释、假设、情境要能区分。尽量链接原典，节选限于本次分析需要，注明自己的翻译。不要整本上传有版权的译本或扫描件。
3. **保留参照。** 把新文件放在 `LeanPhi/作者或传统/问题.lean`，例如 `LeanPhi/Mozi/Coverage.lean`。命名空间与模块名一致。复用旧定义时直接导入具体模块，避免从子模块导入总入口。新增读法用新名称，与原读法并列。
4. **检验原推断。** 将原前提写成显式参数，保留量词方向。核对定义有无预设结论，给出前件确实成立的对象。否定某个一般推断时，在同一模型给出前提与结论否定的见证。循环须列依赖路径，偷换概念须对照两处用法。若另检验补充条件，使用独立声明并保留原判定。每条命名定理附 `#print axioms`。在根目录的 [LeanPhi.lean](LeanPhi.lean) 中增加新模块的 `import`。
5. **复跑与说明。** 按下表检查，在文档里写明哪条定理回答哪个问题，更新案例链接。附上工具版本、真实日志摘要和剩余疑问。AI 参与的内容也需核对。
6. **提交给项目维护者。** 在自己的分支上提交改动并推送。打开 [Pull requests](https://github.com/rravvenu-bot/Lean-PHI/pulls)，点 **New pull request**。如果用的是 fork，点 **compare across forks**。目标选 `rravvenu-bot/Lean-PHI` 的 `main`，来源选你刚推送的分支。核对差异，关联任务，再点 **Create pull request**。

### 检查命令

装好 [Git](https://git-scm.com/downloads) 和 [Elan](https://lean-lang.org/install/)。如果还没有本地副本，先运行以下两条命令。

```sh
git clone https://github.com/rravvenu-bot/Lean-PHI.git
cd Lean-PHI
```

在项目根目录按顺序执行下表中的命令。Elan 会使用项目[指定的工具链](lean-toolchain)。前一步失败请先修复，避免读到旧的编译产物。

| 命令 | 通过时说明什么 |
| --- | --- |
| `lake env lean --version` | 记录所选工具链 |
| `lake build` | 导入树中的文件能编译，项目默认将警告视为错误 |
| `lake env lean Audit.lean` | `LeanPhi/` 下的案例均被导入，项目模块没有公理声明，审计所遍历的定理没有公理依赖 |
| `lake env leanchecker -v LeanPhi` | Lean 内核可以重放项目模块中的声明。公理依赖由上一步另查 |

只想看单个文件时可运行 `lake env lean LeanPhi/Mozi/Xiaoqu.lean`。若导入其他模块，先执行一次构建。

### 当前证明标准

- 哲学上的“公理”用结构字段或定理参数表示，便于检查用了哪条。当前主库采用零公理依赖，包括不引入 `Classical.choice`、`propext` 或 `Quot.sound`。有必要研究其他逻辑时，请先说明所需语义和依赖，可先提交文本设计。
- 不接受 `sorry`、`admit`、`native_decide`、自设公理、不安全绕过或关闭检查。若 Lean 自动生成的辅助定理出现依赖，请定位具体声明。例如 [E1P1](LeanPhi/Spinoza/E1P1.lean) 仅关闭了不需要的构造子单射引理生成。
- 一个模型只保证在所选解释中条件可满足。一个反模型只针对相应推断。找不到证明时标为开放问题。不要把义务和事实、同一和包含、必要和充分混用。

### 如何复核他人的贡献

先读原句再看符号，特别检查“所有”“有些”“不”“必须”和“可能”的范围。下一步检查前件能否成立、反模型是否保留所有约定、有没有在定义里写入结论。最后核对具体提交的 [GitHub Actions](https://github.com/rravvenu-bot/Lean-PHI/actions/workflows/lean.yml) 结果。文本争议可以并存。即使机器检查通过，文本判断仍然需要说明依据。

[PR 模板](.github/PULL_REQUEST_TEMPLATE.md) · [研究路线图](ROADMAP.md) · [回到首页](README.md)
