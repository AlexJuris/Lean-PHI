# 选一道题

每项只处理一处原文或一个推理步骤。下面给出首批任务的完整问题，点击编号查看当前进度。开始前请看[开放任务](https://github.com/rravvenu-bot/Lean-PHI/issues?q=is%3Aissue%20is%3Aopen)和[在审的改动](https://github.com/rravvenu-bot/Lean-PHI/pulls)，避免重复。已关闭的题可以提出新的读法。

| 我想做什么 | 从这里开始 | 交付什么 |
| --- | --- | --- |
| 读中文，分辨否定范围 | [M01 · 两匹马](https://github.com/rravvenu-bot/Lean-PHI/issues/1) | 两种读法和一个能区别它们的情境 |
| 复查已完成的反例 | [M02 · 第三个人](https://github.com/rravvenu-bot/Lean-PHI/issues/2) | 一条条件证明与一个三人模型 |
| 找出证明真正需要的条件 | [S01 · 削弱假设](https://github.com/rravvenu-bot/Lean-PHI/issues/3) | 一条更弱的规则和区分强弱的模型 |
| 读拉丁文或对照译本 | [S02 · 追踪引证](https://github.com/rravvenu-bot/Lean-PHI/issues/4) | 命题二的原文依赖表和两种候选读法 |

## M01　“不乘马”需要检查几匹马？

读[《小取》](https://zh.wikisource.org/zh-hans/墨子/小取)“一周而一不周”段中关于乘马和不乘马的句子。固定一名骑手，在所考察的时间内只骑两匹马中的一匹。分别判断“没有骑任何一匹”和“有一匹没骑”。哪一种更接近这段话？附原文位置、两种判断和理由。参照[白马例](studies/mozi-xiaoqu.md)，可直接写一条任务评论，无需代码。

## M02　爱一个未被点名的人会怎样？（已完成）

[三条定理](LeanPhi/Mozi/Coverage.lean) · [原文对照与反例](studies/mozi-xiaoqu.md)

阅读[《小取》“是而然”段](https://zh.wikisource.org/zh-hans/墨子/小取)和 [Reading](LeanPhi/Mozi/Xiaoqu.lean)。保持 P1–P4 不变，检验 `(∃ x, Love x) → ∀ x, Love x`。先在“每个人都是获或臧”条件下证明，再让论域有第三个人，尝试构造满足 P1–P4 却反驳推断的实例。请明确哪里用了覆盖条件。建议文件为 `LeanPhi/Mozi/Coverage.lean`。

## S01　能把 H1 用在更少的对象上吗？

核对[拉丁文 D3、D5 和 P1](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)，参照[案例](studies/spinoza-e1p1.md)与[源码](LeanPhi/Spinoza/E1P1.lean)。将 H1 限制为 x 与 y 不同且 x 在 y 中的情形。证明原规则蕴含新规则，重做概念优先的推导，说明 H2 的作用。找一个新规则成立而旧规则失效的模型，且实际存在实体和它的样态。建议文件为 `LeanPhi/Spinoza/RestrictedThrough.lean`。

## S02　命题二明引了哪些依据？

从[《伦理学》第一部 PROPOSITIO II 及证明](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)开始。抄录必要的拉丁语短语，自译并核对引证。把明引的定义、命题和解释者认为需要的条件分列。为“属性不同”和“没有共同之处”比较候选读法，给出一个能检验差别的情境。说明哪些概念可以沿用[命题一](studies/spinoza-e1p1.md)。无需写代码。

## 我有自己的题目

从[研究计划](ROADMAP.md)里挑一段，或用[新问题表单](https://github.com/rravvenu-bot/Lean-PHI/issues/new/choose)提出另一部原典。最小贡献是一处可定位的文本、一条清楚的推论和一个能区分读法的问题。

[返回首页复制提示词](README.md) · [交付方式](CONTRIBUTING.md)
