# D03D　从无自存力量到依赖他者

**研究内容与判定**　**可推出**　若直接接受我没有自存力量且保存必有原因，排除自己后可得他因。若只采信我未觉察这种力量，还要查我有没有准备使用它。

## 1. 原文与范围

[第三沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>) §§31–33，AT VII 49。*nullam esse experior* 较强地说我体验到没有这种力量。对读[第一组答辩](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_premi%C3%A8res_objections>) 关于保存和[第四组答辩](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_quatri%C3%A8mes_objections>) 末尾对 *actes* 与 *facultés* 的区分。

## 2. 原文推断与重构

1. P1　§31 要求存续有原因。就所考察的保存作用，或可由自身承担，或有他因。
2. P2　§32 说若有这力量便会觉知，又说体验到自己没有它。按后一句直接读，否定自身已足够。
3. R1　较弱地只给未察觉。第四组答辩区分正在发生的思想和能力，在准备运用能力时才明确要求有当下知识。

## 3. 检验与对照

有甲、乙两项能力。甲正在尝试使用且被知晓，乙没有在尝试，存在却未被发现。再让甲、乙都受检，甲仍被发现，乙未被发现。这时若测试可靠，乙不能是自己具有的能力。

## 4. 证明与复验

[SelfKnowledge.lean](../LeanPhi/Descartes/SelfKnowledge.lean)　`byAbsence` 保留原文较强前提。`byAttention` 从准备、可靠性和未觉察推出他因。`unused` 给出闲置情形，`testWithOutside` 给出真的查得到自身能力的对照。

本模块 4 条命名定理各附 `#print axioms`。登记时用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean` 和 `lake env leanchecker -v LeanPhi`。未检出公理依赖，定理与模块引用已核实。

## 5. 归因与边界

只说一种未用的能力可能不为人知，尚不能反驳确实维持着我的作用。关键在于反省是否已构成尝试使用。推得他因后也没有推出自存者，见 [D03A](descartes-conservation.md)。

[返回五项著作审查](../research/descartes-corpus.md) · AI 辅助校读及形式化，待独立复核。
