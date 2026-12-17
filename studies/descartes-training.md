# D09A　逐项能学会，能否保证全都掌握？

[八项复查与发表判断](../research/descartes-reassessment.md#d09a) · [独立 AI 审读](../reviews/descartes/otherbooks.md) · [本次 Lean 检验](../LeanPhi/Descartes/PracticeReply.lean)

## 结合答辩和书信的复查

**暂撤作者缺口，保留训练相容性的条件结果。** [1646 年 5 月答伊丽莎白，AT IV，信 CDXXXII](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_4/Texte_entier>)把通用准备与逐件预见分开，着眼于保有判断自由。此说与 §211 的临场办法都值得纳入，不能只考察如何逐一控制身体反应。

`repeatedPractice` 证明，若只保留最后练习的能力，任意有限次重练都不能兼得两项。`pairsNotAll` 给出三项目标两两可兼得却无法全得的例子。`finiteProgramme` 证明若从每个可达状态总能找到保留旧能力且多会一项的可达状态，任意有限清单可一并覆盖。它不输出实际训练路径。`generalPreparation` 还允许独立的通用方案，能否人人获得仍须另证。

## 初审记录与原模型

**研究内容与判定**　**不能推出**　若全部支配指一个人能够保有一套涵盖各项的调节能力，逐项可训练仍未排除后一次学习破坏前一次所得。

### 1. 原文与范围

[《论灵魂的激情》第一部](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Premi%C3%A8re_partie>) §§45–50，特别是 §50 末的 *toutes leurs passions*。对读[第二部 §148](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Seconde_partie>) 与[第三部 §§211–212](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Troisi%C3%A8me_partie>)。比较习惯训练、善用意志和临事补救。

### 2. 原文推断与重构

1. P1　§50 猎犬见鸟和听枪声后能学会改变两种自然反应。P2　作者认为有理性的人做得更好，推广到即使心灵最弱者也能在良好指导下获得全部支配。
2. R1　让步按逐项解释“更好”，每一项都可以学会。允许普通学习者两项都能保留，动物能学会两种反应。C　对每个学习者都有一种训练结果使所有相关能力都可用。
3. §§45–46 排除随时直接消灭强烈激情的粗读法。此处的一套能力允许在不同时间选用不同反应。

### 3. 检验与对照

起初谁也不会。犬能学会两种反应，普通人能保有两项调节能力。较弱者练习甲就能调节甲，练习乙就能调节乙，但换练乙会失去甲，反过来也一样。尝试两者兼练仍未保留两项。这些训练结果按取得的能力集合穷尽，允许重复训练，没有给花费时间设置上限。把“做得更好”具体化为每项训练人都只需一个时间单位，犬需两个。这是一个让人逐项占优的设定，仍未保证训练相容。

### 4. 证明与复验

[Training.lean](../LeanPhi/Descartes/Training.lean)　`individual` 对每类学习者给出单项见证。`interference` 保留犬和普通人确实兼得两项的正例。`combineIff` 与 `accumulation` 检验在两项范围下保留两者的条件。

本模块 4 条命名定理各附 `#print axioms`。登记时用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean` 和 `lake env leanchecker -v LeanPhi`。未检出公理依赖，定理与模块引用已核实。

### 5. 归因与边界

这是对训练论证的范围检验。若“更好”本身已要求人能兼得全部，或“支配”只要求应对每种情境时可分别再练，须撤回此反例。§211 提供临场办法，并未直接断言此人哪怕重练也保有先前全部能力。

### 6. 补充条件

H1　对同一人，任何两个分别可练成的目标，都有兼得两者的训练结果。这里只证明两项目标时的条件。三个以上目标不能把两两兼得直接推广为全部兼得。

[返回五项著作审查](../research/descartes-corpus.md) · AI 辅助校读及形式化，待其他研究者复核。
