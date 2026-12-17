# S01　“通过”在哪些对象上必须意味着“需要”？

[任务 #3](https://github.com/rravvenu-bot/Lean-PHI/issues/3) · [原读法](spinoza-e1p1.md) · [五条新定理](../LeanPhi/Spinoza/RestrictedThrough.lean) · [原典总览](../LIBRARY.md#spinoza-ethics)

**已机验证明与反模型，解释待复核。** 把 H1 限制到不同且有内在关系的对象对，概念优先依旧成立。这条规则严格弱于原规则。若本性上的先后另有含义，仍需说明它与概念依赖的关系。

## 原文与重构

**先撤去补充条件**　若“通过”不必然意味着“需要”，D3 和 D5 无法排除样态并不依赖实体的构想。即使承认这种依赖，仍可反转单独解释的本性先后。参看[原反例](../LeanPhi/Spinoza/E1P1.lean)的 `withoutNecessity` 和 `withoutPriorityBridge`。下面的 H1′ 是检验能怎样补足这一步。I.1 只在[总登记](../LIBRARY.md#findings)记一处。

核对[拉丁语维基文库《伦理学》第一部](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)的定义三至五、公理及命题一、二。定义三说实体概念 *non indiget* 他物概念，我译为“无须借助”。定义四转谈属性。定义五把 *in alio est* 和 *per quod etiam concipitur* 连写，我译为“在另一物中，也通过该物被构想”。命题一的证明只点名定义三、五。紧接的命题二另引定义三，讨论不同属性的实体。

取[原案例](../LeanPhi/Spinoza/E1P1.lean)的关系式读法，保留“在其中”“通过它构想”“需要它的概念”三个谓词。假设前两种关系在定义五中指向同一实体 s。下表固定一对实体 s 与其样态 m。

| 身份 | 条件 | 在证明中的作用 |
| --- | --- | --- |
| D3 局部重构 | s 无须借助任一他物的概念 | 因 m ≠ s，得到 ¬ needs s m |
| D5 局部重构 | m ≠ s，m 在 s 中，m 通过 s 被构想 | 备齐 H1′ 的三个条件 |
| H1′ 补充假设 | ∀ x y，x ≠ y → inheres x y → through x y → needs x y | 得到 needs m s，与上一方向的否定合成概念优先 |
| H2 补充假设 | 对任意对象，概念优先蕴含本性优先 | 仅在目标换为独立关系 prior 时调用 |

原 H1 删去 H1′ 中的 `inheres` 前件，适用范围更广。`restrictRule` 证明 H1 蕴含 H1′。`conceptFromRestricted` 用 D5 中的内在关系满足新增前件。`natureFromRestricted` 再应用一次 H2。原文没有把 H1′ 或 H2 单列为普遍规则。

## 区分情境

取恰好两个对象 s 和 m。二者都在 s 中，都能通过 s 或 m 被构想。只有构想 m 需要 s。令 s 在本性上先于 m，此外无别的先后关系。

| 对象对 x → y | x 在 y 中 | 通过 y 构想 x | x 需要 y | 结果 |
| --- | --- | --- | --- | --- |
| m → s | 是 | 是 | 是 | 两条规则均满足，P1 有实际前件 |
| s → m | 否 | 是 | 否 | H1 失败，H1′ 不适用 |

两条规则都排除自身对。`separation` 同时给出 H1′、旧 H1 的否定、实体、样态、H2 与本性优先版 P1。这里把“可以借助”理解得足够宽，才允许通过 m 理解 s 却不必借助 m。若读者认为这违反定义三的强读法，需把该限制另列为前提。

`reversedPriority` 则沿用原案例的另一模型，把本性优先反过来。即便 H1′ 和概念优先都成立，本性优先版 P1 也会失败。这个反例说明需要一些额外联系，尚不能断定 H2 是唯一选择。

## 复验与开放问题

Lean 4.33.1 下依次通过 `lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi`。本模块五条定理的公理依赖均为空。检验只涉及局部重构。若把 H1′ 再限于 y 是实体的情形，能否用一个非实体作 y 分开这两条规则？
