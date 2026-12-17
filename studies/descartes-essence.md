# D05　必然属于本性，是否已经保证现实存在？

**研究内容与判定**　笛卡尔从最完满者的本性讨论存在。单靠“凡有实例就具有这个属性”不能得到实例。作者另诉诸事物本身的必然性，接受这一实质主张就能推出结论。它是否有不依靠目标的充分根据，**尚未判定**。

## 1. 原文与范围

[《第五沉思》](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_V>) §§5–12，AT VII 64–69，尤见 §10 的 *ipsius rei*。对读[《第一组答辩》末尾](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_premi%C3%A8res_objections>)对可能、自身力量与永恒存在的说明，以及[《第二组答辩》](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_secondes_objections>)定义 IX、公理 X、命题一。正文据 Adam 与 Tannery 拉丁文本，答辩参照 Cousin 法文本，中文为释义。

## 2. 原文推断

1. §§5–7 先说图形即使没有外在实例也可以有不随意志改变的性质，再称永远存在清楚地属于最完满者的本性。
2. §§8–9 让怀疑者发问。既然山谷不可分不能使山出现，思想何以强加存在？
3. §10 明确拒绝用思考制造对象。作者说事物自身的必然性规定了我的思考。§11 区分随意的假设与一旦思及最完满者就不得不归给它的完满性。

## 3. 从文字到符号

| 编号 | 身份 | 所查条件 | Lean 表示 |
| --- | --- | --- | --- |
| P1 | 原文 | 确有思考，每次都作存在归属 | Thinks、Ascribes |
| R1 | 受限解释 | 若有一处实际有实例，则在所有所考察场合均有实例 | IfPresent |
| R2 | 答辩中的肯定解释 | 属于本性的属性可以无条件真实断言，必然存在涵盖现实 | assertsExistence |
| C | 作者结论 | 在当前场合存在 | e here |

## 4. 检验与对照

用两个场合作逻辑对照。两张表里都真的发生了关于最完满者的思考，思考时都赋予存在。第一张表在两处都无实例，第二张表在两处都有。仅要求“若某处有实例，就处处有”时二者皆合规。第一张表没有实例，故实例条件空真。这个空缺正是检查的对象。另造一个有山谷的场合和一个无山谷的场合，两处山谷总是同在同无。没有从山谷例推出作者的论证已经失败。

沿命题一，若能无条件肯定必然存在属于该物，而必然存在又真及当前，现实存在便随之成立。前一张空表不满足这个强前提。沿《第一组答辩》，还可从可能存在、能凭自身力量存在、凡能如此存在就恒常存在三步到达现实。不能漏掉最后这个由自然之光担保的主张。

## 5. 证明与复验

[Essence.lean](../LeanPhi/Descartes/Essence.lean)　`instanceIff` 检验在条件化读法中有任一实例的作用。`thoughtContrast`、`valley` 给出两组对照。`assertsExistence` 和 `ownPower` 分别重构两组答辩。`unconditionalIff` 检验只剩单个肯定断言时，把它接到现实的规则有多强。`positiveCase` 以每个自然数均非负展示实例条件有非空模型。

本模块 7 条命名定理均附 `#print axioms`。使用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`，并核对目录引用。审计未发现公理依赖。

## 6. 归因与边界

场合只是检查量词的工具。没有把现代模态公理归于作者，也没有把单纯可思当成现实可能。§11 中存在若已给定便贯穿始终，不能自行提供第一次实例。条件等价仍不等于论证循环。暂不计为原典缺口。下一步须检验《第二组答辩》关于有限了解是否已足以排除本性矛盾的答复。

[回到六篇逐段审查](../research/meditations.md) · AI 辅助校读与形式化，待独立复核。
