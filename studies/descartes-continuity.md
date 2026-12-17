# D06A　清醒的标志从哪里来？

**研究内容与判定**　第一沉思 §5 质疑眼前线索。第六沉思 §24 增加经历同整段生活的真实连续性。若真能识别这种连续性，给定梦不具备它，**可推出**这一次清醒。只有“自以为连贯”的报告还不够。

## 1. 原文与范围

[第一沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_I>) §5，AT VII 19。[第六沉思](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) §§7、24，AT VII 77、89–90。段号按 Adam 与 Tannery 拉丁文本。末段的 *absque ullâ interruptione* 说的是无间断。原例为来去无踪的人影。

## 2. 原文推断

1. 早先从眼前所见，不能保证这次没有做梦。[D01A](descartes-waking-signs.md) 已区分每次都能判定与至少一次可以判定。
2. §24 明说梦不能经记忆同其余全部生活相接。现在若知道事件的来处、地点、时间而且确实接上了，就可以认出这一次是清醒经历。
3. 随后关于所见是否真实的进一步判断还要综合感官、记忆和知性并诉诸神不欺骗。这里没有把这两个目标混为一谈。

## 3. 从文字到符号

| 编号 | 身份 | 所查条件 | Lean 表示 |
| --- | --- | --- | --- |
| P1 | 原文 | 连上整段生活的事件必在清醒中 | linked → awake |
| P2 | 对这次条件的解释 | 凡有这组记录的候选都保持真实连续性 | Supported … linked |
| C | 作者判断 | 凭这组记录能确认此次清醒 | Supported … awake |

## 4. 检验与对照

三次经历中，甲是有连续记录的清醒，乙是记录不足的清醒，丙是梦。三者眼前线索相同。若可取得真实的连续性标志，甲有而乙丙无。此时能认出甲，仍不能只凭缺少标志把乙当成梦。再把标志改成当事人报告，让丙也感觉前后相接。梦实际没有接到整段生活，即使 P1 仍真，甲的报告也不再足以区分甲丙。

## 5. 证明与复验

[Continuity.lean](../LeanPhi/Descartes/Continuity.lean)　复用 Dream 与 WakingSigns 中的同线索检验。`wakingFromLink` 证明一般的充分条件。`trueLink` 在同一批候选中比较旧线索和新标志。`seemingLink` 只改记录，保留梦与清醒事实。

本模块 3 条命名定理均附 `#print axioms`。使用 Lean 4.33.1 依次通过 `lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`，并核对目录引用。审计未发现公理依赖。

## 6. 归因与边界

补读[第三组反驳与答辩第十六问](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/Troisi%C3%A8mes_objections%2C_faites_par_M._Hobbes%2C_et_r%C3%A9ponses>)。作者允许无神论者凭以往行动的记忆认出自己醒着，同时把知道这条标志足以保证不误与神不欺骗联系起来。这里的 `Supported` 查同样证据下是否还有睡梦的可能。它没有再给主体一个关于证据可靠性的判断。若要检验后一层，必须明确主体知道哪些候选已被排除。

把候选切换到同一套新证据，与把同一套证据同时判定为可分和不可分有别。报告对照撤去了真实连续性可识别这一条件，不计作者缺口。下一问是 §24 的各项检查若共用一段错误记忆，是否还足以排除错误。

[回到六篇逐段审查](../research/meditations.md) · AI 辅助校读与形式化，待独立复核。
