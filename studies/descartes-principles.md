# D08　疼得清楚，就知道疼痛在哪里吗？

**研究内容与判定**　**可推出**　分明须先清楚。清楚的痛感仍可混入一个关于体内事物的判断，逆向失效是作者明举的例子。

## 1. 原文与范围

[《哲学原理》I.43–46、66–68](<https://fr.wikisource.org/wiki/Les_Principes_de_la_philosophie>) 法文 Desrez 本，[拉丁本](<https://la.wikisource.org/wiki/Principia_philosophiae>) 对照 *clara*、*distincta*。题名中的“在哪里”指由痛感推断受损部位的性质。

## 2. 原文推断与重构

1. P1　§45 对留意的心灵当前显现的知觉称清楚。分明还要求严格区分，所含不超出清楚的内容。
2. P2　§46 强烈疼痛非常清楚，仍可能混入对身体的晦暗意见。§§66–68 要求把所感与附加判断分开。
3. C　分明蕴含清楚。反向须没有这样的混入。

## 3. 检验与对照

比较微弱无从分辨的感觉、单独注意到的清晰痛感、同等清晰却夹带身体判断的痛感。第三项改变的是判断的介入，未减小痛感本身。

## 4. 证明与复验

[Clarity.lean](../LeanPhi/Descartes/Clarity.lean)　`clearOfDistinct` 提取定义条件。`converseIff` 给出反向成立所需范围。`pain` 同时给出三个情形，含有分明知觉的正例。

本模块 3 条命名定理各附 `#print axioms`。登记时用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean` 和 `lake env leanchecker -v LeanPhi`。未检出公理依赖，定理与模块引用已核实。

## 5. 归因与边界

定义方向没有给出知觉必真的证明。§§29–30 的神学前提仍须另查。逆向是作者拒绝的命题，不新增原典缺口。

[返回五项著作审查](../research/descartes-corpus.md) · AI 辅助校读及形式化，待独立复核。
