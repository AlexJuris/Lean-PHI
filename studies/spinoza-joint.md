# 《伦理学》第一部的 36 条读法能否同时成立？

**在下面给出的解释中，可以。** [总定理 `Joint.verified`](../LeanPhi/Spinoza/Joint/All.lean) 把八个定义、七条公理的候选读法和 36 个编号下的结论放在同一个模型里。它还要求有限样态确实存在，沿有限样态的因果边回溯不会成环。

这个结果回答了一个可满足性问题。它使用了额外的解释条件，部分结论只覆盖原文的一种弱读法。尤其是 I.36，若要求每个存在者都直接产生另一物，**这个模型有反例**。我们尚未从开篇的定义和公理独立推出全部原命题。

[S08](spinoza-effect-gap.md) 从本模型单独提取开篇与前 35 项，在间接无限样态和有限端点上检验无直接或间接因果结果的情形。[S06](spinoza-s06.md) 则替换因果结构，将加强的 I.36 与另外 35 项放回同一个模型。两者共同说明为什么核查原证时须另问后继条件从何而来。

[拉丁原文，版本 248479](https://la.wikisource.org/w/index.php?title=Ethica/Pars_prima_-_De_Deo&oldid=248479) · [第一轮逐条自译、明引与反例](spinoza-e1.md) · [对象和关系](../LeanPhi/Spinoza/Joint/Core.lean) · [定义和公理的检验](../LeanPhi/Spinoza/Joint/Foundations.lean)

| 读哪一段 | 关键问题 | Lean 中的证明 |
| --- | --- | --- |
| [I.1–16](spinoza-joint-early.md) | 两个有限样态需有什么共同之处，才能保留因果关系？ | [Early.j01–j16](../LeanPhi/Spinoza/Joint/Early.lean) |
| [I.17–26](spinoza-joint-middle.md) | 在所有情境都存在，是否意味着自身本质蕴含存在？ | [Middle.j17–j26](../LeanPhi/Spinoza/Joint/Middle.lean) |
| [I.27–36](spinoza-joint-late.md) | 哪些事实不能改变？每个事物都能成为别的事物的原因吗？ | [Late.j27–j36](../LeanPhi/Spinoza/Joint/Late.lean) |

## 从一个有限样态读起

把箭头从原因画向结果。每个自然数 n 都给出三种样态，模型另含唯一实体 `god`。属性也用自然数标记。选择这些编号是为了造出可检验的例子。

```text
属性的绝对本性 → direct n → indirect n
… → finite 3 → finite 2 → finite 1 → finite 0
```

第一行的两类样态都没有同类界限。第二行的每个样态都受另一有限者限制。每个样态都在神中，神是其存在因和本质因。图只标出属性直接产生或以样态为中介的路径。两个检验情境中的神性相同，存在者、行动事实与产生次序也相同。每个对象按自己的编号行动，换成下一个编号就不成立。

取 `finite 0`。它在两个情境都存在，以 `finite 1` 为直接先因，却没有直接的下游结果。用它可以检验几种容易混用的说法。

| 被检验的读法 | 检验结果 | 证据 |
| --- | --- | --- |
| I.3 的共同内容只看各自的编号 | 0 和 1 不同，A4 和 A5 将排除这条因果边。计入直接先因的编号后，两者共享 1 | [Early.sparseConflict](../LeanPhi/Spinoza/Joint/Early.lean) |
| D3 的概念依存与 A4 的原因知识 | 认识 0 的结果涉及先因 1，但构成样态概念所需的实体取神。排除自因后，两种关系仍有差异 | [dependencyConflict](../LeanPhi/Spinoza/Joint/Foundations.lean) |
| A7 的可构想缺席与某个情境中实际缺席 | 0 依赖他物，按选定读法可构想为缺席，两个情境中却都存在 | [absenceConflict](../LeanPhi/Spinoza/Joint/Foundations.lean) |
| I.16 的随出与 I.21 的直接随出 | 若全部可理解样态都直接随出，0 就必须无界，与它有界相冲突。允许中介可保留覆盖 | [directConflict、mediatedCoverage](../LeanPhi/Spinoza/Joint/Foundations.lean) |
| I.36 的同一说明方式与直接致因 | `direct 0` 是编号相同的另一对象，`finite 0` 却没有直接使之存在的对象 | [Late.strongerFails](../LeanPhi/Spinoza/Joint/Late.lean) |

第四行还有一个**不依赖具体编号的结论**。任取一个被所有属性判为有界的样态。若 I.16 式的覆盖给它一项说明属性，且每次说明都意味着直接随出，I.21 就在这项属性下推出无界。[`noDirectBridge`](../LeanPhi/Spinoza/Joint/Foundations.lean) 对任意满足这些条件的模型证明了冲突。这里额外要求同一个样态对每项属性都有界。

<a id="s03"></a>

## S03　无尽回溯能得到多少个不同原因？

**归属回查**　原文要求由另一原因如此继续。下面另问同一路径上的所有原因是否两两不同。这一更强问题由读者提出，两点循环只检验这个加强，不计入 I.28 的原典缺口。

按原典 *PROPOSITIO XXVIII* 及证明的末段，有限而有确定存在的个体要由另一有限原因规定，如此继续。[首轮两点循环](spinoza-e1p27-36.md)表明，每一步的原因不同于当前结果，仍允许隔一步回到原处。以下结果都把无环性单独标出。

| 条件 | 能证明什么 | 定理 |
| --- | --- | --- |
| 仅有第一轮的产生规则 | 两点循环也满足规则，但违反无环性 | `twoCycle`、`cycleExcluded` |
| 产生规则，且不能沿正长度的有限因果路径回到起点 | 对每个指定的 n 都存在一段路径，给出 n 个互异且不同于起点的先因 | `distinctAncestors` |
| 再选取图中的自然数链 | 从 k 出发，第 i 项明确为 k+i。一条序列适用于所有深度，且无重复 | `acyclic`、`infiniteChain` |
| 单独将有限链延长到负整数 | 保留非负整数间所有旧边，同时让 0 有直接结果 −1。每个有限者都有先因和直接结果，仍然无环 | `TwoSided.oldEdges`、`TwoSided.compatible` |

任意长的有限路径与一条无限序列所用的量词次序不同。[`Regress.lean`](../LeanPhi/Spinoza/Joint/Regress.lean) 先证对每个深度各有一段路径，再在自然数模型里显式给出统一的无限序列。没有在一般的存在证明中默选一整串原因。[整数链实验](spinoza-two-sided.md)只处理有限样态。

## S05　整数链上，I.3 还能排除哪些因果边？

在 `1 → 0 → −1` 中，每项记入自身和直接先因的编号。相邻两项各有共同内容，1 和 −1 却没有。于是 I.3 排除两端之间的直接边。若只从 −1 的内容中删掉 0，A4 和 A5 就不再允许 `0 → −1`。若反过来把所有先因都计入内容，链上每一对样态都有共同编号。见[三种读法](spinoza-s05.md)与[局部定理 `ChainContent.compatible`](../LeanPhi/Spinoza/Joint/ChainContent.lean)。这项检验没有改动 `Joint.verified`。

## 八个定义和七条公理如何进入模型

按[第一部开篇 *Definitiones* 与 *Axiomata* 的编号](https://la.wikisource.org/w/index.php?title=Ethica/Pars_prima_-_De_Deo&oldid=248479)定位。中栏是中文节意，右栏是研究者的取舍。[`definitions` 与 `principles`](../LeanPhi/Spinoza/Joint/Foundations.lean) 对这些取舍作逐项检验。它们可以调用已在具体模型中证明的命题，因而不能据此推断原书的演绎次序。

| 编号 | 原文要点 | 在这组对象上怎样检验 |
| --- | --- | --- |
| D1 | 自因者的本质蕴含存在 | 成为自身存在因等价于本质蕴含存在 |
| D2 | 同类中的有限者可由同类的另一物限制 | 以实际限制边代表可限制性。恰好 `finite n` 有这种界限 |
| D3 | 实体在自身中，通过自身构想，不需要他物概念 | 三者同时满足恰好选出 `god` |
| D4 | 属性是理智所把握的构成实体本质者 | 用自身构想和能承载相应编号的样态来近似理智所见 |
| D5 | 样态在他物中并通过它被构想 | 所有依附对恰为一个样态与神 |
| D6 | 神绝对无限，具有无穷多属性，各表达永恒无限的本质 | 自然数列给出互异属性。用本质蕴含存在和无同类界限解释表达，另检验属性完备性 |
| D7 | 自由者凭自身本性存在，行动仅由自身规定 | 只有神满足这两项。每个样态都有由他者规定的行动。I.32 单独考察意愿 |
| D8 | 永恒涉及由自身定义必然随出的存在 | 要求处处存在且本质内容蕴含存在内容。I.21 只检验通过属性而无界且处处存在 |
| A1 | 存在者在自身中或在另一物中 | 穷尽模型中的两类对象 |
| A2 | 不能通过他物构想者须通过自身构想 | 对实际给出的构想关系检验这一方向 |
| A3 | 确定原因给出结果，无确定原因则结果不可能发生 | 分别检查存在与行动事实。行动的正反例都存在，存在事实则全部为真 |
| A4 | 结果的知识依赖并涉及原因知识 | 两个方面均用因果边表示涉及，模型额外容许反向推断 |
| A5 | 毫无共同之处者的概念不能相互包含 | 按包含直接先因编号的内容判定。确有互不相交的样态 |
| A6 | 真观念须与其对象相符 | 用行动是否被规定判定肯定和否定观念，再与实际事实对照。另检查理智把握的对象在属性或样态中有对应 |
| A7 | 能构想为不存在者，其本质不蕴含存在 | 以依赖他物作为可构想缺席的判据，另检验这一选择的后果 |

## 如何复核

模型预先只设一个实体，故 I.2、I.5、I.6 的部分条件没有实例。I.11 已有指定的候选对象，I.12–13 的分割关系预先排除了实体，I.29 和 I.33 的两个情境也按定义共享事实和次序。可对照首轮的[双实体检验](../LeanPhi/Spinoza/E1Tests.lean)和[允许样态缺席的模型](../LeanPhi/Spinoza/E1Links.lean)。数学上的可满足性不能替代这些解释选择所需的文本论证。

在仓库根目录用 Lean 4.33.1 执行以下命令。

```sh
lake build
lake env lean Audit.lean
lake env leanchecker -v LeanPhi
```

审计检查首轮与本轮各 36 个定理名、总定理、所有案例模块的导入和公理依赖。若要直接查看合取中每个字段的类型，可在导入 `LeanPhi` 后执行以下命令。

```lean
open LeanPhi.Spinoza.Joint
#print Definitions
#print Principles
#print EarlyResults
#print MiddleResults
#print LateResults
#check verified
#print axioms verified
```

下一项研究可以沿用 [S05](spinoza-s05.md) 的整数链，检验加入神与无限样态后，有限样态间能否仍有一对没有共同内容。
