# D07A　会训练却不表意，能否断定毫无理性？

[八项复查与发表判断](../research/descartes-reassessment.md#d07a) · [独立 AI 审读](../reviews/descartes/otherbooks.md) · [本次 Lean 检验](../LeanPhi/Descartes/SpeechReply.lean)

## 结合答辩和书信的复查

**撤下作者缺口，程度模型改列读者追问。** [第六组答辩 AT VII 426](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/456>)用很强的证明措辞。[答莫尔 AT V 276](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_V.djvu/290>)及[次页](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_V.djvu/291>)却区分未能证成动物有思想和证成动物没有思想。两处的证明强度有张力，不能抹掉任一处。

`machineAlternative` 只排除从记录必得有思想。`twoReadings` 还要另给有思想的相容解释，才得到双向未决。`delayedSign` 在不分理性等级的两条历史中检验当下沉默。它不能推翻全程无表意能力的主张。若有思想必能表意，并已知确无这项能力，`noCapacity` 给出有效否定。

## 初审记录与原模型

**研究内容与判定**　**不能推出**　若按程度检验第五部分的比较理由，同种有高下、表意所需很少，仍不能保证最高者跨过门槛。把理性当成不可分的种差时，须另查这一前提。

### 1. 原文与范围

[《谈谈方法》第五部分](<https://fr.wikisource.org/wiki/Discours_de_la_m%C3%A9thode_%28%C3%A9d._Cousin%29/Cinqui%C3%A8me_partie>) 自动机两项检验之后，检索 *fort peu*、*point du tout*。前者只需很少，后者一点也没有。对读[第一部分](<https://fr.wikisource.org/wiki/Discours_de_la_m%C3%A9thode_%28%C3%A9d._Cousin%29/Premi%C3%A8re_partie>) 开头谈理性作为人的本性。

### 2. 原文推断与重构

1. P1　接受作者的观察报告。人可以用词或自创符号表达思想，动物即使能模仿声音也做不到。这里的言语包括非发声的有意符号，排除单纯的激情表现。
2. P2　同种动物训练表现有别。让步允许这反映相关能力的差别。P3　有不多的理性就足够表意。C　动物没有任何理性。
3. R1　将“很少”读作很低的正门槛，并把这些报告读作普遍的能力判断。没有从未观察到直接推出不可能。作者的比较还含有难以相信的措辞，以下只检验演绎保证。

### 3. 检验与对照

用三个正等级，能表达所需的最低等级记作 3。动物两例为 1、2，人两例都为 3，保留第一部分的人人理性均等。一个动物能发声却不能表意，一个人不能发声却能表意。所有动物在门槛以下并有高低，最低者仍大于零。编号只记相对位置，可把前三档放在任意窄的正区间内。将具有表意能力的群体代入，确有达到门槛的例子。

### 4. 证明与复验

[Speech.lean](../LeanPhi/Descartes/Speech.lean)　`belowThreshold` 验证两组及反例。`exclude` 检验补强条件。`thresholdIff` 在全体不能表意、达到门槛就能表意时给出等价。`reached` 确认过线条件有实际见证。

本模块 4 条命名定理各附 `#print axioms`。登记时用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean` 和 `lake env leanchecker -v LeanPhi`。未检出公理依赖，定理与模块引用已核实。

### 5. 归因与边界

作者还诉诸灵魂本性不同。允许动物和人的本性有别，同时允许有别的本性具有不同程度的同类能力，才有这个例子。若第一部分已经把理性定义成只有人类才有的不可分种差，这个推断不再靠程度比较。若只把比较当作或然证据，本例不评估其概率。

### 6. 补充条件

H1　只要这种动物中有一个具有正程度的理性，就至少有一个能达到表意所需的程度。无需假定每一个都过线。接受其余所列条件时，H1 与没有正程度等强，故须有独立依据。

[返回五项著作审查](../research/descartes-corpus.md) · AI 辅助校读及形式化，待其他研究者复核。
