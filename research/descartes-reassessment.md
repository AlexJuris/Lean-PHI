# 从保存我到保存者自存，推理跨了几步？

[笛卡尔专题](descartes.md) · [全书初审](descartes-corpus.md) · [六篇逐段表](meditations.md) · [原登记版本](https://github.com/rravvenu-bot/Lean-PHI/blob/9f973c420da503e011e734a118ab9b06e8470e31/research/findings.json)

**八处初判中，三处可以写成有明确前提的局部结论。** 最有文本根据的是 D03C。公理 IX 比较一个实体与其属性，命题三末段却改变了属性的接受者。D03A 和 D03B 说明为什么“追问终止”“直接保存者自存”和“直接保存者能把完善给自己”需要分开证明。三处都不足以断言笛卡尔的上帝存在证明已被推翻。

另外五项中，D08A、D09A 可写成两种形式解释的比较，D01A、D06B、D07A 仅保留为对初判的更正或待决的释义问题。**这次没有一项可无条件发表为作者已犯的逻辑错误。** 文中的“可发表”限于下面给出的命题、证据与保留意见，未作优先权检索，也未经过人类同行评审。

| 专题与审读对象 | 本次处理 | 使判定改变的原文依据 | 复查模型 |
| --- | --- | --- | --- |
| [D01A 梦醒](#d01a) | 撤下强命题归因 | 对霍布斯首条和末条的答复 | [怀疑、接续与保证](../LeanPhi/Descartes/DreamReply.lean) |
| [D03A 追问终止](#d03a) | 保留局部缺口 | 第五答辩援引从属存在因原则 | [必要依赖和有根性](../LeanPhi/Descartes/DependenceReply.lean) |
| [D03B 保存者自存](#d03b) | 保留局部缺口 | 第一、第四答辩及布尔曼谈话中完整原因的范围 | [创造力与自存](../LeanPhi/Descartes/CreationReply.lean) |
| [D03C 保存者自赋](#d03c) | 保留局部缺口，优先写入正文 | 第二答辩公理 VII–IX、布尔曼谈话和答阿尔诺信 | [受者与单项完善](../LeanPhi/Descartes/EndowmentReply.lean) |
| [D06B 不可分性](#d06b) | 撤下，绝对单纯性未决 | 《提要》、第五答辩、不同法译与《激情》 | [对象与描述](../LeanPhi/Descartes/DivisionReply.lean) |
| [D07A 动物语言](#d07a) | 撤下程度读法归因 | 第六答辩和致莫尔信所用的证明强度有差异 | [沉默和表意能力](../LeanPhi/Descartes/SpeechReply.lean) |
| [D08A 碰撞规则](#d08a) | 撤下改名反例，保留比较 | 法文增释和致克莱尔瑟利耶信均明说各半 | [效果交换与唯一性](../LeanPhi/Descartes/CollisionReply.lean) |
| [D09A 激情训练](#d09a) | 撤下相容性归因，保留比较 | 致伊丽莎白信允许通用准备 | [兼得和通用准备](../LeanPhi/Descartes/PracticeReply.lean) |

## 可用于论文正文的三项结论

把“我”记为甲，当前保存者记为乙。S(x) 表示维持 x 的存在，A(x,p) 表示把完善 p 给予 x。两项任务的括号中都是接受者。除非另说，执行者始终是乙。AT 指 Adam 与 Tannery 编《笛卡尔全集》。原文的中文表述均为释义。

<a id="d03c"></a>

### D03C　保存甲和赋予乙，比较的是谁？

[第二答辩公理 VII–IX，AT VII 166](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/196>)先把意志的作用限于已明知且力所能及的完善，再允许从较难的任务转到较易的任务，最后比较实体与其属性。[命题三末段，AT VII 168–169](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/198>)把拥有的能力从 S(甲) 推到 A(乙,p)。这一步与开头反设我能保存我，因而能把某项完善给我自己，结构不同。

**可发表的结论。** 若 IX 只比较同一受者的实体与单项属性，VIII 和 IX 可以从 S(甲) 推到 A(甲,p)，却不能单独推出 A(乙,p)。即便乙已认识每一项相关的善，且对能力所及的项目确实完成自赋，仍然如此。

| 乙所面对的任务 | 受者甲 | 受者乙 |
| --- | ---: | ---: |
| 保存实体 | 2 | 4 |
| 赋予第一项善 | 1 | 1 |
| 赋予第二项善 | 1 | 3 |

数字只表示一种可行的难度次序。令乙能完成不超过 2 的任务。逐列看，每项属性都比本列的实体容易。乙既能保存甲，又能给乙第一项，且已经有了它。第二项不能给乙，VII 的能力条件在这一项没有满足。由保存能力到自赋能力这一步缺少比较，无须假定意志拒绝了已知且力所能及的善。Lean 的 `distinctRecipients` 用比较关系和能力表直接表达此情境。

[布尔曼谈话 AT V 154–155](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_V.djvu/168>)明确限制在同一实体，并区分单项和集合。这是窄读的旁证。命题三实际引用 IX 又给宽读留下理由。[1648 年 6 月 4 日答阿尔诺 AT V 193](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_V.djvu/207>)及[次页](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_V.djvu/208>)把特定原因与首因分开，只须自保难于给予某些欠缺的完善就可反驳“我能自保”。这还没有说明为何乙可以逐项给予乙所缺的一切。

**反面检验。** 若对每个所需项目另有 A(乙,p) 易于 S(甲) 的比较，`afterTransfer` 可接上 VII。若另知乙能保存乙，也可改用 `sameRecipient`。两条路都能排除反例。没有从“以卓越方式包含知觉”直接形式化出“亲知自身所缺”，本处让步接受相关认识。[原模型与修订](../studies/descartes-perfections.md) · [审读](../reviews/descartes/causes.md)

<a id="d03a"></a>

### D03A　当下逐层从属是否保证存在第一因？

[《第三沉思》§§31–35](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>)明确否定此处能无穷后退，特别举出追问的是当下保存者。[伽森狄 AT VII 302–303](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/333>)和[第五组答辩 AT VII 370](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/400>)区分使之生成的父祖和使之存在的从属原因。双方对后一类系列不能无穷后退有共同的承诺。

**可发表的结论。** 同时起作用、下因无上因就不能活动、每层均保有相关观念且实在性不降，这些局部条件合起来仍不蕴涵沿链可达一个无上因的点。终止断言本身是明说的，不能算作漏写的前提。

令第 n 层需要第 n+1 层。允许活动的层恰为从 k 起的所有自然数。k 取零时大家同时活动。令 k 取 n+1，则上层能独自继续，下层已停。k 选择一组可能的活动状态，时间没有流逝。无论走多少步，下一层都存在且无回路。新版 `ungrounded` 去掉了旧例另置的自存者。`grounded` 另在可及性和每点可分类的条件下推出有限步可达根。可及性是排除无穷倒退的一种强重构。这里没有证明其必要性，也没有把共同活动当作授予存在的完整语义。[原模型与修订](../studies/descartes-conservation.md) · [审读](../reviews/descartes/causes.md)

<a id="d03b"></a>

### D03B　追问可以终止，是否第一步就必须停止？

[第一答辩 AT VII 111](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/141>)明确另加一步。能维持身外事物的原因更能凭自己的力量维持自身。因此连第二个原因也不必再问。这里比较的是 S(甲) 与 S(乙)。

**可发表的结论。** 仅有从难到易的能力规则和保存实体更难于赋予其属性的比较，推不出保存者有自保能力。令甲依赖乙，乙依赖丙，丙自存。乙的能力恰能保存甲，保存乙又更难。该例已有终点，在第一步却不能停。所缺的是这两个任务之间的根据。就一般能力而言，特定难度次序须在所用模型内辩护，不能把它写成笛卡尔从未提及的普遍公理。

**另一条有效路线。** [布尔曼谈话 AT V 156](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_V.djvu/170>)把完整存在因与工匠式协助分开。若保存一物即具有从无创造该物的能力，这种能力唯神所有，神又无须外因，`byCreation` 即推出完整保存者自存。此时 `intermediary` 不满足专属创造权，`completeCause` 中的中介只协助甲。[第四答辩](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_quatri%C3%A8mes_objections>)也不要求神执行一次制造自己的动作。不能用中介例反驳这条较强的论证。[原模型与修订](../studies/descartes-keeper.md) · [审读](../reviews/descartes/causes.md)

**三项的关系。** 有终点不保证第一步就到终点。反过来，若乙已能自保，IX 的同一受者读法就够用了。即使尚未证明自保，跨受者的逐项比较也可能直接成立。不能把三个局部结果相加，声称有三条独立的上帝不存在证明。

## 可以报告模型差异，暂不归为作者漏洞

<a id="d08a"></a>

### D08A　效果对称还需要什么？

[《哲学原理》拉丁文 II.51](<https://la.wikisource.org/wiki/Principia_philosophiae>)给出反弹三、传出一。[法文 II.51，AT IX-2 92](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_9/Texte_entier>)和[1645 年 2 月 17 日致克莱尔瑟利耶，AT IV 185–187](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_4/Texte_entier>)明说两种效果各半。单纯交换两球名字没有触及这种比较。

从四级中保留两级。余量的传出份 p 与反弹份 r 合为两级。若准许 (p,r) 就准许 (r,p)，且同一初态分配唯一，则 p 和 r 必相同。`division` 对任意整数细分证明原数值。若只让所有最优分配作为一个集合保持交换对称，结果未必唯一。`symmetricMinima` 中两端同价，混合代价随份额线性相加，半级和一级半交换前后都达到最小值。**这个线性公式由研究者给出。** 书信没有指定混合的代价函数，不能说试验反驳了书信里的最少改变原则。[原模型与修订](../studies/descartes-impact.md) · [审读](../reviews/descartes/otherbooks.md)

<a id="d09a"></a>

### D09A　分开能练成，能否一起保持？

[《激情》§§45–50](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Premi%C3%A8re_partie>)用猎犬训练来说明人的调节潜力。[§211](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Troisi%C3%A8me_partie>)给出临场办法，[1646 年 5 月答伊丽莎白，AT IV，信 CDXXXII](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_4/Texte_entier>)还设想无须逐事预见的一般准备。保有判断自由可与身体仍受扰动并存。

`repeatedPractice` 允许练习任意有限次。若新所得覆盖旧所得，单项总能重练，仍不能兼得。`pairsNotAll` 进一步给出三个方案，每个仅漏一种情境。任意两种都有共同方案，三种合起来没有。`finiteProgramme` 反向证明，若总有可达状态能增添一项且保有旧能力，任意有限清单可共同覆盖。`generalPreparation` 则显示一个足够的通用方案也可奏效。最弱者能否获得这种准备还需理由，逐项失败没有否定这条路径。[原模型与修订](../studies/descartes-training.md) · [审读](../reviews/descartes/otherbooks.md)

## 应在论文中撤回的三种归因

<a id="d01a"></a>

### D01A　从相似梦例推出永无可靠标志

[答霍布斯首条及末条](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/Troisi%C3%A8mes_objections%2C_faites_par_M._Hobbes%2C_et_r%C3%A9ponses>)分别限定怀疑理由的用途和辨梦的保证。旧模型中的量词区别成立，过去存在一对线索相同的梦与醒不能排除今日的单向可靠标志。但只要尚有一个梦的可能未被排除，就足以暂缓同意。`apparentOverlap` 区分自觉与真实接续，`warrantContrast` 区分判准事实上可靠与主体知道它可靠。判准失效的设想只用于考察尚未取得保证的阶段。保留 §5 的强措辞，不据此认定作者主张从相似例作严格全称演绎。[原模型与修订](../studies/descartes-waking-signs.md) · [审读](../reviews/descartes/epistemic.md)

<a id="d06b"></a>

### D06B　仅凭主体统一断言绝无内部构成

[《第六沉思》§19](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>)还有对自身整全性的正面理解。[第五答辩 AT VII 390](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/420>)拒绝把所理解的物体部分移入心灵。`descriptions` 表明按两种描述给出相反报告仍可指向同一对象。若判准确实是对象的同一性质，`distinctReferents` 可判异。若分半要求广延，`noSpatialHalf` 可排除无广延者的这种分法。旧例另放置一个不可见的非空间构成，未说明它符合作者对整全的理解。绝对单纯性的依据仍可讨论。[原模型与修订](../studies/descartes-parts.md) · [审读及法译异文](../reviews/descartes/epistemic.md)

<a id="d07a"></a>

### D07A　仅从训练程度推到动物全无理性

[《谈谈方法》第五部分](<https://fr.wikisource.org/wiki/Discours_de_la_m%C3%A9thode_%28%C3%A9d._Cousin%29/Cinqui%C3%A8me_partie>)有强结论，也有比较可信度的措辞。[第六答辩 AT VII 426](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/456>)自称已证明动物全无思想。[1649 年答莫尔 AT V 276–277](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_V.djvu/290>)却拒绝从不能证明有思想跳到能证明没有。不能把 *raison* 与 *cogitatio* 的范围预先等同，也不能择一抹掉另一处。

`machineAlternative` 只说明机械解释可与记录相容时，记录没有蕴涵有思想。要说两边都不能证明，还须另给沉默而有思想的解释。`delayedSign` 给的是暂时沉默的情境。若有思想必能表意且确无这种能力，`noCapacity` 即能推出没有思想。旧模型把理性分成若干正等级，欠缺这种取值符合种差读法的证据。[原模型与修订](../studies/descartes-speech.md) · [审读](../reviews/descartes/otherbooks.md)

<a id="record"></a>

## 复查记录与可重复性

2026 年 12 月 17 日。三位未参与旧稿的 AI 审读者分组工作，各自先从原典记录初判，再打开旧稿、模型和登记，最后核对新模型。分工时已知题号和论题，项目指南也含示例。审读者使用同类模型，可能共有解释偏差。三份审读记录分别覆盖[梦醒与可分性](../reviews/descartes/epistemic.md)、[保存论证](../reviews/descartes/causes.md)和[其余三书](../reviews/descartes/otherbooks.md)。正文按各处原文和可执行检验裁定，没有按投票表决。

| 计数范围 | 原登记 | 复查后 | 变动 |
| --- | ---: | ---: | ---: |
| 笛卡尔名下的限定缺口 | 8 | 3 | −5 |
| 计入发现的代表反例 | 8 | 3 | −5 |
| 指定解释下的隐含条件 | 6 | 2 | −4 |

三项有重叠。D03A、D03C 换用新代表定理，D03B 沿用原代表定理。其余五个原模型仍可运行。撤回归因的理由与初审判定一并留在各专题。三项限定缺口分别只查当下从属条件、难易理由和同一受者读法。两条隐含条件均以只靠难易规则为限。

八个新模块不导入旧模块，共增加 39 条命名定理。旧八个专题有 53 条，加上本轮为 92 条，分属八题。全体 24 个笛卡尔专题合计 179 条。Lean 4.33.1 下依次运行构建、零公理审计和内核重放，并检查目录中的声明属于相应模块。上述数字不表示有同样多处错误。

```sh
python scripts/phi.py progress --author 笛卡尔 --audit
python scripts/phi.py check
python -m unittest discover -s tests -v
python scripts/phi.py verify
```

本轮完成八项独立 AI 审读和重检。目录的 `reviewed` 留给其他研究者按项目要求另行复核，未以本轮 AI 审读代签。当前笛卡尔专题中待校读 0、待形式化 0、待独立复核 24、已签署复核 0。仍须核查的核心问题是公理 IV 中形式地或卓越地包含结果的实在性，能否保证原因也有同样的知觉并明知自身欠缺。
