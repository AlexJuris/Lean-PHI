# D06B　我辨不出部分，能否断定心灵不可分？

[八项复查与发表判断](../research/descartes-reassessment.md#d06b) · [独立 AI 审读](../reviews/descartes/epistemic.md) · [本次 Lean 检验](../LeanPhi/Descartes/DivisionReply.lean)

## 结合答辩和书信的复查

**暂撤作者缺口，绝对单纯性的依据尚未判定。** 《提要》关于半个心灵的说法及[《激情》§§30、47](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Premi%C3%A8re_partie>)限制了“分”的意义。后者也使用器官相依意义上的身体整体性。旧例允许的第三种构成，尚未证明符合原论域。

新检验 `descriptions` 让两个描述都有相反的可分报告，分别指向同一对象或不同对象。只有把报告看作不随描述改变的属性，才可用 `distinctReferents` 判异。`noSpatialHalf` 在分半须有广延时排除无广延者的空间分半。对更广的内部构成问题，`nonspatialQuestion` 只区分两个谓词，不主张心灵真有部件。

## 初审记录与原模型

**研究内容与判定**　笛卡尔在第六沉思 §19 另给一条心身有别的理由，自称足以独立成立。若“整全”指活动归于同一个主体，从反省时分不出部分到根本没有可行的划分，**不能推出**。若整全已经指绝对单纯，下面的反例就不适用。最后从相反属性到非同一的推断另查。

### 1. 原文与范围

[第六沉思拉丁文](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) §19，[AT VII 85 末](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/115>)至[86 页第 1–15 行](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/116>)。*nullas in me partes possum distinguere* 是我分辨不出自身的部分，*indivisibilis* 是不可分。[《提要》§2](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Synopsis_Sex_Sequentium_Meditationum>) 以不能设想半个心灵作说明。另对读[第五组答辩 AT VII 390](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/420>)。作者拒绝从心灵理解有部分的物体就推到心灵里也有这些部分。这里不作这种推断。

### 2. 原文推断

1. 反省自己作为思维之物时，我看不出部分，并把自己理解为一个整全的东西。
2. 即使切掉身体的一部分，心灵也没有因此少去一块。意愿、感受、领会是同一心灵的活动。让步接受把机能本身当作部分的分法也被排除了。
3. 作者据此判心灵根本不可分。广延物都能在思想中分割，所以可分。于是两者不同。§19 明说即使没有先前的证明也足够，故不先调用 §9 的结论。

### 3. 从文字到符号

| 编号 | 身份 | 所查条件 | Lean 表示 |
| --- | --- | --- | --- |
| P1 | 原文 | 反省无可辨划分，诸活动属于同一主体 | Simple seen、Unified |
| P2 | 让步 | 按失去肢体或按不同机能划分均不可行 | Data |
| I1 | 所查过渡 | 没有任何可行划分 | Simple part |
| C | 末步 | 一方可分另一方不可分，因而有别 | different |

### 4. 检验与对照

设同一个人作出意愿、感受和理解。反省时没有一种可辨的划分。身体可以按肢体划分。让心灵的肢体分法、机能分法全都失败。还剩一个位置给不等于这两类的划分，例如一种不对应任何器官、也不按功能分工的内部构成。甲表允许这种构成而反省无法把它区分开，乙表则没有这种构成。两表对主体、反省结果、肢体、机能的取值完全一样，唯有甲表不满足 I1。第三项是一个逻辑可能性的占位，不声称发现了真实的心理部件。

如果一开始就把“一个整全的东西”解为没有任何可能的组成，甲表直接被排除。要讨论的便是这种强认识本身如何取得。还有一条较短的路。若同一人在同一认识方式下对心、身用同一个“能否辨出划分”的判准，已有一正一负就足以说明对象不同。若只是两种描述下显现不同，这个同一判准仍需辩护。

### 5. 证明与复验

[Parts.lean](../LeanPhi/Descartes/Parts.lean)　`hiddenCut` 在同一个合取式中给出甲乙两表，证明缺口限于 I1。`detectsIff` 检验需要多强的可辨性。`different` 给出相反属性的非同一推导，`directTest` 是直接使用可辨性时的非空例子。

本模块 4 条命名定理均附 `#print axioms`。使用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`，并核对目录引用。审计未发现公理依赖。

### 6. 归因与边界

初审按主体统一的读法登记一处缺口、一个反模型和一项隐含条件。未反驳心灵单纯性本身，未反驳 §9。初审建议先判断《提要》所说“只能将心灵理解为不可分”是在报告已确知的单纯性，还是复述 §19 的推论。若前者另有依据，应撤回此处计数。

### 7. 补充条件

**H1**　只要心灵有某种可行的划分，就至少能在上述反省中辨认一种。给定没有辨认出任何划分，这条条件恰与不可分等强。无需更强地假设每一个部分都能被逐一发现。该条件揭示反省理由还需承担什么，不能独立充当它的证明。

[回到六篇逐段审查](../research/meditations.md) · AI 辅助校读与形式化，待其他研究者复核。
