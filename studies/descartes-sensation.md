# D06C　不随意出现的感觉一定有外因吗？

**研究内容与判定**　**可推出**　在把我限定为思维者、在我的能力必涉及理智而产生感觉的主动能力不涉及理智时，可以排除内因。单靠不随意则不能。

## 1. 原文与范围

[第三沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>) §§8–11 和[第六沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) §§7、9–10，AT VII 79–80。*nullam plane intellectionem praesupponit* 说产生观念无需任何理智活动，另有 *invito* 说明它可违背本人意愿。

## 2. 原文推断与重构

1. P1　正在接受感觉，须有产生它的主动能力。作者区分产生与接受。
2. P2　依 §9 与 §10 前部，重构为凡属于我这个思维实体的能力都涉及理智。P3　所考察的产生作用不需要理智。
3. C　至少一个产生者不在我这个思维者之内。要把它鉴定为物体，还须排除神或较高级造物的直接作用。

## 3. 检验与对照

甲接受，乙生成，两种作用都不由意志指挥。若两者都属于思维活动，乙可在内部，这就是第三篇提出的可能。若只有甲涉及理智而乙不涉及，保留所有内部作用都涉及理智，就迫使乙在外。

## 4. 证明与复验

[Sensation.lean](../LeanPhi/Descartes/Sensation.lean)　`outside` 用同一谓词的肯定和否定排除内部生成者。`notChosen` 保留实际产生和接受，给出不受意志支配的内因。`twoRoles` 展示分开两种作用的实例。

本模块 3 条命名定理各附 `#print axioms`。登记时用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean` 和 `lake env leanchecker -v LeanPhi`。未检出公理依赖，定理与模块引用已核实。

## 5. 归因与边界

把一种能力在概念上包含理智和它在运作时须预先有一次理解当作同一条件，是此判定的解释负担。若分开两义，尚待进一步说明。未将第三篇已提出的可能重复登记为缺口。

[返回五项著作审查](../research/descartes-corpus.md) · AI 辅助校读及形式化，待独立复核。
