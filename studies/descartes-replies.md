# D10　把可疑意见暂当假，是否要相信其反面？

**研究内容与判定**　**作者已反驳**　对寻找确定依据这项用途，暂时不用可疑意见和不用已知假的意见相容。由此断言其反面或断言日后一直不可知，都超出作者的方法。

## 1. 原文与范围

[第七组第一问及作者批注，AT VII 454–465、481](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_7/Texte_entier>)，尤其[460 页](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/490>)和[461 页](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/491>)，*pro falsis*。再看[第一沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_I>) §§2、11–12。苹果篮例在 AT VII 481。

## 2. 原文推断与重构

1. 布尔丹追问把可疑视作假究竟有何效力。不能把他代述的答复直接记作笛卡尔的正面主张。
2. 作者的批注区分此刻与后来、暂不采纳与确信相反。全部苹果先取出，然后逐个复查，只放回确认完好的。
3. 重构中只跟踪旧意见的恢复。另行假设复查可靠，才可以从已复查推出所恢复的内容都真。

## 3. 检验与对照

旧篮里放一真一假。开始时都不作依据，后来只确认真者。真者一度未被使用，真值没有变。若把一时拒用变成永久排除，该真者就无法恢复。

## 4. 证明与复验

[Reply.lean](../LeanPhi/Descartes/Reply.lean)　`basket` 同时给出拒用、真值与恢复情形。`later` 单查时间范围。`sound` 明列恢复步骤对可靠性的依赖。

本模块 3 条命名定理各附 `#print axioms`。登记时用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean` 和 `lake env leanchecker -v LeanPhi`。未检出公理依赖，定理与模块引用已核实。

## 5. 归因与边界

苹果篮答复能排除一项误解，未必说明复查根据本身何以可信。此事回到 [D05A](descartes-attention.md) 的当下注意与回忆保证。

[返回五项著作审查](../research/descartes-corpus.md) · AI 辅助校读及形式化，待独立复核。
