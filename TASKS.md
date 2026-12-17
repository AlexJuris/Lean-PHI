# 选一道题

> **哲学家声称能够从这些前提推出这个结论，他真的推出来了吗？**

优先选能在原文中圈出推理起点和终点的问题。按[五步顺序](research/README.md#研究顺序)先检验原前提，找出首个失效步骤或如实记录成立、未判定。下表保留旧检验与延伸问题。遇到要求削弱假设或改造模型的旧题，先报告撤去解释者所补条件后的结果，再将修补写进独立小节。

[全部体系与选读单元](LIBRARY.md) · [AI 任务队列与登记](research/README.md) · [按主题对读](LIBRARY.md#routes)

运行 `python scripts/phi.py next --stage source` 可取一条带版本、定位与检验情境的新题。想复核已有结果，可用 `python scripts/phi.py next --stage formal`。下面的链接包含本地成果，GitHub 上讨论的开闭状态单独维护。

| 编号 | 本地研究 | 可以继续检验 |
| --- | --- | --- |
| [M01](studies/mozi-m01.md) | 已有两匹马的文本分析 | 给出空论域和二马模型，比较否定的范围 |
| [S01](studies/spinoza-s01.md) | 已有 H1′ 和区分模型 | 再限于 y 为实体，能否继续放宽条件？ |
| [N01](studies/names-white-horse.md) | 《白马论》与《小取》共用两匹马 | 只允许成群牵马，能否判定外延相同？ |
| [A01](studies/aristotle-categories.md) | 《范畴篇》中的两种主体关系 | 是否有文本理由排除两个关系共用一个主体？ |

每项只处理一处原文或一个推理步骤。下面给出首批任务的完整问题，点击编号查看当前进度。开始前请看[开放任务](https://github.com/rravvenu-bot/Lean-PHI/issues?q=is%3Aissue%20is%3Aopen)和[在审的改动](https://github.com/rravvenu-bot/Lean-PHI/pulls)，避免重复。已关闭的题可以提出新的读法。

| 我想做什么 | 从这里开始 | 交付什么 |
| --- | --- | --- |
| 读中文，分辨否定范围 | [M01 · 两匹马](https://github.com/rravvenu-bot/Lean-PHI/issues/1) | 两种读法和一个能区别它们的情境 |
| 复查已完成的反例 | [M02 · 第三个人](https://github.com/rravvenu-bot/Lean-PHI/issues/2) | 一条条件证明与一个三人模型 |
| 找出证明真正需要的条件 | [S01 · 削弱假设](https://github.com/rravvenu-bot/Lean-PHI/issues/3) | 一条更弱的规则和区分强弱的模型 |
| 复核命题二的读法 | [S02 · 追踪引证](https://github.com/rravvenu-bot/Lean-PHI/issues/4) | 已有原文依赖表和两种候选读法 |
| 复查因果回溯 | [S03 · 追溯与无环](#s03) | 已有一般定理和两种无环模型 |
| 检验一种更强的读法 | [S05 · 共同内容与整数链](#s05) | 在整数链上同时检验 I.3、I.28 和 I.36 的因果要求 |
| 读拉丁文或对照译本 | [S04 · 神存在的另证](#s04) | 区分 I.11 的三条证明路径 |

## M01　“不乘马”需要检查几匹马？

读[《小取》](https://zh.wikisource.org/zh-hans/墨子/小取)“一周而一不周”段中关于乘马和不乘马的句子。固定一名骑手，在所考察的时间内只骑两匹马中的一匹。分别判断“没有骑任何一匹”和“有一匹没骑”。哪一种更接近这段话？附原文位置、两种判断和理由。参照[白马例](studies/mozi-xiaoqu.md)，可直接写一条任务评论，无需代码。

## M02　爱一个未被点名的人会怎样？（已完成）

[三条定理](LeanPhi/Mozi/Coverage.lean) · [原文对照与反例](studies/mozi-xiaoqu.md)

阅读[《小取》“是而然”段](https://zh.wikisource.org/zh-hans/墨子/小取)和 [Reading](LeanPhi/Mozi/Xiaoqu.lean)。保持 P1–P4 不变，检验 `(∃ x, Love x) → ∀ x, Love x`。先在“每个人都是获或臧”条件下证明，再让论域有第三个人，尝试构造满足 P1–P4 却反驳推断的实例。请明确哪里用了覆盖条件。建议文件为 `LeanPhi/Mozi/Coverage.lean`。

## S01　能把 H1 用在更少的对象上吗？

核对[拉丁文 D3、D5 和 P1](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)，参照[案例](studies/spinoza-e1p1.md)与[源码](LeanPhi/Spinoza/E1P1.lean)。将 H1 限制为 x 与 y 不同且 x 在 y 中的情形。证明原规则蕴含新规则，重做概念优先的推导，说明 H2 的作用。找一个新规则成立而旧规则失效的模型，且实际存在实体和它的样态。建议文件为 `LeanPhi/Spinoza/RestrictedThrough.lean`。

## S02　命题二明引了哪些依据？（已完成）

[依赖表和两种候选读法](studies/spinoza-e1p02-08.md) · [两个反模型](LeanPhi/Spinoza/E1Tests.lean)

从[《伦理学》第一部 PROPOSITIO II 及证明](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)开始。抄录必要的拉丁语短语，自译并核对引证。把明引的定义、命题和解释者认为需要的条件分列。为“属性不同”和“没有共同之处”比较候选读法，给出一个能检验差别的情境。说明哪些概念可以沿用[命题一](studies/spinoza-e1p1.md)。无需写代码。

<a id="s03"></a>

## S03　回溯无尽是否需要无穷多个不同原因？（已完成）

[结果与假设](studies/spinoza-joint.md#s03) · [一般定理与自然数模型](LeanPhi/Spinoza/Joint/Regress.lean) · [整数链](studies/spinoza-two-sided.md)

[I.28](studies/spinoza-e1p27-36.md) 的 `twoCycle` 可以无限次重复同一对对象。请定义沿有限因果路径的无环性，证明在这个补充条件下对任何 n 都能找到 n 个互不相同的先行原因，再用自然数域给出可满足实例。须区分任意长的有限路径与一条选定的无限序列。

<a id="s04"></a>

## S04　I.11 的两段另证还用了什么？

对照[拉丁文 PROPOSITIO XI](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)的两段 *Aliter* 与[首证重构](studies/spinoza-e1p09-16.md)。分列每条证明明引的依据、关于理由或能力的补充规则，并挑一个情境说明为什么不能直接复用首证。可以只交文本分析。

<a id="s05"></a>

## S05　把 I.36 加强后，如何保留 I.3 的共同内容要求？

复用[整数链](LeanPhi/Spinoza/Joint/TwoSided.lean)和 [I.3 的两种内容划分](studies/spinoza-joint-early.md)。每个有限者都应有不同于它的直接结果，回溯无环。为所有整数给出概念内容，检查 A4、A5 和 I.3，展示一对确实没有共同内容的对象。另给一项更窄的读法，使 0 到 −1 的新增因果边成为反例。对照[原文](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)说明哪些要求是解释者补入的。保留原有共同模型，注明尚未覆盖的命题。

## 我有自己的题目

从[研究计划](ROADMAP.md)里挑一段，或用[新问题表单](https://github.com/rravvenu-bot/Lean-PHI/issues/new/choose)提出另一部原典。最小贡献是一处可定位的文本、一条清楚的推论和一个能区分读法的问题。

[返回首页复制提示词](README.md) · [交付方式](CONTRIBUTING.md)
