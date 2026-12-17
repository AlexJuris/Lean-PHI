# D02A　蜡的变化能逐一想象吗？

**研究内容与判定**　**尚未判定**　一批有限图像不能穷尽蜡的可能变化。若要排除随规则逐次生成的想象，须说明作者说的把握要求什么。

## 1. 原文与范围

[第二沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_II>) §§11–14，AT VII 30–33。*innumerabiles* 指无数变化。对读[第六沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) §§1–3，千边形可以理解，眼前的模糊形象却不足以把它与别的多边形区分开。

## 2. 原文推断与重构

1. P1　允许加热前后是同一块蜡。颜色、气味、形状的改变没有消灭这种同一。
2. P2　可变性涵盖无数形状，沉思者不能一一想象它们。C　把握蜡靠心智的审察。
3. R1　用自然数编号一列可取的形状。一次呈现只有有限上界，暂不把每种变化都当成现实发生。若要求想象须一次穷尽，而且把候选限定为想象或理智，才有排除式推理。

## 3. 检验与对照

令第 n 次只画第 n 个形状。任一批有上界的图像都遗漏一个形状，但任给一个编号都能在相应时刻画出。若理解生成规则本身就属于理智，这个例子和作者相容。偷偷换掉蜡仍能给出同样的色形次序，故本模型不从色形推出同一。

## 4. 证明与复验

[Wax.lean](../LeanPhi/Descartes/Wax.lean)　`beyond` 取上界的后继。`changing` 对比逐次与一次呈现。`inspect` 列出排除所需的两条解释条件，`instanceOfInspection` 给出有实际图像的例子。

本模块 4 条命名定理各附 `#print axioms`。登记时用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean` 和 `lake env leanchecker -v LeanPhi`。未检出公理依赖，定理与模块引用已核实。

## 5. 归因与边界

能依次画出也没有证明能靠想象把握全部。原文允许把识别规则归给理智。此项未登记缺口。

[返回五项著作审查](../research/descartes-corpus.md) · AI 辅助校读及形式化，待独立复核。
