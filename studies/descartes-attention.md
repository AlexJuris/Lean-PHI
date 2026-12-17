# D05A　笛卡尔的证明是否必须先借用记忆保证？

**研究内容与判定**　阿尔诺质疑证明顺序，笛卡尔以当下专注和事后回忆的区别答复。若有一条可以在当下独立看清的完整论证，的确可以避开这条回路。实际的神存在证明能否满足该条件，**尚未判定**。

## 1. 原文与范围

[第三沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>) §§2–4、28，[第四沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_IV>) §17，[第五沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_V>) §§13–16，AT VII 69–71，尤其 §15 的 *modo tantùm recorder*。[第四组答辩](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_quatri%C3%A8mes_objections>) 答复循环指控之处，检索 *cercle*。正文段号据 Adam 与 Tannery 拉丁本，法文参校 Cousin 本。

## 2. 原文推断

1. III §2 先说“似乎”可以建立一般规则。§4 当下的算术明证与重新想到欺骗者的怀疑交替出现。§28 也承认注意减弱后会再生疑惑。
2. IV §17 以完满而不欺骗的上帝担保清楚分明的领会。V §14 以三角形证明说明注意离开以后会有新疑问，§15 以不受骗的保证维持先前确证。
3. 答辩的次序是先专注于证明上帝的理由，再在移开注意后使用保证。质疑者要证明这种回答必然循环，必须排除每一条无需先调用这个保证的起始路径。

## 3. 从文字到符号

| 编号 | 身份 | 所查条件 | Lean 表示 |
| --- | --- | --- | --- |
| P1 | 答辩的区分 | 可以独立完成的当下论证 | now |
| P2 | 答辩的次序 | 已知上帝不欺骗，才能保住离开证明后的确定性 | retain |
| R1 | 压力测试 | 若可使用已证明步骤，就能接续证明 | resume |
| C | 待检验 | 给出有起点的有限推导 | Grounded |

## 4. 检验与对照

两项理由分别在上午和下午看清。若下午必须依赖上午那项，而这一依赖先要用神的保证，就形成“先要保证才能完成证明，先要证明才能取得保证”的回路。现在只改一项，允许下午重新审视完整的两个理由。第一步已能独立完成，随后可以获得回忆保证。

前一个情境满足“每一项都有看清的时段”，后一个还满足“有一个时段看清全部”。“时段”可以是一段连续审视。它的长度、证明能否压缩，以及普通的短时保留是否已需形而上学保证，都是解释问题。

## 5. 证明与复验

[Attention.lean](../LeanPhi/Descartes/Attention.lean)　`needsStart` 对推导归纳，排除用保证和接续规则彼此启动。`recallIff` 证明在给定规则内，有根据的回忆保证与有独立起点等价。`separateReasons`、`commonAttention` 检验两个时段的不同安排。

本模块 4 条命名定理均附 `#print axioms`。使用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`，并核对目录引用。审计未发现公理依赖。

## 6. 归因与边界

这里的“起点”指有独立根据的证明，不能由主观上无法不相信直接替代。模型没有穷尽所有辩护途径，也没有证明人不能一次审视整段证明。未把条件性的回路列为原典循环。下一步应逐项核对 III §§22–27 是否实际调用已经离开注意的判断。

[回到六篇逐段审查](../research/meditations.md) · AI 辅助校读与形式化，待独立复核。
