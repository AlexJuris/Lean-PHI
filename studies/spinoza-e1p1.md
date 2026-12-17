# 实体怎样“先于”样态？斯宾诺莎《伦理学》第一部命题一

构想某个样态离不开实体的概念，而构想实体却可以不借助这个样态的概念。能否由此断言**实体在本性上先于样态**？这个案例把推理拆成两步，分别检查“需要”和“在先”各自承担的工作。

[阅读 Lean 证明](../LeanPhi/Spinoza/E1P1.lean) · [第一部 36 个命题](spinoza-e1.md) · [下一节](spinoza-e1p02-08.md) · [返回首页](../README.md)

## 原文与自译

斯宾诺莎《伦理学》第一部《论神》，定义三、五及命题一。拉丁文可对照 [Gebhardt 编《Spinoza Opera》影印本，第 45 页](https://dcamp.uk/wp-content/uploads/2022/10/Spinoza-Ethics-Latin-Text-Gebhardt.pdf#page=3)和[第 47 页](https://dcamp.uk/wp-content/uploads/2022/10/Spinoza-Ethics-Latin-Text-Gebhardt.pdf#page=5)。下表摘录定义的关键词。

| 位置 | 拉丁文节选 | 本文释义 |
| --- | --- | --- |
| D3 · 定义三 | *in se est, & per se concipitur* | 实体在自身中，通过自身被构想。形成它的概念无须另一事物的概念。 |
| D5 · 定义五 | *in alio est, per quod etiam concipitur* | 样态是实体所呈现的某种状态。它在另一事物中，也通过该事物被构想。 |

[命题一及证明，拉丁语维基文库，Propositio I](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)

> Substantia prior est natura suis affectionibus.
>
> patet ex Definitione 3 et 5

自译为“实体在本性上先于它自己的样态。由定义三和五可见。”这里的“先”没有赋予时间含义。

## 从句子到关系

在同一个论域中取实体候选对象 `s` 和样态候选对象 `m`。`inheres x y` 表示 x 在 y 中，`through x y` 表示 x 通过 y 被构想，`needs x y` 表示形成 x 的概念需要 y 的概念。把后两者分开，这样就能检验是否需要从前者推出后者。

| 代码 | 本文选取的条件 |
| --- | --- |
| `Substance r s` | D3 取为 `inheres s s ∧ through s s ∧ ∀ x, x ≠ s → ¬ needs s x`。 |
| `AffectionOf r m s` | D5 中的“另一事物”取为命题所指的 s，得到 `m ≠ s ∧ inheres m s ∧ through m s`。 |
| `P1 r prior` | 对任意 s、m，若 s 是实体，m 是它的样态，则 `prior s m`。用参数保留“先于”的解释空间。 |

这里仅抽取 D3、D5 与本命题有关的条件。尤其是，把“另一事物”与特定实体 s 对应起来属于解释选择。我们没有重构全书的实体论。

## 两步推导

1. **H1 · 如何理解“通过”**。假设对不同的 x、y，`through x y → needs x y`。由 D5 和 H1 得到 `needs m s`。由 D3 和 `m ≠ s` 得到 `¬ needs s m`。二者合起来就是 `ConceptPrior r s m`。若将“在先”解释为这种单向概念依赖，`conceptualPriority` 已给出证明。
2. **H2 · 如何从概念过渡到本性**。若将本性上的优先另记作独立关系 `prior`，可加一条一般规则 `∀ x y, ConceptPrior r x y → prior x y`。此时 `naturalPriority` 证明了相应版本的 P1。

H1 和 H2 都是本案例提出的充分条件。原文的证明只点名了两条定义。这里没有认定斯宾诺莎默许这两条一般规则，也没有证明它们是最弱条件。观察证明还能发现，D3 中实际用到的是不依赖他物的条件，D5 中用到的是对象相异和通过他物被构想。

## 让两个读法分别接受反例检验

`witnesses` 给出两个不同的对象 s 和 m。两个对象都在 s 中，也都通过 s 被构想。三个模型中 s 均满足 D3，m 均满足针对 s 的 D5，因而都存在可代入 P1 前件的实例。下表的箭头按列名读，例如“需要”列的 m → s 表示构想 m 需要 s。

| Lean 定理 | 需要 | 本性上先于 | H1 | H2 | 概念优先版 P1 | 本性优先版 P1 |
| --- | --- | --- | --- | --- | --- | --- |
| `model` | m → s | s → m | 成立 | 成立 | 成立 | 成立 |
| `withoutNecessity` | 无 | 无 | 失败 | 成立 | 失败 | 失败 |
| `withoutPriorityBridge` | m → s | m → s | 成立 | 失败 | 成立 | 失败 |

第二行没有单向概念依赖，故 H2 的前件始终不成立。第三行保留第一行的全部概念关系，只反转本性上的优先关系。两行分别展示了在此形式化中删去一条规则后，保留的条件允许怎样的反例。它们没有裁定哪种读法更接近原意，也没有反驳《伦理学》整体。

## 复验与延伸

在仓库根目录运行下列命令。应看到上述六个定理各自的公理依赖报告。

```sh
lake env lean LeanPhi/Spinoza/E1P1.lean
```

一个后续问题是，若把 H1 缩小到 x 确实在 y 中的情形，命题一的证明还能成立吗？可以另写一条定理，再找一个满足缩小版 H1 却违反原版 H1 的模型，检验两种假设是否有实质差别。
