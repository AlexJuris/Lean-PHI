# D06　从分别理解到分离存在

**研究内容与判定**　对第六沉思 §9 的最后一步，若按作者的明确限定，理解的是一方存在而另一方不在的完整状态，结合神能如所理解的那样实现它，**可推出**心身有别且可分。只把两组属性分别列明，支持的结论较弱。

## 1. 原文与范围

[第六沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) §9，AT VII 78 的 *unam rem absque alterâ*。回看[致读者序](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Praefatio_ad_Lectorem>) §3 和[第二沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_II>) §7。对读[第二组答辩](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_secondes_objections>)命题四及[第四组答辩](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_quatri%C3%A8mes_objections>)关于完整实体、手臂及直角三角形的段落。正文据 Adam 与 Tannery 拉丁本，答辩参照 Cousin 法文本。

## 2. 原文推断

1. II §7 暂不决定未知的身体会不会就是已知的我。序言 §3 也只说当时在认识的秩序上排除。VI §9 增加了神能实现清楚分明所思的原则。
2. 作者分别说心是思维而无广延的，身体是广延而不思维的。命题四将关键小前提写成能理解心灵不带身体、身体不带心灵。
3. 若可分置，心可在身体不在时存在。同一个对象不能在同一情境既存在又不存在，所以二者有别。

## 3. 从文字到符号

| 编号 | 身份 | 所查条件 | Lean 表示 |
| --- | --- | --- | --- |
| P1 | 原文 | 每个清楚理解的状态都有一个可实现场合 | Realizable |
| P2 | 答辩明说 | 一方存在且另一方不存在的完整状态可清楚理解 | clear (Without …) |
| R1 | 改读 | 只分别理解相反属性 | profiles |
| C | 结论 | 不是同一对象且有分离情境 | canSeparate |

## 4. 检验与对照

第一张表只有共同存在这一种许可情境。心具有思维、无广延，身体相反。两份描述都能实现，双方已可凭属性区别，但没有任何一方独存的场合。第二张表保留共同存在，并允许清楚理解和实现两项单独存在的状态。此时两个方向都能分离。

第一张表是对“只靠属性对照”的检验。若照命题四读，它缺少 P2。阿尔诺的三角形例正好区分没有想到勾股关系与能够明白否认这一关系。答辩还区分把握一件完整的东西与列举其一切性质。

## 5. 证明与复验

[Separation.lean](../LeanPhi/Descartes/Separation.lean)　`opposite` 检验同一属性的正反判定足以区别对象。`profilesOnly` 检验弱读法并显示缺少何项。`canSeparate` 不用具体属性，直接从两条依据推出结论。`fullExample` 给出可分而仍能结合的非空实例。

本模块 4 条命名定理均附 `#print axioms`。使用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`，并核对目录引用。审计未发现公理依赖。

## 6. 归因与边界

第一张表没有满足作者关于完整实体可以不依靠另一实体的解释，故不计原典反例。强读法的小前提能否从对思维和广延的了解独立取得，仍须核查。这里也没有由可分推出身体死后心灵必然继续存在。另见 [§19 的第二条证明](descartes-parts.md)。

[回到六篇逐段审查](../research/meditations.md) · AI 辅助校读与形式化，待独立复核。
