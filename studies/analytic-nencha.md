# Nencha §3 · 两类反例是否穷尽

**原判　可推出。** 只检验作者在必然属性中对已指出方向的偏差所作的分类。另一处[第 5 节的比较](analytic-nencha-criteria.md)单独判定。

## 位置与主张

Cristina Nencha, [*What went wrong with modal responses to Fine?*](https://academic.oup.com/analysis/article/86/1/92/8441972), *Analysis* 86(1), 2026, 92–100，[DOI](https://doi.org/10.1093/analys/anaf044)。以下中文为节述或自译。

第 2 节转述法恩对旧说的反例。第 3 节的 RMAE 是所考察的方案。作者随后区分两类反例，第 4 节首段的 “among o’s necessary properties” 明确筛选范围是对象的必然属性。

固定对象 o 和属性 P。N 表示在 o 存在的每个可能世界中它都具有 P，C 表示 P 通过候选方案的筛选，E 表示 P 确属 o 的本质。E 独立判定，不用待检验的方案定义它。

## 原推理

- P1　方案判定为本质的条件是 N ∧ C。
- P2　此处在必然属性中筛选，N 成立。
- P3　反例指出偏差方向，即 (N ∧ C) ∧ ¬E 或 E ∧ ¬(N ∧ C)。
- C　或者通过筛选却非本质，或者未通过筛选却是本质。

第一支已有 C 和 ¬E。第二支已有 E，由 N 和 ¬(N ∧ C) 得 ¬C。反向逐支也可验证。这一步没有断定哪种本质理论为真。

## 机验范围

[Lean 模块](../LeanPhi/Nencha/Essence.lean)的 `onNecessary` 证明两种写法在 N 下等价。`bothKinds` 给出非空情境。对象在两个世界都存在且都具有两项属性。一项被选中但非本质，另一项属本质却未被选中。它们见证分类的两支，未反驳作者。

初稿曾另查扩大论域的读者追问。原文范围已排除该情形，本项只登记原检和非空见证。参见[推理编码](../research/steps/analytic-nencha.json)。三项发现增量均为 0。AI 辅助形式化，原文归属待独立复核。
