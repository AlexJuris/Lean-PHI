# Lean-PHI · 用 Lean 读哲学原典

[![Lean](https://github.com/rravvenu-bot/Lean-PHI/actions/workflows/lean.yml/badge.svg?branch=main)](https://github.com/rravvenu-bot/Lean-PHI/actions/workflows/lean.yml)　[English](README.en.md) · [研究目标](ROADMAP.md) · [开放任务](TASKS.md) · [贡献指南](CONTRIBUTING.md)

[**哲学原典总览**](LIBRARY.md) · [离线检索页](site/index.html) · [七条对读路线](LIBRARY.md#routes) · [AI 自动研究指南](research/README.md)

从 11 个体系的 100 个选读单元出发。每一项都标明版本、篇章、研究问题和区分读法的情境。同一部书可以有多项研究。最新进度、星级和证明出处见[总览表](LIBRARY.md)。下载仓库后，双击 `site/index.html` 即可搜索和复制单项任务。

| 哲学体系 | 推荐原典与拓展阅读 | 可以先问 |
| --- | --- | --- |
| [斯宾诺莎](LIBRARY.md#spinoza) | 《伦理学》五部、《知性改进论》《神学政治论》《政治论》 | [通过它来构想，就必须依赖它吗？](studies/spinoza-s01.md) |
| [墨家](LIBRARY.md#mozi) | 《墨经》四篇、《小取》《大取》《兼爱上》《非攻上》《非命上》 | [只骑甲马，能说“不乘马”吗？](studies/mozi-m01.md) |
| [名家](LIBRARY.md#names) | 《公孙龙子》六篇、《尹文子》《邓析子》，对读《庄子·天下》 | [求马与求白马何时能互换？](studies/names-white-horse.md) |
| [笛卡尔](LIBRARY.md#descartes) | 《第一哲学沉思集》六则、《谈谈方法》《哲学原理》《论灵魂的激情》 | [当下思维能保证下一刻仍存在吗？](LIBRARY.md#descartes-meditations-2) |
| [亚里士多德](LIBRARY.md#aristotle) | 《工具论》六篇、《形而上学》《尼各马可伦理学》 | [两处“主体”须是同一个吗？](studies/aristotle-categories.md) |
| [康德](LIBRARY.md#kant) | 《道德形而上学奠基》《道德形而上学》、三大批判、《论永久和平》 | [虚假承诺的矛盾依赖他人信任吗？](LIBRARY.md#kant-groundwork) |
| [休谟](LIBRARY.md#hume) | 《人性论》三卷、《人类理解研究》《道德原则研究》《自然宗教对话录》 | [恒常结合和心理联想能否分开？](LIBRARY.md#hume-causation) |
| [佛教中观学派](LIBRARY.md#madhyamaka) | 《中论》五品、《十二门论》《百论》 | [排除四种生因之后还可怎样说生起？](LIBRARY.md#madhyamaka-conditions) |
| [道家](LIBRARY.md#daoism) | 《道德经》及帛书本、《庄子》《列子》《淮南子》 | [朝三暮四总数相等，评价也相同吗？](LIBRARY.md#daoism-qiwulun) |
| [黑格尔](LIBRARY.md#hegel) | 《逻辑学》三编、《小逻辑》《精神现象学》《法哲学原理》 | [从不可区分到变易，还缺哪一步？](LIBRARY.md#hegel-logic-being) |
| [马克思主义哲学](LIBRARY.md#marx) | 《资本论》三卷、《德意志意识形态》《哥达纲领批判》《反杜林论》 | [交换等式两边，价值表现的角色会变吗？](LIBRARY.md#marx-capital-i) |

### 让 AI 继续下一项

```sh
python scripts/phi.py next
python scripts/phi.py run --stage source --limit 3 --execute
```

第一行生成任务书。第二行调用本机已配置的 Codex CLI 检索资料并起草三项研究，可能产生模型用量。去掉 `--execute` 仅预览。候选稿存入 `.research/`，再次运行会跳过已有草稿。正式登记、Lean 检查与独立复核各有单独步骤。[查看流程与命令](research/README.md)。

## 一个读法如何接受检验

**如果我爱获，却不爱臧，算不算“爱人”？**

[《墨子·小取》](https://zh.wikisource.org/zh-hans/墨子/小取)既以“爱获”为“爱人”的例子，又说“爱人，待周爱人，而后为爱人”。如果前一处的“爱人”足以推出后一处，只要爱获，就能推出爱所有人。这个推断靠的是哪一步？[看五次删去前提的实验](studies/mozi-xiaoqu.md)。

我们从原典中取出一段论证，写明每种读法，再用 Lean 4 检查它能推出什么、容许什么反例。长期目标是让每条推论都能追溯到原句，并能比较不同流派在同一问题上的回答。

## 复制这一条提示词就能参与

点击代码框右上角的复制按钮，粘贴给 AI 助手。无需先选题或安装 Lean。助手打不开 GitHub 时，也能从提示词里的两匹马开始。

```text
请参与 https://github.com/rravvenu-bot/Lean-PHI 的哲学原典研究。读 AGENTS.md 和 TASKS.md，选一项开放任务完成。能运行 Lean 就给出证明或反例及实测结果，否则写有出处的分析并标明未机验。若无法访问仓库，就用两匹马解释《墨子·小取》“不乘马，待周不乘马”，比较“有一匹没骑”和“一匹都没骑”，注明引文待核。给我可提交的 Issue 或 PR 草稿，别代发。
```

使用普通聊天助手可以复查[两匹马的文本实验](studies/mozi-m01.md)。使用能执行命令的编程助手可以从[更弱的解释性假设](studies/spinoza-s01.md)继续，检验把对象再限于实体会怎样。核对草稿后，可在对应任务下回复，或从自己的分支提交 Pull Request。也可以[直接提出新读法](https://github.com/rravvenu-bot/Lean-PHI/issues/new/choose)。

## 已经可以复验的研究

**斯宾诺莎《伦理学》第一部**　[第一轮逐条查看 36 个证明](studies/spinoza-e1.md) · [第二轮查看共同模型](studies/spinoza-joint.md) · [从两点循环到整数链](studies/spinoza-two-sided.md)

| 原典 | 问题 | 在当前解释下的结果 | 入口 |
| --- | --- | --- | --- |
| 《墨子·小取》 | 两处“爱人”能否同义？ | 同义有模型。加上爱获而不爱臧才有冲突。分作存在和全称时，有二人反例。 | [原文与模型](studies/mozi-xiaoqu.md) · [原 11 条](LeanPhi/Mozi/Xiaoqu.lean) · [三人反例等 3 条](LeanPhi/Mozi/Coverage.lean) |
| 斯宾诺莎《伦理学》I.1–36 | 明引的依据够用吗？ | 逐条列出推理所需的前提，以模型区分不同解释。 | [I.1 入门](studies/spinoza-e1p1.md) · [首轮 100 条定理](studies/spinoza-e1.md) · [跨节检验](LeanPhi/Spinoza/E1Links.lean) |
| 《伦理学》第一部共同模型 | 这些读法能在同一组对象上成立吗？ | 八个定义、七条公理与 36 个编号各取一组候选读法可以同时成立。I.36 的强因果读法在此有反例。 | [解释与局限](studies/spinoza-joint.md) · [总定理](LeanPhi/Spinoza/Joint/All.lean) · [整数链实验](studies/spinoza-two-sided.md) |

上表首轮 114 条和第二轮 133 条手写定理已通过 Lean 4.33.1，公理依赖为空。哲学前提仍写在参数或模型定义中。这项共同可满足性检验没有从开篇的定义和公理推出全书。读法是否忠实于原文仍需独立复核。

**第三个人改变了什么？** 保留 P1–P4，让获和臧都不被爱，只有第三个人被爱。这时“有人被爱”成立，“人人被爱”不成立。若每个人都是获或臧，推理又能成立。[查看覆盖条件与三人反例](LeanPhi/Mozi/Coverage.lean)。

## 在本地重跑

装好 [Git](https://git-scm.com/downloads) 和 [Elan](https://lean-lang.org/install/) 后，在终端依次运行。首次运行会按 [lean-toolchain](lean-toolchain) 选择 Lean 版本。案例无需 Mathlib。

```sh
git clone https://github.com/rravvenu-bot/Lean-PHI.git
cd Lean-PHI
lake build
lake env lean Audit.lean
lake env leanchecker -v LeanPhi
```

第一步构建时会逐条打印定理的公理依赖。[审计程序](Audit.lean)再检查案例是否都已导入，以及是否有引入公理的定理。它会计入 Lean 自动生成的辅助定理，数字可能多于手写定理。最后由 Lean 内核重放项目声明。

## 下一步研究什么

- **读原文**　对照版本、量词、否定范围和引证关系。[挑一项不需要编程的任务](https://github.com/rravvenu-bot/Lean-PHI/issues?q=is%3Aissue%20is%3Aopen%20label%3Adocumentation)
- **检查论证**　从可满足性、推导、独立性到隐含前提，逐项推进[七类检验与《伦理学》第一部计划](ROADMAP.md)。
- **比较流派**　在同一组行动与评价标准下，研究兼爱与亲亲、绝对命令与效用最大化何时能够并存。

欢迎只贡献一处校读、一个反例或一条证明。[查看全部任务](TASKS.md) · [使用案例模板](templates/study.md)
