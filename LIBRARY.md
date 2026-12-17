# 哲学原典研究总览

[首页](README.md) · [AI 研究指南](research/README.md) · [跨体系对读](#routes) · [离线检索页](site/index.html)（下载后用浏览器打开）

收录 **11 个体系、100 个选读单元**。每个单元追踪一个问题，同一部书可有多条记录。星级沿用项目选题表，表示形式化难度与研究潜力的初步判断。

**待校读** 92 · **待形式化** 1 · **待独立复核** 7 · **已复核** 0

进度仅指下列问题。有 Lean 证据的单元仍需核对解释。全库构建结果另见 [CI](https://github.com/rravvenu-bot/Lean-PHI/actions/workflows/lean.yml)。原文列可能链接译本，版本以各条注明为准。

| 哲学体系 | 所选原典与对读篇目 | 形式化难度 | 研究潜力 | 单元 | 有 Lean 证据 |
| --- | --- | --- | --- | ---: | ---: |
| [斯宾诺莎](#spinoza) | [《伦理学》](#spinoza-ethics)、[《知性改进论》](#spinoza-intellect)、[《神学政治论》](#spinoza-theology)、[《政治论》](#spinoza-politics) | ★★ | ★★★★★ | 11 | 3 |
| [墨家](#mozi) | [《小取》](#mozi-xiaoqu)、[《大取》](#mozi-daqu)、[《墨经》](#mozi-jing-shang)、[《兼爱上》](#mozi-jianai)、[《非攻上》](#mozi-feigong)、[《非命上》](#mozi-feiming) | ★★★ | ★★★★★ | 11 | 2 |
| [名家](#names) | [《公孙龙子》](#names-white-horse)、[《尹文子》](#names-yinwen)、[《邓析子》](#names-dengxi)、[《庄子》](#names-huishi) | ★★ | ★★★★ | 9 | 1 |
| [笛卡尔](#descartes) | [《第一哲学沉思集》](#descartes-meditations-1)、[《谈谈方法》](#descartes-method)、[《哲学原理》](#descartes-principles)、[《论灵魂的激情》](#descartes-passions) | ★★★ | ★★★★★ | 9 | 0 |
| [亚里士多德](#aristotle) | [《工具论》](#aristotle-categories)、[《形而上学》](#aristotle-metaphysics)、[《尼各马可伦理学》](#aristotle-ethics) | ★★ | ★★★★ | 8 | 1 |
| [康德](#kant) | [《道德形而上学奠基》](#kant-groundwork)、[《实践理性批判》](#kant-practical-reason)、[《道德形而上学》](#kant-morals)、[《纯粹理性批判》](#kant-pure-reason)、[《未来形而上学导论》](#kant-prolegomena)、[《判断力批判》](#kant-judgment)、[《答复这个问题：什么是启蒙？》](#kant-enlightenment)、[《论永久和平》](#kant-peace) | ★★★★ | ★★★★★ | 9 | 0 |
| [休谟](#hume) | [《人性论》](#hume-impressions)、[《人类理解研究》](#hume-induction)、[《道德原则研究》](#hume-justice)、[《自然宗教对话录》](#hume-dialogues) | ★★★★ | ★★★★★ | 8 | 0 |
| [佛教中观学派](#madhyamaka) | [《中论》](#madhyamaka-conditions)、[《十二门论》](#madhyamaka-twelve-gates)、[《百论》](#madhyamaka-hundred) | ★★★★★ | ★★★★★ | 7 | 0 |
| [道家](#daoism) | [《道德经》](#daoism-laozi-2)、[《庄子》](#daoism-qiwulun)、[《老子（帛书乙本）》](#daoism-silk-b)、[《列子》](#daoism-liezi)、[《淮南子》](#daoism-huainanzi) | ★★★★★ | ★★★★★ | 9 | 0 |
| [黑格尔](#hegel) | [《逻辑学》](#hegel-logic-being)、[《哲学全书》](#hegel-encyclopedia)、[《精神现象学》](#hegel-phenomenology)、[《法哲学原理》](#hegel-right)、[《谁在抽象地思维？》](#hegel-abstraction)、[《哲学史讲演录》](#hegel-history-philosophy)、[《美学讲演录》](#hegel-aesthetics) | ★★★★★ | ★★★★★ | 9 | 0 |
| [马克思主义哲学](#marx) | [《资本论》](#marx-capital-i)、[《1844年经济学哲学手稿》](#marx-manuscripts)、[《关于费尔巴哈的提纲》](#marx-feuerbach)、[《德意志意识形态》](#marx-german-ideology)、[《共产党宣言》](#marx-manifesto)、[《〈政治经济学批判〉序言》](#marx-preface)、[《哥达纲领批判》](#marx-gotha)、[《反杜林论》](#marx-anti-duhring) | ★★★★★ | ★★★★★ | 10 | 0 |

<a id="routes"></a>

## 跨体系对读

这些路线提供共同的检验情境。先各自重构，再讨论概念能否对齐。

### 一个例子够不够？

[墨子·经上](#mozi-jing-shang) → [工具论·前分析篇](#aristotle-prior) → [墨子·小取（第三人）](#mozi-xiaoqu-coverage) → [关于费尔巴哈的提纲](#marx-feuerbach)

先让某类没有实例，再加入一人，最后加入第三人。分别记录全称命题、存在命题与共同见证。跨篇只对齐量词结构。

### 两个名称何时能互换？

[公孙龙子·白马论](#names-white-horse) → [墨子·小取](#mozi-xiaoqu) → [百论·破一品](#madhyamaka-hundred) → [逻辑学·本质论](#hegel-logic-essence)

先给定一组对象和可观察性质，再允许逐个对象测试。区分一次答案相同、外延相同与数目同一。

### 能分开想，就能分开存在吗？

[伦理学·第一部](#spinoza-ethics) → [第一哲学沉思集·第六沉思](#descartes-meditations-6) → [中论·观燃可燃品](#madhyamaka-fire) → [公孙龙子·坚白论](#names-jianbai)

让两项性质可被分别把握，却总是共同实例化。每篇分别说明从认识关系过渡到存在关系还需哪条规则。

### 因、理由与预测

[墨子·经下](#mozi-jing-xia) → [工具论·后分析篇](#aristotle-posterior) → [人性论·第一卷·必然联系](#hume-causation) → [中论·观因缘品](#madhyamaka-conditions)

固定两件事的同现记录，再改变解释方向或观察者的推断。比较可观察证据、致因与说明，暂不把各篇的“因”视为同义。

### 承诺如何约束行动？

[人性论·第三卷·道德区分](#hume-ought) → [道德形而上学奠基](#kant-groundwork) → [法哲学原理](#hegel-right) → [墨子·兼爱上](#mozi-jianai)

同一次还书承诺，分别改变听者是否信任、双方是否同意与违约后果。逐篇写清哪些事实足以产生怎样的义务。

### 总量不变，结论会变吗？

[庄子·齐物论](#daoism-qiwulun) → [资本论·第二卷](#marx-capital-ii) → [哥达纲领批判](#marx-gotha) → [墨子·大取](#mozi-daqu)

总量固定，依次改变分配时点、部类比例、家庭人数与备选行动。分别检查偏好、实物可行性、份额和比较基准。

### “有”和“无”可以怎样比较？

[道德经·第十一章](#daoism-laozi-11) → [中论·观四谛品](#madhyamaka-truths) → [逻辑学·存在论](#hegel-logic-being)

对一只空器分别询问是否留有空间、是否依条件成立、是否已经有具体规定。先判断例子能否用于该篇，再决定哪些谓词可以对齐。

<a id="spinoza"></a>

## 斯宾诺莎

追踪从定义到命题的每一步，区分概念依赖、因果关系与本性上的优先。

[书目数据](catalog/spinoza.json) · [回到总览](#哲学原典研究总览)

<a id="spinoza-ethics"></a>

### S01 《伦理学·第一部》

`spinoza-ethics` · 核心 · **待独立复核** · [#3](https://github.com/rravvenu-bot/Lean-PHI/issues/3)

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 论神，定义 3、5 与命题 1 的证明

**从“借某物构想”推到“必须借它构想”，这条规则需要覆盖一切相异对象，还是只需覆盖前者在后者之中的情况？**

保留实体和它的样态，再让实体也能借样态构想，却不在样态之中也不依赖它，比较两条规则。

关键词　实体、样态、概念依赖、本性在先

**当前读法下的结果**　只要求在另一物中且通过该物被构想时发生概念依赖，已经足够。二元模型分开新旧规则。本性优先另需桥接条件。

[研读笔记](studies/spinoza-s01.md) · [restrictRule / conceptFromRestricted / natureFromRestricted / separation / reversedPriority](LeanPhi/Spinoza/RestrictedThrough.lean)

<a id="spinoza-ethics-i2"></a>

### S02 《伦理学·第一部（属性和共同内容）》

`spinoza-ethics-i2` · 核心 · **待独立复核** · [#4](https://github.com/rravvenu-bot/Lean-PHI/issues/4)

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 命题 2 及证明，对照定义 3、4

**两个实体的属性不同，能否保证没有共同的概念内容？命题二的证明明确引用了哪条定义？**

令两份属性表各有一个不同项，再加入一项共同属性。另试属性完全不交却有共同概念内容的情形。

关键词　属性、共同内容、实体、引证

**当前读法下的结果**　证明明引定义三。不同的属性表仍可部分重合。即使属性完全不交，也要限制共同内容的来源才能得到较宽的结论。

[研读笔记](studies/spinoza-e1p02-08.md) · [p02](LeanPhi/Spinoza/E1P02_08.lean) · [disjointButCommon / differentYetShare](LeanPhi/Spinoza/E1Tests.lean)

<a id="spinoza-ethics-2"></a>

### 《伦理学·第二部》

`spinoza-ethics-2` · 核心 · **待校读**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_secunda_-_De_natura_et_origine_mentis>) · 论心灵的性质和起源，命题 7、证明与附释，回看第一部公理 4

**观念与事物的次序相同，要求对应关系双向保持依赖，还是只要求每条因果联系都有观念上的对应？**

给三件事物和三个一一对应的观念，令事物甲只引起乙，在观念侧另加一条丙到乙的依赖。

关键词　观念、因果、次序、对应

<a id="spinoza-ethics-3"></a>

### 《伦理学·第三部》

`spinoza-ethics-3` · 核心 · **待校读**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_tertia_-_De_origine_et_natura_affectuum>) · 论情感的起源和性质，命题 4–7，尤其是命题 6 的证明

**排除事物自身的毁灭原因，是否已经足以推出它会积极努力维持自身？**

设某物只能被外力摧毁，却没有任何抵抗外力的行为。分别用被动延续和主动抵抗解释自存努力，再核对命题 6 引用的第一部条件。

关键词　自存努力、外因、能力、本质

<a id="spinoza-ethics-4"></a>

### 《伦理学·第四部》

`spinoza-ethics-4` · 核心 · **待校读**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_quarta_-_De_servitute_humana_seu_de_affectuum_viribus>) · 论人的奴役或情感的力量，命题 7 及其推论

**出现更强且相反的情感是压制原情感的必要条件，还是也足以保证压制成功？**

设两种相反情感强度为 2 和 3，两者暂时并存且弱者未受压制，逐一检查两个方向的蕴含。

关键词　情感、压制、必要条件、充分条件

<a id="spinoza-ethics-5"></a>

### 《伦理学·第五部》

`spinoza-ethics-5` · 核心 · **待校读**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_quinta_-_De_potentia_intellectus_seu_de_libertate_humana>) · 论理智的力量或人的自由，命题 42 及证明

**从享有至福推出能节制欲望，能否进一步推出每次都实际节制了欲望？**

同一人有两种可行行动，一种节制，一种放纵。比较“有能力选择前者”与“现实中必选前者”，再查证明能否排除后一行动。

关键词　至福、德性、能力、行动

<a id="spinoza-intellect"></a>

### 《知性改进论》

`spinoza-intellect` · 延伸 · **待校读**

斯宾诺莎 · [维基文库拉丁文，页面未注明底本](<https://la.wikisource.org/wiki/Tractatus_de_intellectus_emendatione%2C_et_de_via_qua_optime_in_veram_rerum_cognitionem_dirigitur>) · 第 19–24 节，四种认识方式与第四比例数的例子

**两人给出的比例数相同，能否由此判定他们有相同的认识根据？**

面对 2、4、3，两人都答 6。一人照传授的规则运算，另一人从比例性质证明，比较答案和根据两个判准。

关键词　认识方式、比例、证明、直观

<a id="spinoza-theology"></a>

### 《神学政治论》

`spinoza-theology` · 延伸 · **待校读**

斯宾诺莎 · [维基文库拉丁文，第二十章](<https://la.wikisource.org/wiki/Tractatus_theologico-politicus/Caput_XX>) · 第二十章，论移交行动权与保留判断权，继以建议废法的例子

**同意服从共同决定是否也要求放弃公开论证某项决定有误的自由？**

两人都认为一项法令不合理，一人循程序请求废止且仍遵守，另一人径自行事。分别考察判断、发言和行动。

关键词　判断自由、表达、服从、行动权

<a id="spinoza-politics"></a>

### 《政治论》

`spinoza-politics` · 延伸 · **待校读**

斯宾诺莎 · [维基文库拉丁文，页面未注明底本](<https://la.wikisource.org/wiki/Tractatus_Politicus>) · 第二章第 3–5 节，自然权利与力量

**自然权利的范围取决于行动能力本身，还是仅取决于受理性指导的能力？**

设某人确能出于盲目欲望实施一项行动，理性又不支持它。分别按两种标准判断其是否在自然权利范围内。

关键词　自然权利、力量、理性、欲望

<a id="spinoza-regress"></a>

### S03 《伦理学·第一部（无尽回溯）》

`spinoza-regress` · 延伸 · **待独立复核**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 命题 28 及证明，特别是末尾的无尽追溯

**任意长的因果路径与任意多个互不相同的先行原因相差哪条假设？**

比较甲乙相互规定的循环与自然数链。在后者中令 n+1 是 n 的原因。加入无环假设后检验每条有限路径内有无重复节点。

关键词　因果、回溯、无环、有限路径

**当前读法下的结果**　两点循环可以反复回溯。加上无环性，每个预定深度都能找到互不相同的先因。自然数链还给出了一条适用于所有深度的序列。

[研读笔记](studies/spinoza-joint.md) · [cycleExcluded / distinctAncestors / acyclic / infiniteChain](LeanPhi/Spinoza/Joint/Regress.lean)

<a id="spinoza-aliter"></a>

### S04 《伦理学·第一部（命题十一的另证）》

`spinoza-aliter` · 延伸 · **待校读**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 命题 11 的首证、两段 Aliter 及其后的附释

**首证讨论本质，另证转向理由与能力。只保留首证的明引规则，能否复用同一条推理？**

让两个解释对一切本质和可构想性判断相同，仅改变不存在时能否给出阻碍理由。比较首证与第一段另证各能走到哪一步。

关键词　另证、理由、能力、必然存在

<a id="mozi"></a>

## 墨家

把《墨经》的名、类、故与《小取》《大取》的实例相互对照，逐步检查类推、否定和权衡的条件。

[书目数据](catalog/mozi.json) · [回到总览](#哲学原典研究总览)

<a id="mozi-xiaoqu"></a>

### M01 《墨子·小取》

`mozi-xiaoqu` · 核心 · **待形式化** · [#1](https://github.com/rravvenu-bot/Lean-PHI/issues/1)

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/小取>) · “一周而一不周”段，连读爱人与乘马两组正反例

**“不乘马”要每匹马都没骑，还是只要有一匹没骑？**

同一骑手在约定时段只骑了甲马，没骑乙马。分别检验两种否定能否与“乘马”同时成立。

关键词　周、否定、量词、乘马

**当前读法下的结果**　只骑甲马时，存在一匹没骑的马，却不能说一匹马也没骑。段中“周”支持后一种否定范围。

[研读笔记](studies/mozi-m01.md)

<a id="mozi-daqu"></a>

### 《墨子·大取》

`mozi-daqu` · 核心 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/大取>) · 篇首爱人与利人两例之后，断指存腕与遇盗段

**把损害较小的行动称为有利，是相对当下可选的行动，还是相对遇险前的状态？**

遇险前身体完好，遇险后仅能保腕或失腕。把同一选择分别与失腕和未遇险比较。

关键词　权、利害、不得已、比较基准

<a id="mozi-jing-shang"></a>

### 《墨子·经上》

`mozi-jing-shang` · 核心 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/經上>) · 《墨经》“尽”条，前后接宇、穷、始等条

**把“尽”解释为没有反例，是否足以推出至少有一例成立？**

先令圈内没有马，再放入一匹白马。每次分别检验圈内没有非白马与圈内有白马。

关键词　尽、莫不然、空类、存在

<a id="mozi-jing-xia"></a>

### 《墨子·经下》

`mozi-jing-xia` · 核心 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/經下>) · 《墨经》论事物所以然、所以知与使人知的一条，接读“疑”条

**知道某事的依据是否必须与造成这件事的原因相同？**

石击窗而窗破，甲只见碎片，乙只听甲转告。依次列出物因、甲的见闻与乙的消息来源。

关键词　所以然、知、证据、因果

<a id="mozi-jingshuo-shang"></a>

### 《墨子·经说上》

`mozi-jingshuo-shang` · 核心 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/經說上>) · 《墨经》篇首释“故”条，对读《经上》首条

**“小故”是否必须有一个具备该条件而结果未成的例子，还是只需结果离不开它？**

列出灯亮必通电且通电必亮的两种开关状态，再加入已通电却灯丝断开的状态，分别判断通电能否算小故。

关键词　小故、大故、必要条件、充分条件

<a id="mozi-jingshuo-xia"></a>

### 《墨子·经说下》

`mozi-jingshuo-xia` · 核心 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/經說下>) · 《墨经》“俱”条，牛马与五指的计数例

**把牛马合数为一，计数单位是个体还是一组对象？**

将一牛一马编为一队，分别计算牲畜数和队数，再将两者拆为两队，观察哪一项改变。

关键词　俱一、牛马、整体、计数

<a id="mozi-jianai"></a>

### 《墨子·兼爱上》

`mozi-jianai` · 延伸 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/兼愛上>) · 第十四篇，盗贼与诸侯相攻两例后的兼相爱设问

**关怀每个人是否已经足以排除亏人自利，还需规定各人的利益如何比较吗？**

甲对自己和邻人都给正权重，却把自己看得更重。让一项行动使甲得一、邻人失二，比较等权与四比一加权时的判断。

关键词　兼相爱、亏人自利、普遍性、权重

<a id="mozi-feigong"></a>

### 《墨子·非攻上》

`mozi-feigong` · 延伸 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/非攻上>) · 第十七篇，从窃桃李到攻国的例组与下一段杀一人、十人之比

**损害越多、罪越重的排序，是否还要求罪责按受害人数成比例增加？**

取人数为一、十、百的三个情境，分别按人数与人数平方赋值，检查哪条规则能排除第二种赋值。

关键词　攻国、亏人、类推、单调性

<a id="mozi-feiming"></a>

### 《墨子·非命上》

`mozi-feiming` · 延伸 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/非命上>) · 篇首批评执有命者之后，立仪与三表段

**本、原、用三项必须共同满足，还是分别提供可相互权衡的理由？**

某项主张有古例和见闻支持，施行却伤民。令三项分别为真、真、假，比较全部通过与多数通过两条候选规则。

关键词　三表、本、原、用

<a id="mozi-xiaoqu-love"></a>

### XQ 《墨子·小取（爱人与爱获）》

`mozi-xiaoqu-love` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/小取>) · “是而然”段的获、臧两例与“一周而一不周”段的“爱人”

**把爱获与周爱两处的“爱人”作同一判断，是否必然产生冲突？**

先让获、臧都被爱，再只爱获。逐项撤去前提，检查在哪一种情境下才会推出矛盾。

关键词　周爱、同义、必要条件、删去前提

**当前读法下的结果**　同义读法允许两人都被爱。再加入爱获而不爱臧的情境才产生冲突，分开存在与全称读法即可容纳该情境。

[研读笔记](studies/mozi-xiaoqu.md) · [conflict / sameReadingAll / splitReadingWitness](LeanPhi/Mozi/Xiaoqu.lean)

<a id="mozi-xiaoqu-coverage"></a>

### M02 《墨子·小取（第三人）》

`mozi-xiaoqu-coverage` · 核心 · **待独立复核** · [#2](https://github.com/rravvenu-bot/Lean-PHI/issues/2)

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/小取>) · “是而然”段的获、臧两例，回查“周爱人”

**若有人被爱就能推出人人被爱，推导是否依赖获和臧穷尽论域？**

先让每个人都是获或臧。再加入第三个人，只爱第三人，保持原来的两条个例、周爱条件和同义假设。

关键词　覆盖、存在量词、全称量词、反模型

**当前读法下的结果**　获和臧覆盖论域时可推出全称结论。只爱第三人则保留原条件，却不能推出人人被爱。

[研读笔记](studies/mozi-xiaoqu.md) · [universalOfCoverage / coveredPairWitness / thirdPersonCounterexample](LeanPhi/Mozi/Coverage.lean)

<a id="names"></a>

## 名家

先区分物、名称、性质和请求的满足条件，再用同一组对象检查换名、计数和类推。

[书目数据](catalog/names.json) · [回到总览](#哲学原典研究总览)

<a id="names-white-horse"></a>

### N01 《公孙龙子·白马论》

`names-white-horse` · 核心 · **待独立复核**

旧题公孙龙 · [维基文库繁体录文，正文与夹注分读](<https://zh.wikisource.org/wiki/公孫龍子/2>) · 第二篇，“有白马”与求马、求白马的问答，对读《墨子·小取》乘白马例

**乘白马能推出乘马，是否意味着求马与求白马在每种供给下都能互换？**

骑手骑过白马。先让白、黄二马都能牵来，再只让黄马到场，逐次检查两项请求能否满足。

关键词　白马非马、类包含、外延、可致

**当前读法下的结果**　骑白马可以推出骑马。仅黄马在场时，两种请求的答复不同。允许逐匹检验时，所有范围下的答复相同等价于合格对象相同。

[研读笔记](studies/names-white-horse.md) · [allStocksIff / compatible / twoHorses](LeanPhi/Names/WhiteHorse.lean)

<a id="names-jifu"></a>

### 《公孙龙子·迹府》

`names-jifu` · 核心 · **待校读**

旧题公孙龙 · [维基文库繁体录文，正文与夹注分读](<https://zh.wikisource.org/wiki/公孫龍子/1>) · 第一篇，孔穿求学的第一段问答，楚王遗弓与仲尼评语

**去掉“楚”的限制后，改变的是对得弓者的要求，还是原命题的真假也一定改变？**

分别让楚人和他国人拾得同一张失弓，逐案比较“楚人得弓”与“人得弓”能否同真。

关键词　楚人、遗弓、限定、类推

<a id="names-zhiwu"></a>

### 《公孙龙子·指物论》

`names-zhiwu` · 核心 · **待校读**

旧题公孙龙 · [维基文库繁体录文，正文与夹注分读](<https://zh.wikisource.org/wiki/公孫龍子/3>) · 第三篇首两段，物、指与谓物的关系

**把“物莫非指”读成每件物都可被指称，能否推出每件物自身就是一个指称行为？**

给两件器物各配一次指称，让器物与行为分属两个互不相交的集合，逐项核对两种读法。

关键词　指、物、指称、类型

<a id="names-tongbian"></a>

### 《公孙龙子·通变论》

`names-tongbian` · 核心 · **待校读**

旧题公孙龙 · [维基文库繁体录文，正文与夹注分读](<https://zh.wikisource.org/wiki/公孫龍子/4>) · 第四篇，牛羊有毛与鸡有羽之后，谓足与数足段

**给鸡的足命名一次，能否在数两只脚时再加一？**

一只鸡有左右两足和一个共用的类名。分别只数肢体、合数肢体与类名，再给类名添一个别称。

关键词　鸡足、名、数、计数单位

<a id="names-jianbai"></a>

### 《公孙龙子·坚白论》

`names-jianbai` · 核心 · **待校读**

旧题公孙龙 · [维基文库繁体录文，正文与夹注分读](<https://zh.wikisource.org/wiki/公孫龍子/5>) · 第五篇，目与手各有所任及坚白是否相离的问答

**视觉与触觉取得的信息不同，能否推出坚与白不能同属一石？**

设同一块石头既坚且白，隔窗只能见色，蒙眼只能摸到硬度。检查感官分工和属性共存能否同时成立。

关键词　坚白、离、感知、属性

<a id="names-mingshi"></a>

### 《公孙龙子·名实论》

`names-mingshi` · 核心 · **待校读**

旧题公孙龙 · [维基文库繁体录文，正文与夹注分读](<https://zh.wikisource.org/wiki/公孫龍子/6>) · 第六篇，正名之后关于彼此、称谓与应答的一段

**被叫到的人应声，是否足以判定名称用得恰当？**

两人同名，叫甲时乙误以为叫自己而应声。分别按有人应声与指定对象应声判定这次称谓是否成功。

关键词　名实、彼此、正名、应答

<a id="names-yinwen"></a>

### 《尹文子·大道上》

`names-yinwen` · 延伸 · **待校读**

旧题尹文 · [维基文库繁体录文](<https://zh.wikisource.org/wiki/尹文子/大道上>) · 篇首论名与形，接读道、法、术、权、势之后的形名段

**从有形者必有名，能否反推每个名字都有相应的形体？**

给在场的每件器物命名，再保留一个尚未制成的器物名称。检查形到名与名到形两个方向。

关键词　形、名、空名、逆推

<a id="names-dengxi"></a>

### 《邓析子·无厚篇》

`names-dengxi` · 延伸 · **待校读**

旧题邓析 · [维基文库繁体录文，按传世文本选读](<https://zh.wikisource.org/wiki/鄧析子/1>) · 第一篇开篇，以善人寿夭论天与人

**有一位善人未能长寿，可以否定善人必寿，是否也足以否定善人更常长寿？**

虚设善者十人中九人长寿，其余十人中三人长寿。比较全称断言与两组比例的大小。

关键词　无厚、必然、反例、频率

<a id="names-huishi"></a>

### 《庄子·天下》

`names-huishi` · 对读 · **待校读**

《庄子》编者转述惠施 · [维基文库简体转换本，属他书记述](<https://zh.wikisource.org/zh-hans/莊子/天下>) · 第三十三篇末，惠施历物诸说中的大同异与小同异，止于辩者列举之前

**说万物皆同又皆异，判断同异时能否换用比较标准？**

设两个不同的红球，同色而位置不同。比较同一标准下既同又异与按颜色、位置分开判断的结果。

关键词　惠施、同异、比较标准

<a id="descartes"></a>

## 笛卡尔

从六则沉思追踪怀疑的范围，检验何时可以由思维中的区分推出实在的区分。

[书目数据](catalog/descartes.json) · [回到总览](#哲学原典研究总览)

<a id="descartes-meditations-1"></a>

### 《第一哲学沉思集·第一沉思》

`descartes-meditations-1` · 核心 · **待校读**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_I>) · 第 2–8 段，感觉、梦境与算术

**单凭梦境与清醒经验难以区分，已经能动摇所有判断，还是仅能动摇其中一些判断？**

暂不引入更强的欺骗者假设。设两种情境的炉边体验相同，一人真坐炉边，另一人在梦中，两者都算出二加三等于五。

关键词　怀疑、梦境、确定性

<a id="descartes-meditations-2"></a>

### 《第一哲学沉思集·第二沉思》

`descartes-meditations-2` · 核心 · **待校读**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_II>) · 第 3–6 段，受骗者的存在与思维

**一次当下思维能否保证同一主体在另一个时刻也存在？**

只指定甲在第一时刻受骗，第二时刻没有关于甲的记录。分别构造甲继续存在和甲已不存在的情境，检查哪条推论受影响。

关键词　我思、存在、时间、主体

<a id="descartes-meditations-3"></a>

### 《第一哲学沉思集·第三沉思》

`descartes-meditations-3` · 核心 · **待校读**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>) · 第 13–16 段，观念的表象内容与原因

**原因的实在性下限取决于观念作为思维活动的等级，还是取决于它所表象的对象的等级？**

设两个同等级的思维活动分别表象样态和实体。把候选原因的等级设为只及样态，比较两套约束各允许它解释哪个观念。

关键词　观念、客观实在性、形式实在性、因果

<a id="descartes-meditations-4"></a>

### 《第一哲学沉思集·第四沉思》

`descartes-meditations-4` · 核心 · **待校读**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_IV>) · 第 9–12 段，意志、知性与悬置判断

**意志超出知性范围作出判断，是否必然使判断为假，抑或只表明判断方式有误？**

让一人凭猜测断言盒中有石子，打开后碰巧属实。分别记录陈述的真假和作出判断的根据。

关键词　错误、意志、知性、悬置判断

<a id="descartes-meditations-5"></a>

### 《第一哲学沉思集·第五沉思》

`descartes-meditations-5` · 核心 · **待校读**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_V>) · 第 8–10 段，山谷类比及回应

**概念上不可分离能否保证现实中有实例？从山谷转到上帝时，论证还用了什么前提？**

先取一个没有山的世界，保留“若有山则有谷”。再把必然存在列为单独的候选条件，检查两段推理各能走到哪一步。

关键词　本质、必然存在、实例、类比

<a id="descartes-meditations-6"></a>

### 《第一哲学沉思集·第六沉思》

`descartes-meditations-6` · 核心 · **待校读**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) · 实在区分论证，心灵作为思维者、身体作为广延者的段落（第 10 段前）

**清楚分明地分开理解心与身，怎样才能推出两者能够分离存在？**

把可理解的情形与可实现的情形列成两张表，只在前一张允许心灵单独存在。再加入上帝能实现清楚分明之所思这一前提，核查两表能否保持原样。

关键词　心身、可设想性、可能性、实在区分

<a id="descartes-method"></a>

### 《谈谈方法》

`descartes-method` · 延伸 · **待校读**

笛卡尔 · [维基文库法文，Cousin 校订本（1824）](<https://fr.wikisource.org/wiki/Discours_de_la_m%C3%A9thode_%28%C3%A9d._Cousin%29/Deuxi%C3%A8me_partie>) · 第二部分，四条规则中的第二至第四条

**把困难分解并按顺序解决每一部分，能否替代对遗漏的全面检查？**

将一个问题分成三种情形，只列出并正确解决前两种。分别检查已列情形的解答和分类是否穷尽。

关键词　方法、分解、次序、穷尽

<a id="descartes-principles"></a>

### 《哲学原理》

`descartes-principles` · 延伸 · **待校读**

笛卡尔 · [维基文库法文，Desrez 版（1838）](<https://fr.wikisource.org/wiki/Principes_de_la_philosophie>) · 第一部第 45–46 条，疼痛的例子

**清楚与分明可以互换吗？两个方向是否都成立？**

某人清楚地感到疼痛，同时把痛感与受伤部位的性质混为一谈。检查这能反驳哪一个方向。

关键词　清楚、分明、知觉、判断

<a id="descartes-passions"></a>

### 《论灵魂的激情》

`descartes-passions` · 延伸 · **待校读**

笛卡尔 · [维基文库法文，Cousin 校订本（1824）](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Premi%C3%A8re_partie>) · 第一部第 13 条，参照第 16–18 条

**从身体发生了运动能否推出主体有意使它发生？**

比较主动闭眼与朋友佯装击打时违背意愿的闭眼。让动作相同，只改变是否有相应意愿的设定。

关键词　身体运动、意志、激情、行动

<a id="aristotle"></a>

## 亚里士多德

沿《工具论》六篇比较谓述、换位、证明和辩论，标明论证形式与前提资格各自承担的工作。

[书目数据](catalog/aristotle.json) · [回到总览](#哲学原典研究总览)

<a id="aristotle-categories"></a>

### A01 《工具论·范畴篇》

`aristotle-categories` · 核心 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，E. M. Edghill 英译](<https://classics.mit.edu/Aristotle/categories.1.1.html>) · 第 2 章，按述说主体和存在于主体作四分

**“能用来述说某个主体”与“存在于某个主体中”是否为同一个关系？**

把“人”之于某个具体的人和某一份语法知识之于某个心灵并列，分别标出哪一关系成立。

关键词　谓述、主体、内在

**当前读法下的结果**　四类可以在同一论域中实现。知识能述说语法学，也可存在于心灵，但这两项判断不保证同一个主体同时满足两者。

[研读笔记](studies/aristotle-categories.md) · [distinguish / sharedImpliesBoth / sharedOfTransfer / modelRows / knowledgeSharedIff / compareModels](LeanPhi/Aristotle/Categories.lean)

<a id="aristotle-interpretation"></a>

### 《工具论·解释篇》

`aristotle-interpretation` · 核心 · **待校读**

亚里士多德 · [MIT Internet Classics Archive，E. M. Edghill 英译](<https://classics.mit.edu/Aristotle/interpretation.1.1.html>) · 第 9 章，明日海战的例子

**“必然发生或不发生”能否推出“必然发生，或者必然不发生”？**

从同一个今天分出两个可能的明天，一个有海战，一个没有。让必然性分别作用于整句和每个选项。

关键词　未来偶然命题、必然性、析取、范围

<a id="aristotle-prior"></a>

### 《工具论·前分析篇》

`aristotle-prior` · 核心 · **待校读**

亚里士多德 · [MIT Internet Classics Archive，A. J. Jenkinson 英译](<https://classics.mit.edu/Aristotle/prior.1.i.html>) · 第一卷第 2 章的换位与第 4 章的第一格全称肯定式

**由所有丙都是乙、所有乙都是甲，先得所有丙都是甲，再换位为有些甲是丙。哪一步需要丙有实例？**

令甲、乙各有同一成员，丙为空。先将全称句解释为类包含，再要求主项非空，分别检查前提、全称结论和特称结论。

关键词　三段论、换位、存在预设、空类

<a id="aristotle-posterior"></a>

### 《工具论·后分析篇》

`aristotle-posterior` · 核心 · **待校读**

亚里士多德 · [MIT Internet Classics Archive，G. R. G. Mure 英译](<https://classics.mit.edu/Aristotle/posterior.1.i.html>) · 第一卷第 13 章，行星远近与闪烁的例子

**两个可互换的谓词都能充当中项时，证明事实与说明原因有何差别？**

沿用文中的天文学设定，暂取“近”和“不闪烁”同外延且只有前者解释后者。交换中项，检查结论真假与解释方向。

关键词　证明、中项、事实、原因

<a id="aristotle-topics"></a>

### 《工具论·论题篇》

`aristotle-topics` · 核心 · **待校读**

亚里士多德 · [MIT Internet Classics Archive，W. A. Pickard-Cambridge 英译](<https://classics.mit.edu/Aristotle/topics.1.i.html>) · 第一卷第 1 章，证明与辩证推理的前提

**多数人接受的见解是否一定能取得科学证明所需的前提资格？**

让多数人接受一个实际为假的前提，保留有效的推理形式，分别按公认程度和前提的真值评估这段论证。

关键词　公认意见、辩证推理、证明

<a id="aristotle-refutations"></a>

### 《工具论·辨谬篇》

`aristotle-refutations` · 核心 · **待校读**

亚里士多德 · [MIT Internet Classics Archive，W. A. Pickard-Cambridge 英译](<https://classics.mit.edu/Aristotle/sophist_refut.1.1.html>) · 第 5 章，与语言无关的谬误中关于后件的一段

**从下雨必使地湿和地湿推出下雨，是否需要排除其他湿地原因？**

在一个情境中下雨，在另一个情境中只洒水，两地均湿。比较单向蕴含和双向蕴含。

关键词　后件、谬误、逆命题

<a id="aristotle-metaphysics"></a>

### 《形而上学》

`aristotle-metaphysics` · 延伸 · **待校读**

亚里士多德 · [MIT Internet Classics Archive，W. D. Ross 英译](<https://classics.mit.edu/Aristotle/metaphysics.4.iv.html>) · 第四卷第 3 章，同一主体、同一时间和同一方面的限定

**把时间或考察方面省掉后，不矛盾律会把哪些可以并存的陈述误判为冲突？**

同一块板正面白、背面不白，次日又把正面染黑。分别固定和放开时间、板面两个条件。

关键词　不矛盾律、同一性、时间、方面

<a id="aristotle-ethics"></a>

### 《尼各马可伦理学》

`aristotle-ethics` · 延伸 · **待校读**

亚里士多德 · [MIT Internet Classics Archive，W. D. Ross 英译](<https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html>) · 第二卷第 6 章，训练者分配食物的例子

**相对于人的适量能否定义成两个极端的算术平均？**

把上下界固定为 10 和 2，比较同样的 6 份食物对新手和训练有素者是否都适量。

关键词　德性、中道、相对性

<a id="kant"></a>

## 康德

以虚假承诺为共同案例，区分准则能否普遍化、对方能否同意和行动能否履行，再比较不同判断所要求的普遍性。

[书目数据](catalog/kant.json) · [回到总览](#哲学原典研究总览)

<a id="kant-groundwork"></a>

### 《道德形而上学奠基》

`kant-groundwork` · 核心 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa04/422.html>) · 第二章，AA IV 422，第 2 例（借款）

**普遍作虚假承诺的矛盾来自语句本身，还是依赖听者不再信任承诺这一条件？**

设所有借款人都决意不还款，出借人只凭还款承诺放贷。比较出借人尚信承诺和已知准则而不再相信时，谁能借到钱。

关键词　准则、普遍法则、虚假承诺

<a id="kant-humanity"></a>

### 《道德形而上学奠基·人性公式》

`kant-humanity` · 核心 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa04/429.html>) · 第二章，AA IV 429–430，人性公式及对他人的义务

**禁止把他人用作任何手段，与禁止只把他人用作手段，会排除相同的合作吗？**

两人公开目的，自愿合作并相互支持对方的目标，再把一方的真实目的改为故意隐瞒，分别判定。

关键词　人性、目的自身、手段

<a id="kant-practical-reason"></a>

### 《实践理性批判》

`kant-practical-reason` · 延伸 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa05/030.html>) · 分析论第一章，§6 附释末尾，AA V 30，作伪证之例

**从自觉应当拒绝作伪证，能推出可以拒绝，还是还能推出一定会拒绝？**

证人在威胁下仍有两种可行选择，承认拒绝是义务，最终却屈服，比较两种推论。

关键词　义务、自由、可能性

<a id="kant-morals"></a>

### 《道德形而上学》

`kant-morals` · 延伸 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa06/230.html>) · 法权论导论，§B 末至 §C，AA VI 230

**判断交易是否合乎法权，应检查双方外在自由能否共存，还是还要保证双方目的都实现？**

设双方自愿订约且行为符合共同的自由法则，买方却未从交易获利，检验两项标准。

关键词　外在自由、法权、任意选择

<a id="kant-pure-reason"></a>

### 《纯粹理性批判》

`kant-pure-reason` · 延伸 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa03/108.html>) · 第二版，先验演绎 §16 起首，B131–132，AA III 108

**规定每个表象都能伴随自我意识，是否等于规定每次都实际伴随明确的自我意识？**

让主体看见一束光却未当下反思，并保留当时反思的可能，分别检查实际性与可能性。

关键词　统觉、我思、表象

<a id="kant-prolegomena"></a>

### 《未来形而上学导论》

`kant-prolegomena` · 延伸 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa04/290.html>) · §13 附注三，AA IV 290–291，行星运动的例子

**感官呈现的现象本身已是错觉，还是要看由此作出的客观判断？**

两名观察者看到同一段行星视逆行，只有一人据此断定行星在原轨道上倒退。

关键词　现象、假象、判断

<a id="kant-judgment"></a>

### 《判断力批判》

`kant-judgment` · 延伸 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa05/212.html>) · 美的分析论 §7，AA V 212–213

**称某物为美是在报告所有人事实上赞同，还是在要求所有人赞同？**

听众中有人不赞同，评论者知道这一点却仍主张此曲值得所有人赞同，检验哪一种判断被异议推翻。

关键词　鉴赏判断、主观普遍性、赞同

<a id="kant-enlightenment"></a>

### 《答复这个问题：什么是启蒙？》

`kant-enlightenment` · 延伸 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa08/037.html>) · AA VIII 37，理性公共运用与私人运用的界定

**区分理性的两种运用时，判断标准是实际受众人数，还是发言者承担的角色？**

同一人以职务身份向千人宣读命令，又以学者身份发表只有两人读到的公开批评，比较分类。

关键词　启蒙、公共运用、私人运用

<a id="kant-peace"></a>

### 《论永久和平》

`kant-peace` · 延伸 · **待校读**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa08/358.html>) · 第三项正式条款，AA VIII 357–358，普遍友好条件

**和平来访者享有的访问权，是否同时保证其作为宾客留居的请求？**

来访者可以安全离开，主人允许其交往却拒绝留宿，双方也没有特别约定，分别判定两种权利。

关键词　世界公民权、访问权、待客权

<a id="hume"></a>

## 休谟

辨别经验规律、心理联想和论证根据，追问从事实过渡到预期或规范时还缺什么条件。

[书目数据](catalog/hume.json) · [回到总览](#哲学原典研究总览)

<a id="hume-impressions"></a>

### 《人性论·第一卷·观念的起源》

`hume-impressions` · 核心 · **待校读**

休谟 · [Hume Texts Online 英文，按网站段落编号](<https://davidhume.org/texts/t/1/1/1>) · T 1.1.1.9–11，缺失的蓝色色调

**每一个简单观念都必须有完全对应的在先印象吗？允许在邻近色调之间补出缺项会改变什么？**

一人看过蓝色色阶中除某一格外的全部色调，并能想象那一格。分别检查逐一对应规则和允许内插的规则。

关键词　印象、简单观念、摹写原则、例外

<a id="hume-causation"></a>

### 《人性论·第一卷·必然联系》

`hume-causation` · 核心 · **待校读**

休谟 · [Hume Texts Online 英文，按网站段落编号](<https://davidhume.org/texts/t/1/3/14>) · T 1.3.14.28–31，因果关系的两种定义

**同类事件的恒常结合和观察者由此及彼的联想，在哪些条件下会给出不同的因果判断？**

令每次甲都紧接着发生乙，固定先后与邻接。熟悉这一规律的人看见甲就想到乙，初见者没有这种联想。

关键词　因果、恒常结合、必然联系、联想

<a id="hume-identity"></a>

### 《人性论·第一卷·人格同一性》

`hume-identity` · 核心 · **待校读**

休谟 · [Hume Texts Online 英文，按网站段落编号](<https://davidhume.org/texts/t/1/4/6>) · T 1.4.6.18–21，记忆、相似与因果联系

**记忆是人格同一性的必要条件，还是发现知觉间因果联系的一种途径？**

某人记得童年和昨天，忘记中间的一日。保留从童年经该日至昨天的因果链，检验同一性是否涵盖被遗忘的那一日。

关键词　人格同一性、知觉、记忆、因果链

<a id="hume-motivation"></a>

### 《人性论·第二卷·意志的动机》

`hume-motivation` · 核心 · **待校读**

休谟 · [Hume Texts Online 英文，按网站段落编号](<https://davidhume.org/texts/t/2/3/3>) · T 2.3.3.2–4，推理如何影响意志

**知道某手段能达到目标，单凭这种知识是否足以产生行动动机？**

两人都知道按下按钮能点亮灯。甲想读书，乙对亮暗和按键均无偏好。比较知识相同而欲求不同的两人。

关键词　理性、激情、动机、手段

<a id="hume-ought"></a>

### 《人性论·第三卷·道德区分》

`hume-ought` · 核心 · **待校读**

休谟 · [Hume Texts Online 英文，按网站段落编号](<https://davidhume.org/texts/t/3/1/1>) · T 3.1.1.26–27，从事实陈述到应当的过渡

**“甲说过明天会还书”能否推出“甲明天应当还书”？需要怎样的规范前提？**

固定甲说过的话及其语境，对还书是否为义务给出相反赋值，再分别增加“此话构成承诺”和“承诺应履行”。

关键词　事实、应当、规范前提、承诺

<a id="hume-induction"></a>

### 《人类理解研究》

`hume-induction` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文，按网站段落编号](<https://davidhume.org/texts/e/4>) · E 4.18–20，第四节第二部分对经验推理的考察

**有限次一致的经验能否演绎地确定下一次结果？若用以往的成功为这种预期辩护，又用了什么前提？**

两条记录在前百次试验中完全相同，第一百零一次结果不同。逐一标出排除其中一条记录所需的假设。

关键词　归纳、经验、齐一性、循环论证

<a id="hume-justice"></a>

### 《道德原则研究》

`hume-justice` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文，按网站段落编号](<https://davidhume.org/texts/m/3>) · M 3.1–5，第三节第一部分的丰裕假设

**对一种资源划分私有份额的必要性，是否随资源的稀缺程度而变化？**

在一个村庄水源无限且随取随有，在另一个村庄取水会减少他人的份额。保持居民偏好一致，比较分配规则的用途。

关键词　正义、效用、财产、稀缺

<a id="hume-dialogues"></a>

### 《自然宗教对话录》

`hume-dialogues` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文，按网站段落编号](<https://davidhume.org/texts/d/2>) · D 2.5、2.17–18，克里安西斯的机器类比与斐洛的回应

**两个结果在部分结构上相似，是否足以推出它们的成因也相似？**

让一个人工装置与一个自发形成的系统具有相同排列，分别把“有序排列”和“形成过程相似”作为类比依据。

关键词　类比、设计、经验、推理强度

<a id="madhyamaka"></a>

## 佛教中观学派

先分清论敌的主张、答者的反诘和注释的解释，再检查所破的是自性、独立性，还是日常说法本身。

[书目数据](catalog/madhyamaka.json) · [回到总览](#哲学原典研究总览)

<a id="madhyamaka-conditions"></a>

### 《中论·观因缘品》

`madhyamaka-conditions` · 核心 · **待校读**

龙树造、青目释 · [维基文库鸠摩罗什汉译，分读偈颂与释文](<https://zh.wikisource.org/wiki/中論_%28佛教%29/卷第一>) · 卷一第一品，开篇赞佛二偈之后，四种生法的否定及释文

**排除自生、他生、共生、无因生，是否也排除了随条件而说的生起？**

设一粒种子须遇水与适温才发芽，芽无独立自性。先让四分法涵盖所有变化，再限定为主张有自性的生起，比较两次划分。

关键词　自生、他生、共生、无因生、自性

<a id="madhyamaka-motion"></a>

### 《中论·观去来品》

`madhyamaka-motion` · 核心 · **待校读**

龙树造、青目释 · [维基文库鸠摩罗什汉译，分读偈颂与释文](<https://zh.wikisource.org/wiki/中論_%28佛教%29/卷第一>) · 卷一第二品开头，已去、未去、去时三分及两种去的诘问

**先用行走来界定“去时”，再说去时有行走，是否需要两次行走？**

只给一次过桥事件，用这次事件划出时段。分别允许和禁止描述时段的事件与时段内的事件相同。

关键词　去时、去法、事件同一、时间

<a id="madhyamaka-fire"></a>

### 《中论·观燃可燃品》

`madhyamaka-fire` · 核心 · **待校读**

龙树造、青目释 · [维基文库鸠摩罗什汉译，分读偈颂与释文](<https://zh.wikisource.org/wiki/中論_%28佛教%29/卷第二>) · 卷二第十品，世俗言说问答后的第一偈及其释文

**从燃烧与燃料相异，能否推到离开一切燃料仍有燃烧？**

分别记录一次燃烧事件与一段木料，要求每次燃烧都有燃料。比较“并非同一对象”和“可以独立存在”。

关键词　燃、可燃、一异、依存

<a id="madhyamaka-time"></a>

### 《中论·观时品》

`madhyamaka-time` · 核心 · **待校读**

龙树造、青目释 · [维基文库鸠摩罗什汉译，分读偈颂与释文](<https://zh.wikisource.org/wiki/中論_%28佛教%29/卷第三>) · 卷三第十九品开头，因过去时立余二时的问答与灯明之喻

**以过去为参照来确定现在与未来，是否要求现在与未来同在过去之中？**

给昨天、今天、明天三个不相交的时段。让后两者的日期由昨天推算，再检查是否还满足时间包含关系。

关键词　三时、因待、参照、包含

<a id="madhyamaka-truths"></a>

### 《中论·观四谛品》

`madhyamaka-truths` · 核心 · **待校读**

龙树造、青目释 · [鸠摩罗什汉译，CBETA《大正藏》T30 第1564号 XML](<https://raw.githubusercontent.com/cbeta-org/xml-p5/master/T/T30/T30n1564.xml>) · 卷四第二十四品，检索 0033b11 至 0033b17，偈文作“无”，随文释作“空”

**若把偈中“无”理解为一概不存在，与释文按无自性解“空”，两者对缘起物有何不同后果？**

设泥与工序具备时可制成盛水的瓶，瓶依条件而立。分别判断两种读法能否保留日常层面的盛水功能。

关键词　缘起、无自性、假名、中道

<a id="madhyamaka-twelve-gates"></a>

### 《十二门论·观缘门》

`madhyamaka-twelve-gates` · 延伸 · **待校读**

旧题龙树 · [维基文库鸠摩罗什汉译本](<https://zh.wikisource.org/wiki/十二門論/0>) · 第三门，逐一考察诸缘与和合之后，果从缘或非缘而出的诘问

**若泥和沙中都没有现成的瓶，是否就无法说明何者可用来制瓶？**

固定一种只适用于黏土的制陶工艺，分别投入黏土与干沙。把已含成品与具备成品所需条件分开记录。

关键词　缘、非缘、果、和合

<a id="madhyamaka-hundred"></a>

### 《百论·破一品》

`madhyamaka-hundred` · 延伸 · **待校读**

提婆造、婆薮释 · [维基文库鸠摩罗什汉译本](<https://zh.wikisource.org/wiki/百論/卷上>) · 卷上第三品开头，外曰与内曰围绕有、一、瓶展开的问答

**同一个瓶可以说有，也可数为一，能否由此把“有”“一”“瓶”当作可以处处互换的词？**

取一瓶和一衣，两物都存在且各可数为一，只有前者能称瓶。比较局部同真与任一对象上同真。

关键词　一、有、瓶、代换

<a id="daoism"></a>

## 道家

改变比较对象、行动目的或观察时点，检查关于有无、同异、利害与知识的判断还保留哪些条件。

[书目数据](catalog/daoism.json) · [回到总览](#哲学原典研究总览)

<a id="daoism-laozi-2"></a>

### 《道德经·第二章》

`daoism-laozi-2` · 核心 · **待校读**

旧题老子 · [维基文库王弼本简体转换，区分经文和注文](<https://zh.wikisource.org/zh-hans/道德經_%28王弼本%29>) · 第二章，美恶、善与不善之后，有无至前后的并列例组

**用长短相较解释成对概念时，是否要承认一物之长造成另一物之短？**

不改一根两尺木杆，先与一尺杆比，再与三尺杆比。分别记录比较结果和木杆的实际长度。

关键词　有无、相生、长短、比较

<a id="daoism-laozi-11"></a>

### 《道德经·第十一章》

`daoism-laozi-11` · 核心 · **待校读**

旧题老子 · [维基文库王弼本简体转换，区分经文和注文](<https://zh.wikisource.org/zh-hans/道德經_%28王弼本%29>) · 第十一章，车毂、陶器与居室三个例子

**器中留空是发挥其用的必要条件，还是空处本身已经足够？**

比较能盛水的空杯、底部开洞的空杯和填满实心材料的杯，逐项记录有无空腔与能否盛水。

关键词　有、无、用、必要条件

<a id="daoism-qiwulun"></a>

### 《庄子·齐物论》

`daoism-qiwulun` · 核心 · **待校读**

庄周及后学 · [维基文库《庄子》简体转换本](<https://zh.wikisource.org/zh-hans/莊子/齊物論>) · 内篇第二，狙公分芧的朝三暮四与朝四暮三段

**两次分配的总数相同，是否足以判定两种方案对领取者价值相同？**

按每日总数计，两种分配各得七。若早晨至少要有四枚才能满足当时的需要，再比较两种方案。

关键词　朝三暮四、名实、等价、时间

<a id="daoism-xiaoyaoyou"></a>

### 《庄子·逍遥游》

`daoism-xiaoyaoyou` · 核心 · **待校读**

庄周及后学 · [维基文库《庄子》简体转换本](<https://zh.wikisource.org/zh-hans/莊子/逍遙遊>) · 内篇第一，惠子的大瓠、宋人之药及浮游江湖的答语

**一件器物不能完成惯常用途，能否推出它在任何用途上都无用？**

设大瓠不能盛水举起，也难以剖作瓢，却能浮于水面。先把用途限于前两种，再把助浮加入候选用途。

关键词　大瓠、无用、用途、量词

<a id="daoism-autumn"></a>

### 《庄子·秋水》

`daoism-autumn` · 核心 · **待校读**

庄周及后学 · [维基文库《庄子》简体转换本](<https://zh.wikisource.org/zh-hans/莊子/秋水>) · 外篇第十七末，濠梁之辩中惠子的反问与庄子的末答

**“安知”若是询问知识来源，和用反问否认对方能知，是否承诺相同的前提？**

让一位提问者承认庄子知道鱼乐、只追问凭据，另一位认为凡非鱼者都不能知道。比较地点回答能否解决各自的疑问。

关键词　濠梁、鱼乐、安知、预设

<a id="daoism-silk-b"></a>

### 《老子·帛书乙本》

`daoism-silk-b` · 延伸 · **待校读**

旧题老子 · [维基文库马王堆帛书乙本释文，有缺字](<https://zh.wikisource.org/wiki/老子_%28帛書乙本%29>) · 《道》篇首“无名万物之始”处，对读王弼本第一章经文的“天地”与注文的“万物”

**若把“始”的对象从天地换成万物，何时需要额外假设才能保持结论？**

假设天地只是万物的一部分，某个起点只解释天地而不能解释一棵树。分别按两种范围检验，不补残字。

关键词　帛书、无名、天地、万物

<a id="daoism-liezi"></a>

### 《列子·汤问篇》

`daoism-liezi` · 延伸 · **待校读**

旧题列御寇 · [维基文库繁体录文](<https://zh.wikisource.org/wiki/列子/湯問篇>) · 卷五，孔子东游遇两小儿辩日段

**把视大小与冷暖分别当作远近的充分证据，两个判断能否同时成立？**

保留初日看起来大、正午感觉热两项报告。分别用“看起来越大就越近”和“感觉越热就越近”推出远近次序，再把两条规则的方向倒过来重试。

关键词　辩日、远近、证据、推理方向

<a id="daoism-huainanzi"></a>

### 《淮南子·人间训》

`daoism-huainanzi` · 对读 · **待校读**

刘安及其宾客 · [维基文库简体转换本](<https://zh.wikisource.org/zh-hans/淮南子/人間訓>) · 卷十八，近塞人失马、得马、折髀而免战段

**从眼下的祸可能带来福，能否推出凡有祸后来必得福？**

在同一次失马后设两种后续，一种带回骏马，另一种终未归且没有补益。固定观察期限，比较存在一条好结局与每条结局都好。

关键词　祸福、可能、必然、时间

<a id="daoism-yangsheng"></a>

### 《庄子·养生主》

`daoism-yangsheng` · 延伸 · **待校读**

庄子内篇 · [维基文库繁体录文](<https://zh.wikisource.org/zh-hant/莊子/養生主>) · 内篇第三，庖丁答文惠君，连读游刃有余与遇到交结处的自述

**技艺纯熟是否意味着任何时候都无须刻意留意，还是仅在通常情形下如此？**

固定同一位庖丁和同一把刀。先遇通常的空隙，再遇筋骨交结处，记录是否停视、放慢动作。

关键词　庖丁、技艺、例外、注意

<a id="hegel"></a>

## 黑格尔

从有、无、变易的过渡入手，把不可区分、严格同一、互相依赖和过程中的转化分开检验。

[书目数据](catalog/hegel.json) · [回到总览](#哲学原典研究总览)

<a id="hegel-logic-being"></a>

### 《逻辑学·存在论》

`hegel-logic-being` · 核心 · **待校读**

黑格尔 · [Marxists Internet Archive，A. V. Miller 英译本（1969），按网页段号](<https://www.marxists.org/reference/archive/hegel/works/hl/hlbeing.htm>) · 质，第一章 A–C，§§132–134，纯有、纯无与变易

**若纯有和纯无在规定性上不可区分，是否已经得到双向过渡，还是需要另给过渡规则？**

设两个状态在所有选定谓词上都相同，先不允许转移，再加入双向转移，比较模型能表达的变化。

关键词　纯有、纯无、变易

<a id="hegel-logic-essence"></a>

### 《逻辑学·本质论》

`hegel-logic-essence` · 核心 · **待校读**

黑格尔 · [Marxists Internet Archive，A. V. Miller 英译本（1969），按网页段号](<https://www.marxists.org/reference/archive/hegel/works/hl/hlessenc.htm>) · 反思规定，第二章，差异律附注，§§902–907

**对象在数目上有两个，是否足以推出至少一项性质不同？**

给两片树叶不同编号，但在限定的颜色、形状和纹理表中记录完全相同的值，分别允许和排除编号作为性质。

关键词　差异律、数的差别、规定的差别

<a id="hegel-logic-concept"></a>

### 《逻辑学·概念论》

`hegel-logic-concept` · 核心 · **待校读**

黑格尔 · [Marxists Internet Archive，A. V. Miller 英译本（1969），按网页段号](<https://www.marxists.org/reference/archive/hegel/works/hl/hlsubjec.htm>) · 主观性，第一章 A，普遍概念，§§1328–1333

**从实例中抽去差别得到的共同属性，能否承担概念对其特殊规定的说明作用？**

样本全是红色三角形，分别用颜色和边的构成概括样本，检验哪一种能说明等边与不等边之分。

关键词　普遍性、特殊性、抽象

<a id="hegel-encyclopedia"></a>

### 《哲学全书·小逻辑》

`hegel-encyclopedia` · 对读 · **待校读**

黑格尔 · [Marxists Internet Archive，《小逻辑》英译网页本](<https://www.marxists.org/reference/archive/hegel/works/sl/sl_vi.htm>) · 第六节，§§79–81，逻辑的三个方面

**把三个方面看作互斥的篇章分类，和看作同一逻辑内容的环节，是否允许同一概念获得多个标记？**

令一个概念同时有固定规定及其内在否定，尝试按两种规则记录，检查何处被迫删掉一项。

关键词　知性、辩证、思辨

<a id="hegel-phenomenology"></a>

### 《精神现象学》

`hegel-phenomenology` · 延伸 · **待校读**

黑格尔 · [Marxists Internet Archive，The Phenomenology of Mind 英译网页本](<https://www.marxists.org/reference/archive/hegel/works/ph/phba.htm>) · 自我意识，主人与奴隶，网页段号 178–185、191–192

**一方获得他人的承认，是否已经具备相互承认所要求的关系？**

令乙承认甲为独立主体，甲只把乙当作依附者，再补入反向承认，比较两种标准。

关键词　自我意识、承认、主奴关系

<a id="hegel-right"></a>

### 《法哲学原理》

`hegel-right` · 延伸 · **待校读**

黑格尔 · [Marxists Internet Archive，T. M. Knox 英译，契约章](<https://www.marxists.org/reference/archive/hegel/works/pr/prcontra.htm>) · 抽象法，契约，§§78–79 及附注

**契约义务在共同意志已明确表达时发生，还是要等对方开始履行才发生？**

设双方已明确合意，交付均定于次日且尚无人履行，判断此刻是否已受约束。

关键词　契约、共同意志、履行

<a id="hegel-abstraction"></a>

### 《谁在抽象地思维？》

`hegel-abstraction` · 延伸 · **待校读**

黑格尔 · [Marxists Internet Archive，Walter Kaufmann 编译本（1966）](<https://www.marxists.org/reference/archive/hegel/works/se/abstract.htm>) · 正文首例，死刑犯与围观人群，继读卖蛋者的例子

**用单一性质描述一个人，和以该性质排除其余一切规定，是否同样构成文中批评的抽象？**

甲乙都称某人为凶手，甲还承认他有绘画才能，乙据此罪名否认他有任何才能。

关键词　抽象、单一规定、具体性

<a id="hegel-history-philosophy"></a>

### 《哲学史讲演录》

`hegel-history-philosophy` · 延伸 · **待校读**

黑格尔 · [Marxists Internet Archive，哲学史导论英译网页本](<https://www.marxists.org/reference/archive/hegel/works/hp/hpintroduction.htm>) · 导论，I.2.a–b，理念的发展，种子的例子

**说树已自在地包含于种子中，能否据此断言枝叶已经现实展开？**

同一粒种子有发育潜能，却处在无法发芽的环境中，分别判断其潜能与当前形态。

关键词　自在、发展、潜能

<a id="hegel-aesthetics"></a>

### 《美学讲演录》

`hegel-aesthetics` · 延伸 · **待校读**

黑格尔 · [Marxists Internet Archive，艺术形式导言英译网页本](<https://www.marxists.org/reference/archive/hegel/works/ae/intro.htm>) · 各门艺术形式中理想的发展，导言第 1–3 点和小结

**象征型与浪漫型都可能出现形式和内容不相称，单凭不相称能否区分两者？**

一件作品因理念尚不确定而找不到表达，另一件因精神内容超出感性呈现而无法尽述，比较只记录结果与兼记原因的分类。

关键词　理念、感性形式、象征型、浪漫型

<a id="marx"></a>

## 马克思主义哲学

先标明价值表现中的方向、再生产中的部类和汇总的范围，再检验历史条件与分配原则中的必要性、充分性和量词。

[书目数据](catalog/marx.json) · [回到总览](#哲学原典研究总览)

<a id="marx-capital-i"></a>

### 《资本论·第一卷》

`marx-capital-i` · 核心 · **待校读**

卡尔·马克思 · [中文马克思主义文库，中译网页本](<https://www.marxists.org/chinese/marx/capital/01.htm>) · 第一章第 3 节 A（1），价值表现的两极

**等值数量可以交换位置，是否意味着相对价值形式和等价形式的承担者也保持不变？**

把二十码麻布与一件上衣的等式倒写，分别记录等值是否成立、谁的价值借谁表现。

关键词　相对价值形式、等价形式、价值表现

<a id="marx-capital-ii"></a>

### 《资本论·第二卷》

`marx-capital-ii` · 核心 · **待校读**

卡尔·马克思著，弗里德里希·恩格斯编 · [中文马克思主义文库，《马克思恩格斯全集》第 24 卷中译网页本](<https://www.marxists.org/chinese/marx-engels/24/022.htm>) · 第二十章，Ⅱ–Ⅲ，简单再生产的两个部类及其交换

**年产品总价值不变能否保证简单再生产所需的部类间交换平衡？**

保持第一部类的 v＋m 为 2000，把第二部类的 (c,v,m) 从 (2000,500,500) 改为 (2200,400,400)，重算总额和跨部类差额。

关键词　简单再生产、生产资料、消费资料、部类交换

<a id="marx-capital-iii"></a>

### 《资本论·第三卷》

`marx-capital-iii` · 核心 · **待校读**

卡尔·马克思著，弗里德里希·恩格斯编 · [中文马克思主义文库，《马克思恩格斯全集》第 25 卷中译网页本](<https://www.marxists.org/chinese/marx-engels/25/010.htm>) · 第九章，五个生产部门的例表与价格偏离相抵的段落

**生产价格与价值在全体上等额，能否推出每个部门也等额？**

将五个部门的偏离量按正负分组，比较 2、7、17 的和与 8、18 的和，再单独检查任一部门。

关键词　平均利润率、生产价格、价值总额

<a id="marx-manuscripts"></a>

### 《1844年经济学哲学手稿》

`marx-manuscripts` · 延伸 · **待校读**

卡尔·马克思 · [中文马克思主义文库，中译网页本](<https://www.marxists.org/chinese/marx/marxist.org-chinese-marx-1844.htm>) · 第一手稿，异化劳动和私有财产，劳动产品与对象化的段落

**劳动成为外在产品就构成异化，还是还需要产品作为异己力量支配生产者？**

两位木匠各制作一张桌子，一人自主决定用途，另一人的产品脱离其控制并被用来支配其劳动。

关键词　对象化、异化、劳动产品

<a id="marx-feuerbach"></a>

### 《关于费尔巴哈的提纲》

`marx-feuerbach` · 延伸 · **待校读**

卡尔·马克思 · [中文马克思主义文库，取页面前部 1845 年稿本中译，另列恩格斯整理本](<https://www.marxists.org/chinese/marx/marxist.org-chinese-marx-1845.htm>) · 1845 年稿本第三条，连读第二、四条

**每个教育者也都受教育，能否推出存在一个教育所有教育者的共同主体？**

令甲乙互相教育且都不教自己，论域只有这两人，分别检查逐人存在与共同存在。

关键词　教育者、环境、自我改变

<a id="marx-german-ideology"></a>

### 《德意志意识形态》

`marx-german-ideology` · 延伸 · **待校读**

卡尔·马克思、弗里德里希·恩格斯 · [中文马克思主义文库，中译节选本](<https://www.marxists.org/chinese/marx/marxist.org-chinese-marx-1846.htm>) · 费尔巴哈章，第 1 节 A，现实的个人及其生活条件

**若两群人生产的生活资料相同，是否就能判定他们的生产方式相同？**

令两个群体生产等量同种粮食，一方共同劳动，另一方以雇佣劳动生产，比较按产品和按生产关系的分类。

关键词　现实的个人、物质生活条件、生产方式

<a id="marx-manifesto"></a>

### 《共产党宣言》

`marx-manifesto` · 延伸 · **待校读**

卡尔·马克思、弗里德里希·恩格斯 · [中文马克思主义文库，1848 年正文中译，网页另附各版序言](<https://www.marxists.org/chinese/marx/01.htm>) · 第二章，无产者和共产党人，回应关于私有制的异议

**反对以占有来支配他人劳动，是否意味着排除一切个人占有？**

比较仅供个人生活的口粮与借以支配他人劳动的生产资料，逐项检查禁止条件的适用范围。

关键词　个人占有、生产资料、雇佣劳动

<a id="marx-preface"></a>

### 《政治经济学批判·序言》

`marx-preface` · 延伸 · **待校读**

卡尔·马克思 · [中文马克思主义文库，中译网页本](<https://www.marxists.org/chinese/marx/06.htm>) · 1859 年序言，概述研究结果的长段，生产关系出现的条件

**新生产关系赖以存在的物质条件成熟，是其出现的必要条件，还是还足以保证立即出现？**

设物质条件在第一期成熟，新关系在第三期才出现，比较两种读法对第二期的判断。

关键词　生产力、生产关系、物质条件

<a id="marx-gotha"></a>

### 《哥达纲领批判》

`marx-gotha` · 延伸 · **待校读**

卡尔·马克思 · [中文马克思主义文库，中译网页本](<https://www.marxists.org/chinese/marx/marxist.org-chinese-marx-1875-4.htm>) · 第一部分第 3 项，扣除公共基金后按劳动分配的段落

**按同一尺度分配能否保证各家庭成员实际获得同量消费资料？**

两名劳动者提供等量劳动，扣除后各得相同份额，一人独居，另一人还要抚养两名孩子，比较按劳动者与按家庭人口计算的结果。

关键词　平等权利、劳动尺度、消费资料、分配

<a id="marx-anti-duhring"></a>

### 《反杜林论》

`marx-anti-duhring` · 延伸 · **待校读**

弗里德里希·恩格斯 · [Marxists Internet Archive 英译网页本](<https://www.marxists.org/archive/marx/works/1877/anti-duhring/ch09.htm>) · 第一编第十一章，自由与必然，论黑格尔之后转谈自然规律与实践的部分

**理解规律与有能力利用规律达到目的，在什么条件下会给出不同的自由判断？**

两人同样理解蒸汽膨胀规律，只有一人拥有可用的机器与燃料。分别判断两人的认识和实际调控能力。

关键词　自由、必然、认识、实践能力

---

请修改 [catalog](catalog) 或 [对读路线](research/routes.json)，再运行 `python scripts/phi.py build` 更新本页。
