# 谁在用证明助手检验哲学原典？

**Lean-PHI 方法对照与源码导读**　2026-12-17 · [研究指南](README.md) · [本地案例目录](../LIBRARY.md)

与 Lean-PHI 最直接重合的工作已经细到同一篇原典、同一条命题。想读《白马论》，先看 [Ariake 的请求模型](https://github.com/takuya50/buddhist-comparative-logic/blob/fb5df78faed12990b67015c8ab796d7dcf030356/lean/BuddhistComparativeLogic/Comparative/ChineseThought/WhiteHorse.lean#L246-L265)。想查《伦理学》第一部命题五，先对照 [Nakamura 的可区分条件](https://github.com/Nakammura/spinoza-ethica-lean/blob/6d4c0461265e50a3bbedb640fe60d9ad292b50a7/Ethica/Pars1/ModalForm.lean#L367-L396) 和 [Maza 的三个条件](https://github.com/alejandroOPI/ethica-foundations/blob/a1d0ac15be6f266466eb4ad6e3f2501dfa0ec5ab/Ethica/Proofs/Principles.lean#L58-L79)。想改进证据登记，先看 [Myers 主编项目的证明项分析](https://github.com/PrototypeVersions/PhilosophyInLean/blob/fc8a15d53715dee6d3d9661b8ef8091b51947616/scripts/ExportAudit.lean#L39-L76)。

**2026 年 12 月仍能看到相关工作。** 当月的公开提交包括 [Ariake 项目收窄因明判定的适用范围](https://github.com/takuya50/buddhist-comparative-logic/commit/fb5df78faed12990b67015c8ab796d7dcf030356)、[Myers 项目并列不同逻辑读法](https://github.com/PrototypeVersions/PhilosophyInLean/commit/fc8a15d53715dee6d3d9661b8ef8091b51947616)、[跨原典项目提供繁体中文入口](https://github.com/superpeterlinkai-png/formalization-of-philosophical-arguments-public/commit/076b0bca29fd6a7e080fd12cb901dfa38430d6e1)和 [Maza 项目把 I.5、I.14 连到 1677 年版页面](https://github.com/alejandroOPI/ethica-foundations/commit/a1d0ac15be6f266466eb4ad6e3f2501dfa0ec5ab)。这些提交可以核查项目近期做了什么，无法据此推断同行评审状态。

本文按**能否查到原文、能否比较前提、能否看到证明或反模型**选材。区分作者自报、源码所写和本地实跑。外部仓库按所查提交固定链接，未逐库构建。以下对照由 AI 辅助完成，未作独立复核。本次可定位的论证缺口、机验反例、未经证明的隐含前提增量均为 **0**。I.5 的检验复用已有模型。

## 与 Foundation 在哪里一致？

[Foundation](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/README.md) 把数学逻辑本身作为研究对象。Lean-PHI 逐段检查作者援引的理由。两者可以用同一个反例原则，却要回答不同层次的问题。

| 比较维度 | Foundation | Lean-PHI | 对照 |
| --- | --- | --- | --- |
| 证明凭什么可信 | Lean 4 内核检查证明项 | 同样由 Lean 4 内核检查，另做[公理审计](../Audit.lean)与重放 | 一致 |
| 什么能否定一个语义推断 | [语义后承](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/Foundation/Logic/Semantics.lean#L247-L285)要求每个满足前提的模型都满足目标 | 给出同一解释中前提全真、目标为假的具体见证 | 一致 |
| 前提和模型怎样表达 | 有公式集、满足关系和证明系统等通用定义 | 常用结构字段、谓词和定理参数表达一段原文的条件 | 部分一致 |
| 是否把公式本身当作数据 | 显式定义[命题公式](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/Foundation/Propositional/Formula/Basic.lean#L13-L23)和[一阶公式](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/Foundation/FirstOrder/Syntax/Classical/Formula.lean#L28-L46)，可研究公式结构与推导规则 | 例如[《小取》](../LeanPhi/Mozi/Xiaoqu.lean)直接用 Lean 的量词、蕴含和谓词 | 做法不同 |
| 要证明什么 | 例如在指定一阶系统中证明[语义后承与可证性等价](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/Foundation/FirstOrder/LK/Completeness/CounterModel.lean#L236-L263) | 某段论证在哪个读法下成立，去掉哪项条件便有反例 | 对象不同 |
| 解释责任 | 数学上的系统、规则、模型由定义确定 | 还需回答某条规则出自谁、原文何处、是否有另一读法 | 任务不同 |

按上述六个问题，有两项一致、一项部分一致、三项有区别。这个划分用于选方法，不能换算成工作量或源码相似度。**直接依赖为 0**。核对本地 [Lake 配置](../lakefile.toml)、[依赖清单](../lake-manifest.json) 和案例导入树，未见 Foundation。所查 [Foundation 工具链](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/lean-toolchain) 为 Lean 4.37.0，[依赖 Mathlib](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/lakefile.toml)。本次 Lean-PHI 检验使用 [4.33.1](../lean-toolchain)。

### 最值得借用的三个符号

- `M ⊧ C` 表示一个给定模型满足结论。即使一个模型同时满足全书所选命题，这仍只展示了它们可以同时成立。
- `Γ ⊨ C` 表示选定模型类中，凡满足 Γ 的都满足 C。一个满足 Γ 且使 C 为假的模型就能推翻它。
- `Γ ⊢ C` 表示按指定系统的规则可以证明 C。要从语义反例断言某套演算也推不出来，需要该演算对所选语义可靠。Foundation 分开定义了[可证关系](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/Foundation/Logic/Entailment.lean#L30-L38)和[语义关系](https://github.com/FormalizedFormalLogic/Foundation/blob/d97a8b59b20ce7fb69594122974beaf6f960f7c3/Foundation/Logic/Semantics.lean#L134-L151)。要排除一个可证性主张，用到的是可靠性方向。

**在我们项目里怎么用？** 以 [I.14 的模型检查](../studies/argument-audit.md) 为例。若一个模型在定义实体时就要求它等于神，模型中唯一性当然成立。要检验斯宾诺莎给出的论证，还得回到允许多个候选实体的解释中，逐条核对他当场可用的根据。

### 同一组织里更近的两个参考

1. [GodExistence](https://github.com/FormalizedFormalLogic/GodExistence/blob/3a4ed8e4479db14841878c22db47dd68d6be3bf2/GodExistence/Argument.lean#L76-L97) 将积极性质等条件写在定理签名中。[方框的定义](https://github.com/FormalizedFormalLogic/GodExistence/blob/3a4ed8e4479db14841878c22db47dd68d6be3bf2/GodExistence/Basic.lean#L94-L101)是对可达世界全称量化。固定出发世界 `w`、令 `R h = K w h`，就得到我们[海战案例的 Necessary](../LeanPhi/Aristotle/SeaBattle.lean#L7)。这只是局部语义对应。对方该定理标出 S5，海战案例没有假设 S5。亚里士多德在[《解释篇》第九章](https://classics.mit.edu/Aristotle/interpretation.1.1.html)自己区分了整个析取必然与某一支必然，不能把他反驳的说法算到他头上。
2. [ModalLogic](https://github.com/FormalizedFormalLogic/ModalLogic/blob/9c485ca95e35d85f39216e2f3c7b9a3d3c6b752d/README.md#L5-L13) 的表格分列已证、已证不可推和未决，[明确依赖 Foundation](https://github.com/FormalizedFormalLogic/ModalLogic/blob/9c485ca95e35d85f39216e2f3c7b9a3d3c6b752d/lakefile.toml)。若今后要比较同一串公式分别在 K、T、S5 中的可证性，可再评估这套做法。眼下先把各案例里的“必然”究竟量化什么标清楚。

## 直接可借鉴的 Lean 4 项目

| 项目与署名 | 查到的实例 | 可以借什么 |
| --- | --- | --- |
| [Formalizing Philosophical Texts](https://github.com/superpeterlinkai-png/formalization-of-philosophical-arguments-public/blob/076b0bca29fd6a7e080fd12cb901dfa38430d6e1/README.md)，账号 superpeterlinkai-png | [C01–C56 索引](https://github.com/superpeterlinkai-png/formalization-of-philosophical-arguments-public/blob/076b0bca29fd6a7e080fd12cb901dfa38430d6e1/catalog/INDEX.md)列出康德、黑格尔、弗雷格等著作的段落和 Lean 声明。同仓另设的康德研究中，[allDoNotRecoverJoint](https://github.com/superpeterlinkai-png/formalization-of-philosophical-arguments-public/blob/076b0bca29fd6a7e080fd12cb901dfa38430d6e1/studies/kant/lean/Alternatives.lean#L111-L115)给出 21 项成立却找不到同一状态满足联合要求的情形 | 把原文位置、逻辑式、Lean 声明放在同一条记录里。其中 C 系列与另设的 Q 系列编号分开。作者注明工作稿未署名，起草和检查都用了同一 AI 模型 |
| [Philosophy in Lean](https://github.com/PrototypeVersions/PhilosophyInLean/blob/fc8a15d53715dee6d3d9661b8ef8091b51947616/README.md)，Blake A. Myers 主编 | [Fitch 悖论](https://github.com/PrototypeVersions/PhilosophyInLean/blob/fc8a15d53715dee6d3d9661b8ef8091b51947616/PhilosophyInLean/Fitch.lean#L64-L110)把冲突的四个条件显式列出，再分别撤掉条件试模型。[导出脚本](https://github.com/PrototypeVersions/PhilosophyInLean/blob/fc8a15d53715dee6d3d9661b8ef8091b51947616/scripts/ExportAudit.lean#L39-L76)分开收集公理依赖和证明参数的使用情况 | 点掉一项条件时同时展示原推断与对应见证。参数在证明中出现，仅说明这份证明提到它 |
| [Buddhist and Comparative Asian Logic](https://github.com/takuya50/buddhist-comparative-logic/blob/fb5df78faed12990b67015c8ab796d7dcf030356/CITATION.cff#L27-L30)，Nimble Ariake | [白马](https://github.com/takuya50/buddhist-comparative-logic/blob/fb5df78faed12990b67015c8ab796d7dcf030356/lean/BuddhistComparativeLogic/Comparative/ChineseThought/WhiteHorse.lean#L128-L200)检验包含与同一。[墨家类推](https://github.com/takuya50/buddhist-comparative-logic/blob/fb5df78faed12990b67015c8ab796d7dcf030356/lean/BuddhistComparativeLogic/Comparative/ChineseThought/MohistCanons.lean#L278-L297)保留句式平行、同类和目标对象具备理由，结论仍可为假 | 为名、选择条件、适用对象分别建模。该项目把这些比较标为现代重构，不能据此认定古人已经采用某种演算 |
| [YangmingLean](https://github.com/xi-zhao/yangming-lean/blob/a6cc3ecd46ff2127d0dda77460c5de1375d05903/README.md)，Xi Zhao | [ScholarAudit](https://github.com/xi-zhao/yangming-lean/blob/a6cc3ecd46ff2127d0dda77460c5de1375d05903/YangmingLean/ScholarAudit.lean#L210-L250)把 Lee 讨论朱熹时的一段推理拆出 HZ1、HZ2，先证明二者联合充分，再分别撤去给出见证 | 把原作者、后世注家、现代研究者分栏。该例检验的是对现代论文的重构 |
| [Dialectic](https://github.com/smnicoletti/dialectic)，账号 smnicoletti | [模态例子](https://github.com/smnicoletti/dialectic/blob/e1591d51d7df462858d181f0a7a38c01ff8fa25a/Dialectic/Examples/ModalOntologicalArgument.lean#L3-L64)明确列出逻辑、来源、原句编号、改述、形式意义和推导。作者注明仅借鉴 Plantinga，限定在 K | 给不写 Lean 的读者增加一个可核对的中间层。也提醒我们，拿原著作灵感的练习需要单独标明 |

### N01 · 两种请求都能满足，能否说明所求相同？

[《小取》“是而然”段，修订号 2637047](https://zh.wikisource.org/zh-hans/墨子/小取)以同一匹白马作为骑马的见证。[《白马论》第二篇，修订号 2440799](https://zh.wikisource.org/zh/公孫龍子/2)的答者改问黄马、黑马能否应求。只取问答正文。对应[本地旧读法 N01](../studies/names-white-horse.md)。

| 固定的条件 | 能判定到哪一步 | 证据 |
| --- | --- | --- |
| 白马和黄马都能牵来 | 两个请求这次都能满足。只牵来黄马，答案就不同 | 本地 [twoHorses](../LeanPhi/Names/WhiteHorse.lean#L59) |
| 固定候选对象的总范围，允许逐匹测试。对每一种可牵来的组合，两个请求都给出相同答案 | 两个请求认可的对象逐个相同，即外延相同。证明用到了只提供一匹马的情形 | 本地 [allStocksIff](../LeanPhi/Names/WhiteHorse.lean#L14) |
| 外延已经相同，进一步询问请求所写的特征条件是否相同 | 仍不能推出。对方另用两个对象的模型检验两项特征恰好挑中同一批对象，要求本身仍有区别 | Ariake 的 [same_extension_does_not_determine_search_request](https://github.com/takuya50/buddhist-comparative-logic/blob/fb5df78faed12990b67015c8ab796d7dcf030356/lean/BuddhistComparativeLogic/Comparative/ChineseThought/WhiteHorse.lean#L246-L265) |

这三行可以同时成立。最后一行另换成专门检验同外延的例子，不能说它证明了“马”和“白马”外延相同。把“所求一”读成外延相同还是要求相同，仍属文本解释问题。

### 《小取》 · 证明用过、条件不可删、作者确实写过

令 A 表示第一处“爱人”成立，B 表示后一处“爱人”成立。P1 是“爱获便算 A”，P2 将获换成臧，P3 是“B 需要遍爱所有人”。本次在 Lean 4.33.1 中打印了 [universalOfSameReading](../LeanPhi/Mozi/Xiaoqu.lean#L38-L46)。在这个例子里，三个常被混淆的问题各有自己的证据。

| 问题 | 本地实查 |
| --- | --- |
| 这一份证明用了什么？ | 证明项调用 `universalOfBridge r.p1 r.p3 p4.mp`。没有取 `r.p2`，同义假设只用从 A 到 B 这一向 |
| 去掉正向会怎样？ | [splitReadingWitness](../LeanPhi/Mozi/Xiaoqu.lean#L83-L98)保留 P1–P3、B → A 和爱获而不爱臧的情境。从爱获到爱所有人的结论会失败 |
| 原文是否给了 A → B？ | “是而然”和“一周而一不周”两段各有自己的用法。当前把 A 与 B 接起来的 P4 属解释者的选择，不能由 Lean 的公理报告替作者作答 |

可直接改进的地方是让读者同时看到**参数、字段和方向**。只列显式参数会看到 `r` 和 `p4`，还看不到 `r.p2` 没被调用。只看 `#print axioms` 会读到无公理依赖。两种报告都不能单独说明哲学前提最少需要几条。

## 同一条《伦理学》I.5，为什么会有不同结果？

[拉丁文第一部，修订号 248479](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)，对照 I.4–I.6、I.1、D3、A6。I.5 要排除两个或更多具有同一本性或属性的实体。以下只检验把 *ejusdem naturæ sive attributi* 读作“共享任一属性就不能是两个实体”的版本。对“同一本性”的其他解释尚未判定。

1. **I.4 的分支。** 不同事物或者凭实体的属性之别、或者凭样态之别区分。
2. **I.5 的属性分支。** 作者从仅凭属性区别转到同一属性下只有一个实体。若“区别”意为至少一项不同，令甲有 {a}、乙有 {a, b}，就既能凭 b 区分，又能共享 a。若把“属性之别”直接读成两份清单不交，该步随之成立，须另交代为何 I.4 能给出这么强的前提。
3. **I.5 的样态分支。** 作者引用 I.1 的本性优先，要求撇开样态，援引 D3、A6 在自身中考察实体。若恰好只有样态可区分二者，撇开之后凭什么还能认定此前不可能有两个？[本地 cannotStrip](../LeanPhi/Spinoza/E1Tests.lean#L137-L147)保留两个实体和实际依附其一的样态来检验这一点。
4. **I.6 的去向。** 证明沿用 I.5，再引 I.2、I.3 排除实体间的产生。若将“不许共享任何一项”放宽为“不许所有属性都一样”，就会改变后文可以援用的结论。

| 重构 | I.5 的关键做法 | 该结果覆盖什么 |
| --- | --- | --- |
| [Lean-PHI](../studies/spinoza-e1p02-08.md) | [p05](../LeanPhi/Spinoza/E1P02_08.lean#L90-L111) 把共享一项就整表相同写成 `WholeProfile`，把移去后起根据仍可区分写成 `Strip`，另有 `Grounds`、`P1` 等条件 | 撤掉前者有 [cannotUnifyProfiles](../LeanPhi/Spinoza/E1Tests.lean#L46-L73)，撤掉后者有 [cannotStrip](../LeanPhi/Spinoza/E1Tests.lean#L137-L147)。两项是这套重构的条件，未证明它们是唯一修补 |
| Yuki Nakamura，[2026 预印本](https://arxiv.org/abs/2605.02331) | [常规证明](https://github.com/Nakammura/spinoza-ethica-lean/blob/6d4c0461265e50a3bbedb640fe60d9ad292b50a7/Ethica/Pars1/Propositions.lean#L229-L234)直接援用 A12。另做撤去 A12 的检验，[A22](https://github.com/Nakammura/spinoza-ethica-lean/blob/6d4c0461265e50a3bbedb640fe60d9ad292b50a7/Ethica/Pars1/ModalForm.lean#L367-L396)要求不同实体至少有一项属性不同 | 借助经典反证法，A22 可推出全表相同则同一。[四元素模型](https://github.com/Nakammura/spinoza-ethica-lean/blob/6d4c0461265e50a3bbedb640fe60d9ad292b50a7/Ethica/Pars1/Models/Counterexamples.lean#L149-L261)仍允许不同实体共享一项。这里的 A12、A22 是项目编号 |
| Alejandro Maza，[2026 年 12 月第 1.4 版](https://github.com/alejandroOPI/ethica-foundations/releases/tag/foundations-v1.4) | [substanceSharingCost](https://github.com/alejandroOPI/ethica-foundations/blob/a1d0ac15be6f266466eb4ad6e3f2501dfa0ec5ab/Ethica/Proofs/Principles.lean#L58-L79) 在每个实体至少有一项属性的条件下，把目标分解为三项合取并证明等价 | 共享一项确定整表、整表确定样态、属性和样态足以辨别实体。[withoutUnity](https://github.com/alejandroOPI/ethica-foundations/blob/a1d0ac15be6f266466eb4ad6e3f2501dfa0ec5ab/Ethica/Proofs/Independence.lean#L76-L89) 让第 n 个实体拥有除 n 外的所有属性。0 和 1 都有属性 2，仍可区分。其 `FixedModes` 与本地 `Strip` 的等价性尚未判定 |
| [pauljv07](https://github.com/pauljv07/Ethics-spinoza-in-lean) | 明列 [A5′](https://github.com/pauljv07/Ethics-spinoza-in-lean/blob/9359fd83dfc5f90a301308a1408f79dfcc4e55e1/Ethica.lean#L146-L163)，共享属性的实体可通过彼此构想，再用实体只能通过自身构想来证 [P5](https://github.com/pauljv07/Ethics-spinoza-in-lean/blob/9359fd83dfc5f90a301308a1408f79dfcc4e55e1/Ethica.lean#L320-L329) | [A5'_indispensable](https://github.com/pauljv07/Ethics-spinoza-in-lean/blob/9359fd83dfc5f90a301308a1408f79dfcc4e55e1/Ethica/Independence.lean#L206-L225) 撤去该条件后允许两个实体共享属性。原书 A5 的方向是无共同之处就不能相互理解，A5′ 所需方向要另交代 |
| [BapMel 的 Ethicoq](https://github.com/BapMel/ethicoq/blob/51f37e6d6316890cb443d04563cbfb9abf0a7684/README.md)，Coq | 它的 [I.4](https://github.com/BapMel/ethicoq/blob/51f37e6d6316890cb443d04563cbfb9abf0a7684/ethicoq.v#L773-L783) 已将不同实体不共享属性写入第一项，并同时排除共同样态。[I.5](https://github.com/BapMel/ethicoq/blob/51f37e6d6316890cb443d04563cbfb9abf0a7684/ethicoq.v#L874-L893) 直接调用 I.4 | 若只比较 I.5 证明长度，会漏看真正的分歧在 I.4 的译法。作者自己也指出重构偏离原证明的路径 |

**Nakamura 的反模型值得复用，但要精确写出它保留了什么。** 所查版本的 [StatedAxioms](https://github.com/Nakammura/spinoza-ethica-lean/blob/6d4c0461265e50a3bbedb640fe60d9ad292b50a7/Ethica/Pars1/Axioms.lean#L280-L317) 里 A3–A6 四项类型都是 `True`，[模型实例](https://github.com/Nakammura/spinoza-ethica-lean/blob/6d4c0461265e50a3bbedb640fe60d9ad292b50a7/Ethica/Pars1/Models/Counterexamples.lean#L198-L212) 用 `trivial` 提供。该结构另含 A8–A11 等解释性条件。其他模块有更实质的[因果条件](https://github.com/Nakammura/spinoza-ethica-lean/blob/6d4c0461265e50a3bbedb640fe60d9ad292b50a7/Ethica/Pars1/Causation.lean#L47-L96)及[模态条件](https://github.com/Nakammura/spinoza-ethica-lean/blob/6d4c0461265e50a3bbedb640fe60d9ad292b50a7/Ethica/Pars1/ModalForm.lean#L260-L286)。仅凭这个反例，不能说《伦理学》七条公理的完整内容都已在同一模型中满足。这里限定的是形式结论的范围，没有据此指摘原著。

### 用 Lean-PHI 自己的定义复查 A22 这一步

把 A22 的“不同实体至少有一个属性不同”翻成本地的 `Distinguish`。这里仅对齐关系的方向和量词。Nakamura 让属性和实体属于同一个类型，本地允许对象与属性分属两类。以下没有导入他的库。

- **第一步成立。** 给定本地的 `Grounds`、`P1` 和 `Strip`，从任意两个不同实体找出一个未被剔除的区分根据。它如果是样态就与 I.1 冲突，故可找到一项属性差异。这一步没有使用 `WholeProfile`。
- **第二步不成立。** 在 [overlap](../LeanPhi/Spinoza/E1Tests.lean#L31-L73) 中，对所有不同实体都能找到差异，仍有两个不同实体共享属性。两份重构在这里给出相同的诊断。从“有差异”推到“无交集”缺少依据。`Strip` 仍是解释者的条件。

<details>
<summary>展开本次复跑的 Lean 4.33.1 例子</summary>

```lean
import LeanPhi.Spinoza.E1Tests

namespace LeanPhi.ReadingComparison
open LeanPhi.Spinoza.E1P1 LeanPhi.Spinoza.E1P02_08 LeanPhi.Spinoza.E1Tests

variable {X A : Type} {r : Reading X} {has : X → A → Prop}

def Distinguish (r : Reading X) (has : X → A → Prop) : Prop :=
  ∀ x y, Substance r x → Substance r y → x ≠ y → Diff has x y

theorem fromStrip (g : Grounds r has) {prior : X → X → Prop}
    (p1 : P1 r prior) (strip : Strip g prior) : Distinguish r has := by
  intro x y sx sy ne
  have w := strip x y sx sy (g.discern x y ne)
  rcases classifyGround g _ w with diff | ⟨d, s, keep, _, ss, ds⟩
  · exact diff
  · exact False.elim (keep s ss (p1 s d ss ds))

theorem sharedDespiteDifference :
    Distinguish isolated overlap ∧
    Substance isolated false ∧ Substance isolated true ∧ false ≠ true ∧
    Shared overlap false true := by
  obtain ⟨p1, strip, sx, sy, ne, shared, _⟩ := cannotUnifyProfiles
  exact ⟨fromStrip byOverlap p1 strip, sx, sy, ne, shared⟩

#print axioms fromStrip
#print axioms sharedDespiteDifference
end LeanPhi.ReadingComparison
```

在临时副本中把本段保存为 `LeanPhi/ReadingComparison.lean`，由 `LeanPhi.lean` 导入。运行 `lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi` 及单独的 `lake env leanchecker -v LeanPhi.ReadingComparison` 均通过。两条定理的 `#print axioms` 都没有公理依赖。主库没有新增模块。本例所用 `E1P1.lean`、`E1P02_08.lean`、`E1Tests.lean` 的 SHA-256 前 16 位依次为 `82f8e03404ebb5ce`、`a00b1adfec514a01`、`20aca1f2311ae5b7`。

</details>

## 可以沿着哪些学术工作继续读？

如果要给这类研究取检索词，优先用 *computational hermeneutics*（计算诠释学）、*formal reconstruction of philosophical arguments*（哲学论证的形式重构）、*automated reasoning in metaphysics*（形而上学中的自动推理）。[计算哲学](https://plato.stanford.edu/entries/computational-philosophy/)是上位领域。[InPhO](https://philpapers.org/rec/BUCFET)重在哲学知识的组织和专家反馈，适合参考目录。要检验推论，以下案例更直接。

| 作者与资料性质 | 已做的工作 | 最值得借鉴的一点 |
| --- | --- | --- |
| David Fuenmayor、Christoph Benzmüller，[2017 年 Isabelle 证明档案](https://isa-afp.org/entries/Lowe_Ontological_Argument.html)及[方法论文](https://arxiv.org/abs/1906.06582) | 反复重构 E. J. Lowe 的模态本体论论证。档案保留七份编号理论文件 | 允许多轮调整逻辑和语义。Lean-PHI 可以每轮同时保留调整前的判定、改动理由和新结论 |
| Paul Oppenheimer、Edward Zalta，[斯坦福的安瑟尔谟项目](https://mally.stanford.edu/cm/ontological-argument/) | 重新检查限定摹状词的消去方式。修订编码 C 中要用三条前提，另一个简化论证 D 只用一条 | 机器找到更短证明后先审查翻译。给原重构、修正版和新论证分别编号 |
| Christoph Benzmüller、Bruno Woltzenlogel Paleo，[IJCAI 2016](https://ijcai.org/proceedings/2016/137) | 对哥德尔本体论论证的特定版本追查不一致，并还原为可供人检查的理由 | 固定手稿版本。交付导致矛盾的条件组，并解释其他版本是否保留那些条件 |
| Christoph Benzmüller、Dana Scott，[2025 年 Isabelle 数据集](https://isa-afp.org/entries/Notes_On_Goedels_Ontological_Argument.html)。另见 Benzmüller 的 [2026 年 Lean 4 预印本](https://arxiv.org/abs/2609.26806)与[配套分析](https://arxiv.org/abs/2609.36279) | 按版本比较模态论证，跨证明助手重做推导，并检查嵌入逻辑是否让证明者获得超出原语言的表达能力 | 区分“声明中允许 S5”和“证明真正需要 S5”。即便两个系统都通过，也要检查允许代入的公式是否超出作者的论域 |
| M. Janowicz、L. Ochnio、L. J. Chmielewski、A. Orłowski，[ICISA 2017 论文，第 2–3 节](https://www.lchmiel.pl/publ/mj_lo_ljc_ao_icisa2017.pdf) | 用 Prover9 检查《伦理学》早期命题，特别说明 I.9、I.10 的表达困难。就 I.11 而言，输出中的目标形如 `∀x (G(x) → N(x))` | “凡是神的都具有某性质”与“有神存在”另列。前者本身没有给出实例 |
| Luc Pommeret，[Spinoza Project](https://lucpommeret.com/projets/spinoza.html)，Coq 项目 | 沿 Charles Jarrett 的逻辑重构区分逻辑必然、自然必然等概念，项目方专门列出 I.33、I.36 例外 | 适合和本地的 [I.36](../studies/argument-audit.md) 逐条核对目标。未经双方前提和目标的逐项对齐，不直接采用对方的不可导判断 |

## 给 Lean-PHI 的建议

下次登记 I.5 这类结果，可以让读者沿一行看到五件事。以下是示意，不改变现有统计。

| 原文步骤 | 公式与解释 | 本次直接使用 | 撤去条件的结果 | 可以报告的范围 |
| --- | --- | --- | --- | --- |
| I.5 的属性分支 | 至少一项有别 → 不共享任何一项 | 若加入 `WholeProfile`，共享一项便使清单全同，与差异冲突 | {a} 和 {a, b} 共享 a | 在清单读法下该过渡不成立。把差异改读成不交会改变前提 |

最先值得实现的是把[现有审计](../Audit.lean)和论证前提分开显示。前者回答证明是否依赖 Lean 公理，后者列出证明用了什么，再由读者核对哪些能归给原作者。每项“删除后不能推出”都应链接反例或独立的不可导证明。没有找到这样的证据时保留“尚未判定”。

### 可提交的讨论稿

> 对照 [N01](../studies/names-white-horse.md) 与[《伦理学》I.5](../studies/spinoza-e1p02-08.md)。在现有白马模型中，所有备选组合给出同样答复可推出外延相同。若把请求另表为特征条件，是否还能推出条件本身相同？Ariake 的例子说明这一步需另查。对 I.5，临时检验 `fromStrip` 与 `sharedDespiteDifference` 把 Nakamura 的 A22 译成本地条件，核对了从区分根据到属性有别的推导，也展示了属性有别仍可共享一项。现有模型未重复登记。仅新增 `research/related-work.md`，未向外部项目提交或认领任务。
