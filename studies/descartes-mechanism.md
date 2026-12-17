# D08B　同样的指针运动能确定内部构造吗？

**研究内容与判定**　**尚未判定**　同一组现象可以确定共通性质而不确定具体构造。作者承认多种机制可能同效。能否由光等现象推出他在 §206 所需的普遍构造，尚待另证。

## 1. 原文与范围

[《哲学原理》III.43–47 拉丁文](<https://la.wikisource.org/wiki/Principia_philosophiae>) 对照[IV.203–207 法文](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_9/Texte_entier>)和[拉丁卷末](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_8/Texte_entier>)。§204 的钟表例、§205 的道德确定性和 §206 较一般的结论须分开。

## 2. 原文推断与重构

1. P1　§§203–204 可从看得见的部分设想微小部分，作者指出内部不同的表可以有一样的指针表现。P2　§205 以多种吻合说明实际可信性，§206 又谈更一般的构造及数学保证。
2. R1　只检验在所准许的机制范围内，根据一个成功候选能把什么性质转给实际对象。证据的概率高低不在此题内。
3. 对读 III.43–47。假设的生成史可以是假，若要断定某一现今结果不受初态影响，须指定允许哪些初态及所得结果。

## 3. 检验与对照

一号与二号表的内部安排不同，指针都依两个时刻而变。三号表始终指向一处。看到完整的两次读数，可以区分走动和停走，分不出究竟是哪一种内部安排。一般性在这里由逐一检查允许的方案获得。仅把一个性质称作一般并无此效力。

## 4. 证明与复验

[Mechanism.lean](../LeanPhi/Descartes/Mechanism.lean)　`transferIff` 双向刻画能由这些观察确定的性质。`sameDial` 排除具体构造的唯一性，`general` 给出有真有假的可确定性质。`robust` 另查对不同允许初态不变时的推理。

本模块 4 条命名定理各附 `#print axioms`。登记时用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean` 和 `lake env leanchecker -v LeanPhi`。未检出公理依赖，定理与模块引用已核实。

## 5. 归因与边界

这里没有把同样走动定义为相同构造，也未证明光学假说实际具备或缺少唯一性。§204 已明说多种表可以同效，不能把这个反例当作作者没有料到的错误。

[返回五项著作审查](../research/descartes-corpus.md) · AI 辅助校读及形式化，待独立复核。
