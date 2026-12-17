# 哲学原典研究总览

[首页](README.md) · [AI 研究指南](research/README.md) · [跨体系对读](#routes) · [亚里士多德研究内容](research/aristotle.md) · [休谟研究内容](research/hume.md) · [笛卡尔研究内容](research/descartes.md) · [离线检索页](site/index.html)（下载后用浏览器打开）

> **哲学家声称能够从这些前提推出这个结论，他真的推出来了吗？**

<a id="findings"></a>

## 原典推理检验

**可定位的论证缺口** 46 · **机验反例** 49 · **未经证明的隐含前提** 26

仅计[逐项登记](research/findings.json)的发现，旧案例尚未全部回查。三项可重叠，作者自己提出的反例也可单列。机验覆盖形式推断，原文归因仍需复核。[统计口径](research/README.md#如何评价研究进度)

### Cristina Nencha《回应法恩的模态方案出了什么问题？》 · 第 5 节，初评 α 与 δ 后以 This initial analysis shows 起首的小结

前文认为 α 善于抵御反例却容易循环，δ 相反。小结保留抵御反例的判断，把另一项改成 α 不善避免特设而 δ 相反。　[原文](<https://academic.oup.com/analysis/article/86/1/92/8441972>) · [笔记](studies/analytic-nencha-criteria.md) · [单元](library/logic.md#analytic-nencha-criteria)（待独立复核）

- 论证缺口　四个方案可以都有独立动机，在避免特设上并列高评价。这仍不足以单独选出最佳方案，也保留前文关于循环和反例的全部高低判断，却使小结中 α 在避免特设上的低评价为假。
- 机验反例　[criterionCounterexample](LeanPhi/Nencha/Criteria.lean)
- 范围　仅检验刊出小结对前文评价的概括。第 6 节开头又讨论循环。是否笔误尚未判定，未据此否定作者的本质论立场。待独立复核。

### 亚里士多德《尼各马可伦理学（技艺与德性）》 · II.6，1106b8–16，从比较德性与技艺到断定德性的目标

各门技艺以适中为目标和标准，德性如同自然，比任何技艺更精确、更好，由此推到德性也以适中为目标。　[原文](<https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html>) · [笔记](studies/aristotle-virtue-aim.md) · [单元](#aristotle-virtue-aim)（待独立复核）

- 论证缺口　两个严格的程度比较均可成立，技艺的目标和作品标准也可以完全保留，却仍可改变德性是否以适中为目标。比较的两种属性没有限定第三种属性。
- 机验反例　[comparisonCounterexample](LeanPhi/Aristotle/VirtueAim.lean)
- 范围　只检验该条件句能否严格推出结论。若这是类比，反例只说明类比的限度。未检验 1106b16 起关于情感和行动的另一组理由。待独立复核。

### 亚里士多德《尼各马可伦理学》 · 《尼各马可伦理学》II.6，1106a26–b7，尤其是 1106b4–7 从训练实例到每个行家

由相对适量的定义和食量、跑步、摔跤的例子，转到每个行家都追求并选择相对于人的适中。　[原文](<https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html>) · [笔记](studies/aristotle-ethics.md) · [单元](#aristotle-ethics)（待独立复核）

- 论证缺口　即使三类训练的目标和选择全都合适，也未限定另一领域中行家的实际选择。相同的训练资料下，掌握合适速度的乐师既可选对，也可有意选快。
- 机验反例　[expertCounterexample](LeanPhi/Aristotle/RelativeMean.lean)
- 范围　只计从所列实例严格推出每位行家实际选择的读法。VI.5 讨论技艺中的有意出错。若 II.6 是概略说明、另提通则或限定成功施艺，偏例不构成反驳。配给六份的反推是作者已反驳的对象。与 A04 从技艺转向德性的推断分开，归因待复核。

### 亚里士多德《工具论·后分析篇（结果一定比原因更广吗）》 · 《后分析篇》II.17，99a30–37，尤其是 99a35–37 的“所以”与反问

若 99a32 的范围差只指 B 和每个 D 种，从凡 B 皆有 A、B 比各个 D 种更广、B 解释 D 的 A，推到 A 必须比 B 更广。　[原文](<https://aristotle.johnhboyer.com/APo/book/2/?loc=99a%3A36>) · [笔记](studies/aristotle-cause-extent.md) · [单元](#aristotle-cause-extent)（待独立复核）

- 论证缺口　B 可以恰好覆盖两个非空种的总体。即使只有 B 解释 A，二者仍可同范围。每个种之外另有 B，并不能提供一个有 A 而没有 B 的对象。
- 机验反例　[sameExtentCounterexample](LeanPhi/Aristotle/CauseExtent.lean)
- 范围　只计上述局部前提下的推导。Mure 将两项范围差都列为前提。若采该译或已给定另一种经互斥的原因有 A，反例不适用。解释方向独立于词项的范围。原文归因待复核。

### 亚里士多德《形而上学》 · 《形而上学》IV.4，1008b18–23，从择优到判断甜与不甜。对照 1008b12–18、23–27

认为一项较好而另一项不较好，避井、寻水、见人，并不对一切都同样看待，因而也必须认为一物是人、另一物不是人，一物甜、另一物不甜。　[原文](<https://classics.mit.edu/Aristotle/metaphysics.4.iv.html>) · [笔记](studies/aristotle-choice-taste.md) · [单元](#aristotle-choice-taste)（待独立复核）

- 论证缺口　即使承认好坏判断及人和非人的区分，饮水、见人和避井也没有给出哪一物被判为甜。有甜食而未尝，只判断过水和清汤不甜，可以保留全部实践理由且缺少肯定甜的判断。
- 机验反例　[tasteCounterexample](LeanPhi/Aristotle/ChoiceTaste.lean)
- 范围　只检验 1008b18–20 按字面要求两组实际判断的读法。若甜味只为举例，或仅要求一般辨别能力，反例不适用。段末至少对好坏有确定判断的结论仍成立。待独立复核。

### 亚里士多德《论天》 · 《论天》I.2，269a9–18 与 269a32–b2 对读，火向上见 269a24–26。参照 I.3，269b30–270a3

前段假定违背本性的运动与自然运动相反，每一运动只有一个相反者。后段用圆行对火、土违背本性，推出它对另一物体是自然的。　[原文](<https://classics.mit.edu/Aristotle/heavens.1.i.html>) · [笔记](studies/peripatetic-heavens.md) · [单元](library/classical.md#peripatetic-heavens)（待独立复核）

- 论证缺口　火自然向上，向上的相反者已有向下。若两段共用同一关系，则圆行也是向上的相反者，唯一性将迫使向下等于圆行。sharedMeaningConflict 证明冲突，otherBody 单独检验后段推断。
- 范围　限于把两个条件论证合用且不改变“违背本性”的意义与范围。只指实际运动或区分相反与非自然时可避免冲突。古代注释中已有相关争论。本项只计一处冲突，不计为反例。待独立复核。

### 龙树造、青目释《中论·观去来品》 · 《中论》第二品第 5 偈及释文，T30.1564.4a13–17

答者从据去法划定去时、去时中有去，得到二种去，下一偈以二去法为条件。　[原文](<https://zh.wikisource.org/wiki/中論_%28佛教%29/卷第一>) · [笔记](studies/madhyamaka-motion.md) · [单元](#madhyamaka-motion)（待独立复核）

- 论证缺口　两种描述各有实例，尚不能推出动作数为二。一次过桥可以既划出时段又发生在其中。
- 机验反例　[oneMoveCounterexample](LeanPhi/Madhyamaka/Motion.lean)
- 范围　仅检验从两种描述推到两个不同动作。若只区分说明方式，或论敌已规定两者互斥，此例不反驳该读法。待独立复核。

### 龙树造、青目释《中论·观去来品》 · 《中论》第二品第 6 偈及释文，T30.1564.4a18–22

答者由两个不同的去法及去法不能离开去者，推出两个去者。　[原文](<https://zh.wikisource.org/wiki/中論_%28佛教%29/卷第一>) · [笔记](studies/madhyamaka-motion.md) · [单元](#madhyamaka-motion)（待独立复核）

- 论证缺口　每个动作恰有一位行者，不能排除两个动作都由甲承担。第二步的反例直接承认有两个动作。
- 机验反例　[sharedWalkerCounterexample](LeanPhi/Madhyamaka/Motion.lean)
- 范围　按自然人数行者。若 4a21 已明说一人不得有二去，或按动作区分行者身份，该例不适用。待独立复核。

### 伊曼努尔·康德《道德形而上学奠基》 · AA IV 422.31–36，借款例的普遍化到无人相信

设想人人在自认为陷入困境时都可以作虚假许诺，由此断言听者不会相信这种承诺。　[原文](<https://korpora.org/kant/aa04/422.html>) · [笔记](studies/kant-promise.md) · [单元](#kant-groundwork)（待独立复核）

- 论证缺口　即使人人遵守准则，听者也知道规则，他仍可能把同样说会还钱的困境者当成普通借款人，相信其有意履行并放贷。
- 机验反例　[countermodel](LeanPhi/Kant/Promise.lean)
- 范围　只检查第二章的条件准则与意图信念。第一章 403.15–17 另提轻率相信和回敬。未处理制度性许诺是否可能。

### 笛卡尔《谈谈方法第五部分（言语与理性）》 · 《谈谈方法》第五部分，自动机之后，模仿声音、手势与同种差异一段。对读第一部分关于理性作为种差的说明

动物不能有意表意，同种训练表现却有高低。既然表意只需很少理性，便判断它们全无理性。　[原文](<https://fr.wikisource.org/wiki/Discours_de_la_m%C3%A9thode_%28%C3%A9d._Cousin%29/Cinqui%C3%A8me_partie>) · [笔记](studies/descartes-speech.md) · [单元](#descartes-speech)（待独立复核）

- 论证缺口　即使把训练表现的差别归给理性，两个正程度仍可同在表意门槛以下。人都过线，一个能发音的动物仍不过线，一个不能发音的人仍能表意。
- 机验反例　[belowThreshold](LeanPhi/Descartes/Speech.lean)
- 未经证明的隐含前提　即使本性不同，只要同种中有一个具有正程度的理性，就至少有一个达到表意所需程度。
- 范围　只查以程度差推全无的必然性。作者另谈灵魂本性不同。若预先采纳只有人有且不可分的种差，或只谈可能性大小，就不能用这个模型反驳。待独立复核。

### 笛卡尔《哲学原理第二部（第六条碰撞规则）》 · 《哲学原理》第二部 §51 法文增释，AT IX-2 第 92 页。拉丁文 AT VIII-1 第 69 页给出数值

入射者四级，受撞者等大静止。以两球等大且无偏向的理由，把可转移的两级平分，推出传一级并以三级反弹。　[原文](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_9/Texte_entier>) · [笔记](studies/descartes-impact.md) · [单元](#descartes-impact)（待独立复核）

- 论证缺口　若只要求两球互换名字后预测相应交换，入射者反弹三点五级、另一球取得半级也保留总量、部分推动和部分反弹。物体的名称互换不保证两种效果等量。
- 机验反例　[alternative](LeanPhi/Descartes/Impact.lean)
- 范围　限理想的孤立硬球，固定作用方向。若无偏已经指两种效果本身可互换且取值唯一，原数值成立。作者明说均分，此项不另计隐含前提。待独立复核。

### 笛卡尔《论灵魂的激情第一部（训练与支配）》 · 《论灵魂的激情》第一部 §50 末。对读 §§45–46、148、211

由动物能受训练，且人可以做得更好，推及即使最弱的人也能学会支配全部激情。　[原文](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Premi%C3%A8re_partie>) · [笔记](studies/descartes-training.md) · [单元](#descartes-training)（待独立复核）

- 论证缺口　即使猎犬两项都能练成，普通人也能，较弱者每项分别都能学会，仍可能换练下一项就不能保留上一项，因而没有一套兼得两项的训练结果。
- 机验反例　[interference](LeanPhi/Descartes/Training.lean)
- 未经证明的隐含前提　对同一人，分别可练成的两项能力可以保留在同一个训练结果中。多于两项时还需另查整体相容。
- 范围　把做得更好读作单项更易训练，把支配全部读作同一人保有一套可在不同场合调用的能力。若前提已经保证兼得，或结论只要求逐次重练，本例失效。待独立复核。

### 笛卡尔《第六沉思（看不出部分与不可分）》 · 《第六沉思》§19，AT VII 85–86，另参《提要》§2 和《第五组答辩》AT VII 390

反省时辨不出心灵的部分，同一心灵行使各种机能，损失肢体也不损失心灵的一部分。由此断定心灵根本不可分。　[原文](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) · [笔记](studies/descartes-parts.md) · [单元](#descartes-parts)（待独立复核）

- 论证缺口　若整全只指主体统一，还可有一种既不按肢体、也不按机能划分的内部构成，反省辨认不出它。两个模型对前三项完全一致，只有一个不可分。
- 机验反例　[hiddenCut](LeanPhi/Descartes/Parts.lean)
- 未经证明的隐含前提　若心灵有任何可行的划分，就至少能在这里的反省中分辨出一种。已知一种也辨不出时，这一条件与不可分等强。
- 范围　只查以主体统一解释整全时从反省到不可分的一步。直接确知绝对单纯会排除这对模型。§9 的分离证明及 §19 直接比较可辨性的读法另查。待独立复核。

### 笛卡尔《第一组答辩（保存他者与自存）》 · 《第一组答辩》AT VII 111，第 9–19 行，尤其第 15–19 行。对读《第二组答辩》公理 VIII、IX

从保存者有足够力量维持一个在它之外的事物，推到它更能凭自己的力量维持自己，因而无须再问第二个原因。　[原文](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/141>) · [笔记](studies/descartes-keeper.md) · [单元](#descartes-keeper)（待独立复核）

- 论证缺口　即使承认所有单项属性都较实体容易，仍未比较两个实体。乙能保存甲，自己却须由丙保存。丙自存，因而追问会终止，但第一步还没有到头。
- 机验反例　[middleCounterexample](LeanPhi/Descartes/Keeper.lean)
- 未经证明的隐含前提　若只靠公理 VIII，且严格较易关系可传递，要对所有遵守该规则的能力保证此步，保存乙自身须比保存甲容易。若另按统一能力上限判定，则只需不更难。
- 范围　只检验“更能”的难易理由。接受这句话本身为独立原则时，D03A 的一步推论成立。若证明保存者拥有上帝专属的创造力，本例就会被排除。待独立复核。

### 笛卡尔《第二组答辩（保存我的原因与它自己的完满性）》 · 《第二组答辩》几何式陈述，命题三末段，AT VII 168–169。对读公理 VII–IX 及谈话记录 AT V 154–155

由乙有能力保存我，诉诸公理 VIII、IX，推到它有能力把所认识而缺少的完满性给乙自己。　[原文](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_secondes_objections>) · [笔记](studies/descartes-perfections.md) · [单元](#descartes-perfections)（待独立复核）

- 论证缺口　按同一实体读法，只知把单项属性赋予乙比保存乙容易。保存我与赋予乙并未得到比较。若乙能保存我而不能把这一项给自己，公理 VII 也不排除仍然缺少。
- 机验反例　[narrowCounterexample](LeanPhi/Descartes/Perfections.lean)
- 未经证明的隐含前提　若只从难到易并要求这一步对所有合规则的能力都成立，把这一项完满性给乙自己，须比维持我存在更容易。这项比较不同于 D03B 中维持两个实体的比较。
- 范围　谈话记录支持同一实体的限制。命题三开头的能力推理仍成立。若允许把任一实体与任一单项属性比较，末段也成立。这里只检验该处明引的能力规则。待独立复核。

### 笛卡尔《第一哲学沉思集·第三沉思（此刻的保存者）》 · 《第三沉思》§33 末至 §34，AT VII 49–50。对读《第一组答辩》AT VII 111

从每层都有当下的保存者且原因的实在性至少与结果一样多，推到沿这条依赖关系追问必能到达自存者。　[原文](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>) · [笔记](studies/descartes-conservation.md) · [单元](#descartes-conservation)（待独立复核）

- 论证缺口　各层同时成立、每次都能找到不同的合格保存者、路径没有循环，仍不保证追问会停。即使 0 自存，由 1 依次追到 2、3、… 也不会遇到它。
- 机验反例　[presentCounterexample](LeanPhi/Descartes/Conservation.lean)
- 范围　只检验终止断言的所给理由。若直接接受 §34 的终止断言，余下的推导成立。《第一组答辩》另加能保存他物就能自存，足以在一步内终止。没有反驳上帝存在。待独立复核。

### 笛卡尔《第一哲学沉思集·第一沉思（梦醒的标志）》 · 《第一沉思》§5 末，AT VII 19，第 7–22 行

从回忆过去在梦中被相似的想法骗过，推到从来不能凭确切标志分辨梦醒。　[原文](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_I>) · [笔记](studies/descartes-waking-signs.md) · [单元](#descartes-waking-signs)（待独立复核）

- 论证缺口　只要有一对经历线索完全相同，就能排除每次都能分对的规则。但即使每一项线索都曾入梦，也没有排除两项同时出现足以在这一次确认清醒。
- 机验反例　[pastCounterexample](LeanPhi/Descartes/WakingSigns.lean)
- 未经证明的隐含前提　在醒睡二分且能穷查记录的范围内，每次清醒的全部可用线索都须能在同一个梦里一起重现。
- 范围　仅检验“从无一次能确认清醒”的读法。若 §5 开头已经承诺每次都可整组重现，或目标只是获得暂缓同意的理由，反例不适用。待独立复核。

### 墨家《墨子·大取（取大、取小与不得已）》 · 第四十四篇论权后断指存腕的两种归类，与论求后取大非不得已、取小不得已的两句合读

把后文对取大和取小的两项判断，分别用于前文同一次断指存腕的选择。　[原文](<https://zh.wikisource.org/zh-hans/墨子/大取>) · [笔记](studies/mozi-daqu-necessity.md) · [单元](#mozi-daqu-necessity)（待独立复核）

- 论证缺口　取大推出不出于不得已，取小推出出于不得已。若两类都包含保腕，四项不能同真。wristConflict 给出冲突，deletionWitnesses 证明逐项撤去后其余三项均能同真。
- 范围　只在前后共用分类、同一选择且后两句逐例适用时成立。否定一概受迫或把后文取大限于新得均可避免冲突，需独立校读。四个删项模型不保留全部前提，不计为反例。M10 的两个比较基准可以并存。

### 墨家《墨子·非攻上》 · 第十七篇第二段，从一人例推到十人、百人

由亏人越多、罪越重和杀一人有一死罪，推到十人恰有十项、百人恰有百项死罪。　[原文](<https://zh.wikisource.org/zh-hans/墨子/非攻上>) · [笔记](studies/mozi-feigong.md) · [单元](#mozi-feigong)（待独立复核）

- 论证缺口　即使死罪项数随正人数严格递增，也只保证下界。人数平方满足一人的基准和全部排序，在十人和百人处都超过确数。
- 机验反例　[squareCounterexample](LeanPhi/Mozi/Feigong.lean)
- 未经证明的隐含前提　在上述整数计数下，从一人至百人，每增加一位受害者，死罪项数至多增一。必要性见 totalsIffStepCap。
- 范围　仅检验由排序和一人基准推出确数的读法。若逐人计罪已是约定，或原句只给下界，反例不适用。未否定攻国不义。

### 墨家《墨子·兼爱中（诸侯与野战）》 · 第十五篇首段，诸侯不惮举国进攻的说明到是故句中的必野战

国与国相攻起于不相爱。只爱本国的诸侯不惮进攻。由此断定诸侯不相爱就必有野战。　[原文](<https://zh.wikisource.org/zh-hans/墨子/兼愛中>) · [笔记](studies/mozi-jianai-battle.md) · [单元](#mozi-jianai-battle)（待独立复核）

- 论证缺口　即使双方都只顾本国，仍可不惮动兵而达成和议。即使已发动攻伐，也可只有攻城而无野战。两模型分别保留另一步，次段相爱不野战在两者中均成立。
- 机验反例　[pactCounterexample](LeanPhi/Mozi/JianaiBattle.lean)
- 机验反例　[siegeCounterexample](LeanPhi/Mozi/JianaiBattle.lean)
- 未经证明的隐含前提　在诸侯互不关爱的情形下，不惮动兵就至少会实际进攻一次。必要性与范围见 claimIffTwoSteps 的第一项。
- 未经证明的隐含前提　凡有攻国，这段关系中至少会有一次野外交战。限于攻国均起于不相爱且野战属攻伐的读法，见 claimIffTwoSteps 的第二项。
- 范围　限于不惮指态度、野战指攻伐中的野外交战、必指无例外。若不惮已指实际举兵，或野战泛指攻国，对应的反例和条件应撤下。上篇相恶则乱只要推出攻国便有一条依据。

### 墨家《墨子·兼爱中（兼爱何难）》 · 第十五篇答士君子以兼为难的异议，三例前后两次以何难作结的反问

君主提倡时，众人能做公认的难事，爱人利人也会得到回应。由此反问行兼有什么难处。　[原文](<https://zh.wikisource.org/zh-hans/墨子/兼愛中>) · [笔记](studies/mozi-jianai-ease.md) · [单元](#mozi-jianai-ease)（待独立复核）

- 论证缺口　即使每个人所得的回助都能减轻负担，剩下的活也可能比每项难事轻、比平常轻松能做的量重。能做到和比较轻仍未排除人人都费力。
- 机验反例　[effortCounterexample](LeanPhi/Mozi/JianaiEase.lean)
- 范围　只检验难指费力、反问要求排除困难的读法。若只求可行，逐人同尺度比较就足够。没有把下篇的易为当作中篇的依据，未检验奖惩或未推行的原因。回助量的界限仅是模型内换算。

### 墨家《墨子·兼爱下（孝子的回报）》 · 第十六篇答孝子为亲打算，善待和恶待的设问之后断言必先爱利人之亲，随后援引《大雅》

由两种做法的比较和施德有报，推到要得到惠及自己双亲的回报，就必须先爱利他人的双亲。　[原文](<https://zh.wikisource.org/zh-hans/墨子/兼愛下>) · [笔记](studies/mozi-jianai-parents.md) · [单元](#mozi-jianai-parents)（待独立复核）

- 论证缺口　只在原问两项中选择，排除恶待即可。若要涵盖其他做法，甲只救了乙，乙报答甲并给甲亲送药，仍有先前的善行，却没有先爱利乙亲。
- 机验反例　[rescueCounterexample](LeanPhi/Mozi/JianaiParents.lean)
- 未经证明的隐含前提　仅曾救助对方本人，未曾善待或恶待他人双亲时，不能换来对方为报恩而照料我的双亲。限于三项且排除恶待得善报时，这项条件也充分，见 necessityIffExclusion。
- 范围　限于必先指必要条件且报允许惠及施助者双亲。若只劝人在两项中择优，或报限于对双方双亲的同类照料，则撤去这一缺口。引诗所述的正向回报已保留。

### 墨家《墨子·兼爱上（交相恶则乱）》 · 第十四篇，从第二、三段的乱源总括和兼爱设问到末段后一判断

各乱事皆起于不相爱，兼相爱可以排除诸乱。末段再判定交相恶则乱。　[原文](<https://zh.wikisource.org/zh-hans/墨子/兼愛上>) · [笔记](studies/mozi-jianai-hatred.md) · [单元](#mozi-jianai-hatred)（待独立复核）

- 论证缺口　即使相恶使各类关系都缺少关爱，有了乱事的必要条件也未必有乱事。保留六类乱事、兼爱而治以及相恶而乱的实例，仍可另有相恶却克制的一行。
- 机验反例　[hatredCounterexample](LeanPhi/Mozi/JianaiOrder.lean)
- 范围　限于上篇的故字解释所举乱事、相恶指敌意而慈孝按行为判定。若故字给出普遍充分条件、相恶已包含失慈，或采用中篇不相爱必交战的条件，须重新判断。原文归因待独立复核。

### 墨家《墨子·非命上（义人与治世）》 · 举汤和文王后重申义人在上则天下必治

以两位义人施政获支持、王天下的事迹，说明义人当政必有治世。　[原文](<https://zh.wikisource.org/zh-hans/墨子/非命上>) · [笔记](studies/mozi-feiming-order.md) · [单元](#mozi-feiming-order)（待独立复核）

- 论证缺口　承认两次都治，保持两例的一切正面判断不动，另一次义人在位的情境仍可未治。存在实例不足以保证全称判断。
- 机验反例　[orderCounterexample](LeanPhi/Mozi/Feiming.lean)
- 范围　只查两例能否演绎地保证无例外。第三种情境是逻辑见证，未断言历史上发生过。经验支持与后文赏罚机制另查。

### 休谟《人性论·第三卷·道德区分》 · T 2.3.3.4，SBN 415，循 T 3.1.1.8 注 67 回查理性的职权

从理性实际只能辅助激情，过渡到只有辅助才是理性正当的实践职能。　[原文](<https://davidhume.org/texts/t/3/1/1#27>) · [笔记](studies/hume-ought.md) · [单元](#hume-ought)（待独立复核）

- 论证缺口　若“应当”限定正当职权，实际能做什么仍未决定获准做什么。两种制度都承认理性可以辅助且不能独立主导，只有一种不许可独立主导。
- 机验反例　[officeCounterexample](LeanPhi/Hume/Ought.lean)
- 未经证明的隐含前提　在辅助可行而独立主导不可行的两种实践职能中，获准担任某一职能要求理性实际有能力履行它。
- 范围　只检验职权许可的读法。若只是重述功能或职权概念已排除做不到的事，反例不适用。未断定两卷矛盾。第 27 段省略理由、还书和账目例均未另计。

### 休谟《道德原则研究》 · M 3.2–3，SBN 183–184，普遍丰裕与正义的全部用途

一切外物都能立即等值替换，因而不必为避免取物损失划分财产，进而断定正义完全无用。　[原文](<https://davidhume.org/texts/m/3#3>) · [笔记](studies/hume-justice.md) · [单元](#hume-justice)（待独立复核）

- 论证缺口　取物不造成损失，未必已经有可靠的合作保证。两人可以完全不缺乐器、乐谱和场地，仍从遵守约定、共同演奏中获益。附录三第 7 段把守诺列为正义的一部分。
- 机验反例　[abundanceCounterexample](LeanPhi/Hume/Justice.lean)
- 未经证明的隐含前提　在合奏模型中，要由外物充分丰裕排除守诺的额外效用，还须保证没有守诺惯例时也已有同等的合作保障。
- 范围　限于丰裕只保证外物可得且正义包含守诺的读法。若连对方赴约都已普遍保证，或只断定财产划分无用，反例不适用。

### 休谟《人性论·第三卷·道德辨别能力与循环指控》 · T 3.1.1.25，SBN 467–468，对辨别能力答辩的循环指控

从正确辨认过错要求过错先已存在，断定按辨别能力区分义务适用的答辩循环。　[原文](<https://davidhume.org/texts/t/3/1/1#25>) · [笔记](studies/hume-duty-circle.md) · [单元](#hume-duty-circle)（待独立复核）

- 论证缺口　一般辨别能力可以独立认定。由能力到义务适用，再到实际辨认，没有一条边返回起点。另加相同关系足以决定所有主体的义务会产生前提冲突，但冲突本身没有给出回路。
- 机验反例　[capacityCounterexample](LeanPhi/Hume/Circles.lean)
- 未经证明的隐含前提　义务成立的依据链必须返回这项义务本身。在所列三节点中，要么能力认定已用到它，要么以已正确辨认它作为它成立的依据。
- 范围　只检验休谟的循环指控。若认定的是辨认这项真实过错的特定能力，且认定本身预设此项过错，指控成立。未判定道德的来源。

### 休谟《人类理解研究·一次与一百次》 · E 4.20，SBN 36，从理性形成预期到初见一次即同样完善

若结论由推理形成，休谟认为一次观察就应与一百次同样的观察给出同样完善的结论。　[原文](<https://davidhume.org/texts/e/4#20>) · [笔记](studies/hume-repetition.md) · [单元](#hume-repetition)（待独立复核）

- 论证缺口　同值的新记录仍可排除不同的候选。目标和推理规则固定时，第 101 次成功的条件概率可以从 5/6 升高，且仍有失败的可能。
- 机验反例　[oneVsHundred](LeanPhi/Hume/Repetition.lean)
- 未经证明的隐含前提　在等可能候选的有限计数模型中，要维持支持度不变，新增记录须按相同比例保留支持成功和失败的两类候选。
- 范围　限于把“完善”理解为把握程度、允许已知抽签机制的读法。若只说推理有效性不变，反例不适用。没有据此证明自然齐一性或否定 E 4.19。

### 休谟《人性论·第一卷·必然联系》 · T 1.3.14.33，SBN 171，第二条推论

对象是否恒常结合、心灵是否形成预期各有两种可能，由此断言偶然与绝对必然之间没有中间情形。　[原文](<https://davidhume.org/texts/t/1/3/14#33>) · [笔记](studies/hume-causation.md) · [单元](#hume-causation)（待独立复核）

- 论证缺口　两次排中没有排除两项不同步。面对同一稳定规律，初见者尚无预期而熟手已有预期。
- 机验反例　[trainingCounterexample](LeanPhi/Hume/Necessity.lean)
- 未经证明的隐含前提　即使承认没有结合就没有预期，仍须证明凡有恒常结合，所指的观察者当时就一定已形成预期。
- 范围　按偶然要求两项皆无、预期针对具体观察者的读法。若偶然只是两项不兼具，二分成立。未把预期强弱当成必然的新种类。

### 休谟《人性论·第一卷·判断因果的第五条规则》 · T 1.3.15.6–7，SBN 173–174，第四条规则到第五条规则

由相同效果指向同类原因，转到把效果归于我们已经发现的共同性质。　[原文](<https://davidhume.org/texts/t/1/3/15#7>) · [笔记](studies/hume-common-quality.md) · [单元](#hume-common-quality)（待独立复核）

- 论证缺口　同一类内芯稳定产生同一音高，但每张高音卡都有同面低音卡。任何覆盖全部高音卡的图案条件也覆盖全部低音卡。
- 机验反例　[cardCounterexample](LeanPhi/Hume/CommonQuality.lean)
- 未经证明的隐含前提　要凭已知性质至少排除一个不同结果的事例，须有一个对照的已知特征组合在全部目标事例中都没有出现。
- 范围　固定读卡器，归因至少要能说明一次高低音之别。只检验凭已有发现作归因的读法。第 11 段要求继续试验，仍有可能找到内芯。两两相似的检验共用这一模型。

### 休谟《人类理解研究·因果定义中的改述》 · E 7.29，第一项因果定义中的“换句话说”

从本次甲后有乙、同类甲之后总有同类乙，改述为若无这次甲便不会有这次乙。　[原文](<https://davidhume.org/texts/e/7#29>) · [笔记](studies/hume-dependence.md) · [单元](#hume-dependence)（待独立复核）

- 论证缺口　有甲时的规律没有排除撤去甲后乙仍发生。反向也不成立，本次不可少的条件在另一背景中未必足够。
- 机验反例　[forwardCounterexample](LeanPhi/Hume/CausalInference.lean)
- 机验反例　[reverseCounterexample](LeanPhi/Hume/CausalInference.lean)
- 未经证明的隐含前提　正向须排除其他独立点灯的途径。已知无脉冲也无提示音时灯灭，须说明消音后单有脉冲也不能点灯。
- 未经证明的隐含前提　反向须说明提示音在其他同类事例中也足以点灯，即撤去背景脉冲仍会亮。
- 范围　固定背景撤去本次甲，同类按事件种类划分。若只比较相同背景，正向仍失败，反向在这个模型中成立。两条未证条件限于原先的比较范围。待独立复核。

### 休谟《人性论·第一卷·观念的起源》 · T 1.1.1.7、10，作者自举的缺色例

严格命题要求简单观念首次出现前已有对应印象。若观察者成功补出从未见过的蓝色调，此要求失败。　[原文](<https://davidhume.org/texts/t/1/1/1>) · [笔记](studies/hume-impressions.md) · [单元](#hume-impressions)（待独立复核）

- 机验反例　[compareTrials](LeanPhi/Hume/MissingShade.lean)
- 范围　仅反驳无例外的全称形式。休谟自己承认例外，不另计论证缺口，也没有证明实际补色能力。

### 休谟《宗教的自然史·信仰的保存》 · N 1.7–8，Bea 36 起

保存比创立容易，同一理由能维持信仰，由此排除大众后来弃一神而信多神。　[原文](<https://davidhume.org/texts/n/1#7>) · [笔记](studies/hume-preservation.md) · [单元](#hume-preservation)（待独立复核）

- 论证缺口　证明和注意能力始终可得，实际投入仍可降到维持所需的量以下。
- 机验反例　[lapse](LeanPhi/Hume/Preservation.lean)
- 范围　限第 7 段的能力到必然性。第 8 段的保证已明说，未计为隐含前提。

### 休谟《论灵魂不朽·生前与死后的切身关系》 · IS 6，Mil 592 末句

承认同一灵魂生前已存在，若先前状态与我无涉，便推后来也无涉。　[原文](<https://davidhume.org/texts/is#6>) · [笔记](studies/hume-beforebirth.md) · [单元](#hume-beforebirth)（待独立复核）

- 论证缺口　存在没有中断，传递记忆的条件却可以只在出生时中断。
- 机验反例　[asymmetricTrace](LeanPhi/Hume/Concern.lean)
- 未经证明的隐含前提　凡能连接现生与死后的心理延续，也应能连接生前与现生。
- 范围　限“关乎”指相邻阶段的心理延续。让出不朽者先存的推断，不判定有无来生。

### 休谟《英国史·不列颠部族与首领的权力》 · H 1.3 首句

部族尚武，财产只有武器和牲畜，又已喜爱自由，因而首领不可能确立专制权力。　[原文](<https://davidhume.org/texts/h/1#3>) · [笔记](studies/hume-chiefs.md) · [单元](#hume-chiefs)（待独立复核）

- 论证缺口　两派各有 2 份武力，卫队有 3 份。两派能联合才会在同一场对抗中占优。
- 机验反例　[separated](LeanPhi/Hume/Chiefs.lean)
- 未经证明的隐含前提　首领每次施压时，反抗者都能及时动员足以阻止强制的力量。
- 范围　限直接强制与“不可能”的强读法，不估算古代政体的实际分布。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.1 D3、D5 → 实体本性在先

样态通过实体构想，实体无需他物，因而实体在本性上先于样态。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　D5 没有明说这种构想不可替代。即便概念依赖单向成立，仍能反转独立的本性优先关系。
- 机验反例　[withoutNecessity](LeanPhi/Spinoza/E1P1.lean)
- 机验反例　[withoutPriorityBridge](LeanPhi/Spinoza/E1P1.lean)
- 范围　两个模型都保留一个实体及其样态。只计算同一处证明，区分两种关系取值。

### 斯宾诺莎《伦理学·第一部（属性和共同内容）》 · I.2 D3 → 无共同之处

两个实体各自独立、属性不交，据此断定没有任何共同的概念内容。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/spinoza-e1p02-08.md) · [单元](#spinoza-ethics-i2)（待独立复核）

- 论证缺口　概念不依赖彼此仍可共享一般内容。取甲只有属性 a，乙只有 b，二者的概念内容都含 a 和 b。
- 机验反例　[disjointButCommon](LeanPhi/Spinoza/E1Tests.lean)
- 范围　采用广义共同内容。若共同之处仅指共享属性，则前件已经给出结论。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.7 由 I.6 推论转入自因的一句

排除外在产生者后直接断言实体自因，再引用 D1。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　令一个实体无外因且非自因，其本质也不蕴含存在。D1 双向成立，外因仍被排除。
- 机验反例　[noCauseAtAll](LeanPhi/Spinoza/E1Tests.lean)
- 未经证明的隐含前提　在此步，实体不能既没有外在产生者又非自因。
- 范围　只检验 I.6 推论和 D1。I.8 附释二第 III、IV 点后来讨论了因由穷尽，不能说全书未提。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.9 证明只引 D4

从属性的识别条件，推出实在性越多的事物有越多属性。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　令两物的属性与理智所见完全相同，只有一方多一个实在方面。D4 仍成立。
- 机验反例　[d4WithoutComparison](LeanPhi/Spinoza/E1P09_16.lean)
- 范围　两处的“更多”按严格包含检验。未断定实在性只有这一个度量。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.10 D4 引至 D3 后的主语变化

实体经自身构想，构成其本质的每个属性也应经自身构想。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　一个实体可以不依赖别物，而其一个属性须借另一个属性构想。D3、D4 没有排除这种依赖。
- 机验反例　[Test.withoutTransfer](LeanPhi/Spinoza/E1P09_16.lean)
- 范围　把属性和实体分别作构想对象。若二者的构想按定义不可分，需要重查。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.11 首证末句，A7 与 I.7

由不能构想神不存在，推出神在所有情境中存在。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　一个情境中神存在，另一情境中缺席，缺席不可构想。D6 局部描述、A7 和 I.7 仍成立。
- 机验反例　[Test.withoutImagination](LeanPhi/Spinoza/E1P09_16.lean)
- 未经证明的隐含前提　若有情境使该候选神缺席，就可以构想其不存在。
- 范围　限于区分可构想性和情境必然性的读法，另两条证明不在此列。

### 斯宾诺莎《伦理学·第一部（命题十一的另证）》 · I.11 第二段 Aliter，从只有有限者的归谬到一无所有或绝对无限者必然存在

排除必然存在者全都有限，再由我们存在，推出绝对无限者必然存在。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/spinoza-s04.md) · [单元](#spinoza-aliter)（待独立复核）

- 论证缺口　在 D2 的有限性读法下，必然存在的实体 k 可以不受同类限制却只有一个属性。有限样态确有实例，k 在两个情境都存在，符合完整神性描述的候选项却都不出现。
- 机验反例　[countermodel](LeanPhi/Spinoza/AliterPower.lean)
- 范围　仅检验第二段另证的分类步骤。采用同情境的 I.5，区分本质判断与情境存在。若有限者覆盖一切非绝对无限者，或能独立证明神至少出现一次，该反例不适用。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.20 证明末句，同一组属性到同一内容

依 I.19、D8、D4，同一组属性表达存在和本质，进而认定二者同一。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　令同一属性表达两项不同内容，即使保留表达闭包也无法排除内容有别。
- 机验反例　[sameExpressionDifferentContents](LeanPhi/Spinoza/E1P17_26.lean)
- 未经证明的隐含前提　神的存在与本质若由完全相同的属性表达，就不能是两项可区分的内容。
- 范围　以表达关系检验该步。“构成”若另有更强的同一性条件须再查。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.25 正证中援引 A4 的一步

假设神并非本质因，随即说事物本质可脱离神构想，再以 I.15 导出矛盾。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　A4 给 C → N，不能由 ¬C 得到 ¬N。产物的本质需要通过神构想，神可为其存在因而非本质因。
- 机验反例　[dependenceWithoutCause](LeanPhi/Spinoza/E1P17_26.lean)
- 未经证明的隐含前提　对于该本质，若神不是它的原因，构想它就不需要神。
- 范围　仅检验正证。I.15 已让步至本质层面。I.25 附释援引 I.16 的路线另查。两条新增否定定理复用此例。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.34 I.11、I.16 及推论到原理同一

自身与万物由神的本质而来，因此神的能力与本质是同一原理。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　就算两种原理给出相同的所有结果，仍可有两个不同的原理。
- 机验反例　[distinctGrounds](LeanPhi/Spinoza/E1P27_36.lean)
- 未经证明的隐含前提　在神的能力与本质这一对原理上，产生结果的范围足以判别原理同一性。
- 范围　检验把同一读作对象相等的步骤。只谈结果相同时成立。

### 斯宾诺莎《伦理学·第一部（论证逐步复查）》 · I.36 证明末句从 I.16 到个体作用

每物表达神的能力，且整体有无限多种结果，由此推到每物各有结果。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · [笔记](studies/argument-audit.md) · [单元](#spinoza-argument-audit)（待独立复核）

- 论证缺口　让甲乙都表达同一能力，方式 n 对应结果 n。甲产生全部结果而乙没有结果。整体的无限与覆盖均保留。
- 机验反例　[noIndividualEffect](LeanPhi/Spinoza/ArgumentAudit.lean)
- 机验反例　[countermodel](LeanPhi/Spinoza/EffectGap.lean)
- 范围　S07 只取 I.25 推论、I.34、I.16。S08 另在 Joint 开篇与 I.1–35 下允许任意正长度有限因果路径，间接无限样态和有限端点均无出边。两种模型同查 I.36 末句。

### 斯宾诺莎《伦理学·第二部》 · II.7 证明由 I.A4 到两种联系相同

每个结果的观念依赖对原因的认识，由此断言观念与事物的次序和联系相同。　[原文](<https://la.wikisource.org/wiki/Ethica/Pars_secunda_-_De_natura_et_origine_mentis>) · [笔记](studies/spinoza-idea-order.md) · [单元](#spinoza-ethics-2)（待独立复核）

- 论证缺口　事物侧有甲到乙，观念侧另有丙到乙。两个严格偏序满足前向依赖和涉及，却无法一一配成同一关系。
- 机验反例　[countermodel](LeanPhi/Spinoza/IdeaOrder.lean)
- 未经证明的隐含前提　若乙的观念以这里的意义依赖甲的观念，事物甲和乙之间也必有相应的因果联系。
- 范围　限明引和逐对双向一致的读法。前向保持可证。附释的一物两种表达另作检验。

## 书目与研究阶段

收录 **16 个分区、141 个哲学体系与专题、1371 个选读单元**。每项追踪一个问题，同一部书可有多条记录。分区方便查找，传统之间可以交叉。

**待校读** 1287 · **待形式化** 0 · **待独立复核** 84 · **已复核** 0

**原文、译本或选集** 1228 · **出版或馆藏记录** 74 · **书目检索** 69

待校读项只列研究目标，版本、译名和篇章需在研读时复核。书目检索和出版记录用于寻书，全文可能需要另行获取。星级仅沿用首批选题表。有 Lean 证据的单元仍需核对解释。[构建记录](https://github.com/rravvenu-bot/Lean-PHI/actions/workflows/lean.yml)

## 按分区查找

| 分区 | 体系与专题 | 单元 |
| --- | ---: | ---: |
| [先秦诸子与经传](#area-china) | 12 | 109 |
| [两汉至清代的经学、玄学与理学](#area-dynasties) | 10 | 96 |
| [近现代中国、朝鲜半岛、日本与东南亚](#area-east-asia) | 9 | 99 |
| [南亚诸学派与近现代印度](#area-india) | 9 | 65 |
| [佛教经论与跨地域传承](#area-buddhism) | 13 | 99 |
| [两河、古埃及、伊朗与犹太及伊斯兰思想](#area-west-asia) | 7 | 59 |
| [古希腊与罗马](#area-classical) | 12 | 162 |
| [教父、中世纪、文艺复兴与宗教改革](#area-medieval) | 7 | 93 |
| [欧洲近代理性主义、经验主义与启蒙](#area-early-modern) | 14 | 172 |
| [德国古典哲学与十九世纪思潮](#area-nineteenth) | 15 | 148 |
| [马克思主义与批判理论](#area-marxism) | 4 | 37 |
| [现象学、存在哲学、解释学与结构主义](#area-continental) | 6 | 40 |
| [逻辑、分析哲学与实用主义](#area-logic) | 5 | 46 |
| [科学哲学、心灵与人文科学](#area-science) | 6 | 43 |
| [伦理、政治、法律与艺术](#area-society) | 7 | 58 |
| [非洲、美洲、加勒比与大洋洲](#area-world) | 5 | 45 |

<a id="area-china"></a>

## 先秦诸子与经传

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [易学、诗书与礼经](library/china.md#classics) | [《周易》](library/china.md#classics-qian)、[《尚书》](library/china.md#classics-hongfan)、[《诗经》](library/china.md#classics-guanju)、[《周礼》](library/china.md#classics-offices)、[《仪礼》](library/china.md#classics-cap)、[《礼记》](library/china.md#classics-liji) | 13 | 0 |
| [春秋三传与国语](library/china.md#annals) | [《春秋公羊传》](library/china.md#annals-gongyang)、[《春秋谷梁传》](library/china.md#annals-guliang)、[《左传》](library/china.md#annals-zuo)、[《国语》](library/china.md#annals-guoyu) | 4 | 0 |
| [孔门与早期儒家](library/china.md#confucian) | [《论语》](library/china.md#confucian-learning)、[《礼记》](library/china.md#confucian-great)、[《孝经》](library/china.md#confucian-filial) | 9 | 0 |
| [孟子与思孟传统](library/china.md#mencius) | [《孟子》](library/china.md#mencius-benefit) | 7 | 0 |
| [荀子与礼法儒学](library/china.md#xunzi) | [《荀子》](library/china.md#xunzi-learning) | 8 | 0 |
| [墨家](#mozi) | [《小取》](#mozi-xiaoqu)、[《大取》](#mozi-daqu)、[《墨经》](#mozi-jing-shang)、[《兼爱上》](#mozi-jianai)、[《兼爱中》](#mozi-jianai-battle)、[《兼爱下》](#mozi-jianai-parents)、[《非攻上》](#mozi-feigong)、[《非命上》](#mozi-feiming) | 17 | 14 |
| [名家](#names) | [《公孙龙子》](#names-white-horse)、[《尹文子》](#names-yinwen)、[《邓析子》](#names-dengxi)、[《庄子》](#names-huishi) | 9 | 1 |
| [道家](#daoism) | [《道德经》](#daoism-laozi-2)、[《庄子》](#daoism-qiwulun)、[《老子（帛书乙本）》](#daoism-silk-b)、[《列子》](#daoism-liezi)、[《淮南子》](#daoism-huainanzi) | 9 | 0 |
| [庄子内篇与注释传统](library/china.md#zhuang) | [《庄子》](library/china.md#zhuang-fast)、[《世说新语》](library/china.md#zhuang-comparison) | 5 | 0 |
| [法家与刑名之学](library/china.md#legalism) | [《商君书》](library/china.md#legalism-change)、[《申子》](library/china.md#legalism-shen)、[《慎子》](library/china.md#legalism-dao)、[《韩非子》](library/china.md#legalism-ruler) | 12 | 0 |
| [稷下、黄老与杂家](library/china.md#guanzi) | [《管子》](library/china.md#guanzi-people)、[《吕氏春秋》](library/china.md#guanzi-public)、[《淮南子》](library/china.md#guanzi-huainan)、[《韩非子》](library/china.md#guanzi-lao) | 8 | 0 |
| [兵家与纵横家](library/china.md#strategy) | [《孙子兵法》](library/china.md#strategy-plan)、[《孙膑兵法》](library/china.md#strategy-ground)、[《吴子》](library/china.md#strategy-wu)、[《司马法》](library/china.md#strategy-sima)、[《六韬》](library/china.md#strategy-tao)、[《三略》](library/china.md#strategy-brief)、[《鬼谷子》](library/china.md#strategy-guigu) | 8 | 0 |

<a id="area-dynasties"></a>

## 两汉至清代的经学、玄学与理学

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [两汉经学与政论](library/dynasties.md#han) | [《新语》](library/dynasties.md#han-lu)、[《过秦论》](library/dynasties.md#han-qin)、[《论六家要指》](library/dynasties.md#han-schools)、[《史记》](library/dynasties.md#han-justice)、[《盐铁论》](library/dynasties.md#han-salt)、[《春秋繁露》](library/dynasties.md#han-nature)、[《白虎通义》](library/dynasties.md#han-ranks)、[《法言》](library/dynasties.md#han-learning)、[《太玄经》](library/dynasties.md#han-mystery)、[《潜夫论》](library/dynasties.md#han-root) | 11 | 0 |
| [王充与《论衡》](library/dynasties.md#wangchong) | [《论衡》](library/dynasties.md#wangchong-nature) | 5 | 0 |
| [中国古代自然观、算学与工艺](library/dynasties.md#natural-cn) | [《楚辞》](library/dynasties.md#natural-cn-questions)、[《黄帝内经》](library/dynasties.md#natural-cn-yin)、[《周髀算经》](library/dynasties.md#natural-cn-shadow)、[《九章算术》](library/dynasties.md#natural-cn-signs)、[《九章算术注序》](library/dynasties.md#natural-cn-preface)、[《海岛算经》](library/dynasties.md#natural-cn-island)、[《梦溪笔谈》](library/dynasties.md#natural-cn-calendar)、[《天工开物》](library/dynasties.md#natural-cn-crafts) | 10 | 0 |
| [魏晋玄学与人物品鉴](library/dynasties.md#xuanxue) | [《周易略例》](library/dynasties.md#xuanxue-images)、[《老子道德经注》](library/dynasties.md#xuanxue-being)、[《声无哀乐论》](library/dynasties.md#xuanxue-sound)、[《养生论》](library/dynasties.md#xuanxue-life)、[《人物志》](library/dynasties.md#xuanxue-traits) | 6 | 0 |
| [道教思想与修养论](library/dynasties.md#daojiao) | [《太平经》](library/dynasties.md#daojiao-peace)、[《抱朴子》](library/dynasties.md#daojiao-dark)、[《周易参同契》](library/dynasties.md#daojiao-contract)、[《黄帝阴符经》](library/dynasties.md#daojiao-yinfu)、[《太上老君说常清静经》](library/dynasties.md#daojiao-still)、[《坐忘论》](library/dynasties.md#daojiao-forget)、[《悟真篇》](library/dynasties.md#daojiao-awakening)、[《太上感应篇》](library/dynasties.md#daojiao-response) | 9 | 0 |
| [唐代儒学与天人之辩](library/dynasties.md#tang) | [《原道》](library/dynasties.md#tang-dao)、[《师说》](library/dynasties.md#tang-teacher)、[《复性书》](library/dynasties.md#tang-nature)、[《天说》](library/dynasties.md#tang-heaven)、[《天对》](library/dynasties.md#tang-reply)、[《封建论》](library/dynasties.md#tang-feudal)、[《谏太宗十思疏》](library/dynasties.md#tang-advice) | 7 | 0 |
| [宋代理学与经世之学](library/dynasties.md#song) | [《太极图说》](library/dynasties.md#song-diagram)、[《通书》](library/dynasties.md#song-sincerity)、[《正蒙》](library/dynasties.md#song-qi)、[《西铭》](library/dynasties.md#song-west)、[《二程遗书》](library/dynasties.md#song-cheng)、[《近思录》](library/dynasties.md#song-investigate)、[《四书章句集注》](library/dynasties.md#song-great)、[《朱子语类》](library/dynasties.md#song-principle)、[《童蒙须知》](library/dynasties.md#song-child)、[《答司马谏议书》](library/dynasties.md#song-reform)、[《岳阳楼记》](library/dynasties.md#song-care) | 15 | 0 |
| [陆王心学与明代诸家](library/dynasties.md#yangming) | [《象山集》](library/dynasties.md#yangming-lu)、[《传习录》](library/dynasties.md#yangming-unity)、[《大学问》](library/dynasties.md#yangming-great)、[《明儒学案》](library/dynasties.md#yangming-taizhou)、[《焚书》](library/dynasties.md#yangming-heart)、[《慎言》](library/dynasties.md#yangming-matter) | 11 | 0 |
| [明清之际经世论与清代考据学](library/dynasties.md#qing) | [《明夷待访录》](library/dynasties.md#qing-prince)、[《明儒学案》](library/dynasties.md#qing-academies)、[《读通鉴论》](library/dynasties.md#qing-history)、[《读四书大全说》](library/dynasties.md#qing-wisdom)、[《日知录》](library/dynasties.md#qing-world)、[《孟子字义疏证》](library/dynasties.md#qing-dai)、[《述学》](library/dynasties.md#qing-numbers)、[《文史通义》](library/dynasties.md#qing-books)、[《说文解字》](library/dynasties.md#qing-script) | 12 | 0 |
| [中国诗学、文论与画论](library/dynasties.md#cn-aesthetics) | [《典论》](library/dynasties.md#cn-aesthetics-talent)、[《文赋》](library/dynasties.md#cn-aesthetics-expression)、[《文心雕龙》](library/dynasties.md#cn-aesthetics-dao)、[《诗品》](library/dynasties.md#cn-aesthetics-rank)、[《林泉高致》](library/dynasties.md#cn-aesthetics-landscape)、[《沧浪诗话》](library/dynasties.md#cn-aesthetics-enlightenment)、[《前赤壁赋》](library/dynasties.md#cn-aesthetics-sushi)、[《人间词话》](library/dynasties.md#cn-aesthetics-realm) | 10 | 0 |

<a id="area-east-asia"></a>

## 近现代中国、朝鲜半岛、日本与东南亚

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [晚清变法、民权与译介](library/east-asia.md#late-qing) | [《海国图志》](library/east-asia.md#late-qing-wei)、[《天演论》](library/east-asia.md#late-qing-yan)、[《劝学篇》](library/east-asia.md#late-qing-zhang)、[《仁学》](library/east-asia.md#late-qing-humanity)、[《大同书》](library/east-asia.md#late-qing-unity)、[《变法通议》](library/east-asia.md#late-qing-change)、[《女诫》](library/east-asia.md#late-qing-ban)、[《新民说》](library/east-asia.md#late-qing-public)、[《少年中国说》](library/east-asia.md#late-qing-young)、[《革命军》](library/east-asia.md#late-qing-revolt)、[《民报发刊词》](library/east-asia.md#late-qing-sun)、[《文化偏至论》](library/east-asia.md#late-qing-person) | 14 | 0 |
| [新文化运动与现代中国社会思想](library/east-asia.md#republic) | [《三民主义》](library/east-asia.md#republic-people)、[《敬告青年》](library/east-asia.md#republic-youth)、[《今日之教育方针》](library/east-asia.md#republic-education)、[《吾人最后之觉悟》](library/east-asia.md#republic-ethics)、[《实验主义》](library/east-asia.md#republic-pragmatism)、[《多研究些问题，少谈些主义》](library/east-asia.md#republic-problems)、[《新思潮的意义》](library/east-asia.md#republic-trend)、[《容忍与自由》](library/east-asia.md#republic-tolerance)、[《我的马克思主义观》](library/east-asia.md#republic-marx)、[《东西文明根本之异点》](library/east-asia.md#republic-civilizations)、[《我们现在怎样做父亲》](library/east-asia.md#republic-family)、[《娜拉走后怎样》](library/east-asia.md#republic-nora)、[《我之节烈观》](library/east-asia.md#republic-chastity)、[《中国人失掉自信力了吗》](library/east-asia.md#republic-confidence)、[《实践论》](library/east-asia.md#republic-practice)、[《矛盾论》](library/east-asia.md#republic-contradiction) | 18 | 0 |
| [现代新儒家与中国哲学新体系](library/east-asia.md#modern-cn) | [《东西文化及其哲学》](library/east-asia.md#modern-cn-liang)、[《新唯识论》](library/east-asia.md#modern-cn-xiong)、[《新理学》](library/east-asia.md#modern-cn-principle)、[《新原人》](library/east-asia.md#modern-cn-realms)、[《新知言》](library/east-asia.md#modern-cn-method)、[《现象与物自身》](library/east-asia.md#modern-cn-mou)、[《生命存在与心灵境界》](library/east-asia.md#modern-cn-tang)、[《论道》](library/east-asia.md#modern-cn-jin)、[《知识论》](library/east-asia.md#modern-cn-epistemology)、[《认识论》](library/east-asia.md#modern-cn-zhang) | 10 | 0 |
| [朝鲜半岛的佛学、儒学与实学](library/east-asia.md#korea) | [《起信论疏》](library/east-asia.md#korea-awakening)、[《游心安乐道》](library/east-asia.md#korea-paradise)、[《华严一乘法界图》](library/east-asia.md#korea-diagram)、[《三国遗事》](library/east-asia.md#korea-origin)、[《真心直说》](library/east-asia.md#korea-seon)、[《训民正音》](library/east-asia.md#korea-letters)、[《圣学十图》](library/east-asia.md#korea-toegye)、[《退溪先生文集》](library/east-asia.md#korea-feelings)、[《栗谷先生全书》](library/east-asia.md#korea-yulgok)、[《圣学辑要》](library/east-asia.md#korea-king)、[《击蒙要诀》](library/east-asia.md#korea-child)、[《童蒙先习》](library/east-asia.md#korea-first)、[《牧民心书》](library/east-asia.md#korea-administration) | 13 | 0 |
| [日本真言、净土、禅与日莲诸宗](library/east-asia.md#japan-buddhism) | [《即身成佛义》](library/east-asia.md#japan-buddhism-body)、[《声字实相义》](library/east-asia.md#japan-buddhism-word)、[《辨显密二教论》](library/east-asia.md#japan-buddhism-esoteric)、[《选择本愿念佛集》](library/east-asia.md#japan-buddhism-honen)、[《教行信证》](library/east-asia.md#japan-buddhism-shinran)、[《正法眼藏》](library/east-asia.md#japan-buddhism-dogen)、[《立正安国论》](library/east-asia.md#japan-buddhism-nichiren)、[《僧堂教育论》](library/east-asia.md#japan-buddhism-zen) | 9 | 0 |
| [江户儒学、古学与国学](library/east-asia.md#edo) | [《翁问答》](library/east-asia.md#edo-toju)、[《语孟字义》](library/east-asia.md#edo-jinsai)、[《辨道》](library/east-asia.md#edo-sorai)、[《大疑录》](library/east-asia.md#edo-eken)、[《直毗灵》](library/east-asia.md#edo-norinaga) | 5 | 0 |
| [日本古典、明治启蒙与近代伦理](library/east-asia.md#japan) | [《古事记》](library/east-asia.md#japan-myth)、[《十七条宪法》](library/east-asia.md#japan-constitution)、[《古今和歌集》](library/east-asia.md#japan-poetry)、[《劝学篇》](library/east-asia.md#japan-learning)、[《学问的独立》](library/east-asia.md#japan-academic)、[《民选议院设立建白书》](library/east-asia.md#japan-assembly)、[《脱亚论》](library/east-asia.md#japan-asia)、[《教育敕语》](library/east-asia.md#japan-education)、[《武士道》](library/east-asia.md#japan-bushido)、[《茶之书》](library/east-asia.md#japan-tea)、[《留给后世的最大遗产》](library/east-asia.md#japan-legacy)、[《我的个人主义》](library/east-asia.md#japan-individual) | 12 | 0 |
| [京都学派与近代日本哲学](library/east-asia.md#kyoto) | [《善的研究》](library/east-asia.md#kyoto-experience)、[《绝对矛盾的自我同一》](library/east-asia.md#kyoto-identity)、[《论笛卡尔哲学》](library/east-asia.md#kyoto-descartes)、[《勿忘死》](library/east-asia.md#kyoto-death)、[《哲学入门》](library/east-asia.md#kyoto-miki)、[《历史哲学》](library/east-asia.md#kyoto-history)、[《人生论笔记》](library/east-asia.md#kyoto-life)、[《“粹”的构造》](library/east-asia.md#kyoto-iki)、[《孔子》](library/east-asia.md#kyoto-confucius)、[《日本精神史研究》](library/east-asia.md#kyoto-spirit) | 10 | 0 |
| [东南亚的伦理、独立与知识传统](library/east-asia.md#southeast) | [《论菲律宾人的懒惰》](library/east-asia.md#southeast-indolence)、[《百年后的菲律宾》](library/east-asia.md#southeast-future)、[《真正的十诫》](library/east-asia.md#southeast-law)、[《爪哇公主书简》](library/east-asia.md#southeast-letters)、[《唯物主义、辩证法与逻辑（Madilog）》](library/east-asia.md#southeast-logic)、[《共产主义与泛伊斯兰主义》](library/east-asia.md#southeast-religion)、[《越南独立宣言》](library/east-asia.md#southeast-vietnam)、[《法的社会主义》](library/east-asia.md#southeast-thai) | 8 | 0 |

<a id="area-india"></a>

## 南亚诸学派与近现代印度

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [吠陀与奥义书](library/india.md#upanishads) | [《梨俱吠陀·无有歌》](library/india.md#upanishads-creation)、[《广林奥义书》](library/india.md#upanishads-forest)、[《歌者奥义书》](library/india.md#upanishads-salt)、[《迦陀奥义书》](library/india.md#upanishads-chariot)、[《伊莎奥义书》](library/india.md#upanishads-isa)、[《曼都迦奥义书》](library/india.md#upanishads-four)、[《问奥义书》](library/india.md#upanishads-questions)、[《白骡奥义书》](library/india.md#upanishads-birds)、[《爱多雷耶奥义书》](library/india.md#upanishads-aitareya) | 9 | 0 |
| [南亚史诗、法论与治术](library/india.md#dharma) | [《薄伽梵歌·行动瑜伽》](library/india.md#dharma-action)、[《薄伽梵歌·田与知田者》](library/india.md#dharma-field)、[《摩奴法论》](library/india.md#dharma-manu)、[《政事论》](library/india.md#dharma-state)、[《古拉尔箴言》](library/india.md#dharma-kural) | 5 | 0 |
| [耆那教伦理与论理](library/india.md#jaina) | [《行经（Ācārāṅga）》](library/india.md#jaina-discipline)、[《谛义经》](library/india.md#jaina-real)、[《审察可信者（Āptamīmāṃsā）》](library/india.md#jaina-proof)、[《正理入门（Nyāyāvatāra）》](library/india.md#jaina-logic)、[《诸论说集（Śāstravārtāsamuccaya）》](library/india.md#jaina-schools) | 5 | 0 |
| [数论与瑜伽派](library/india.md#sankhya) | [《数论颂》](library/india.md#sankhya-karika)、[《数论颂注》](library/india.md#sankhya-comment)、[《推理之灯（Yuktidīpikā）》](library/india.md#sankhya-light)、[《数论经》](library/india.md#sankhya-late)、[《瑜伽经》](library/india.md#sankhya-sutra)、[《瑜伽经疏》](library/india.md#sankhya-bhasya)、[《哈他瑜伽之光》](library/india.md#sankhya-hatha) | 7 | 0 |
| [正理派、胜论与新正理](library/india.md#nyaya) | [《正理经》](library/india.md#nyaya-sutra)、[《正理经疏》](library/india.md#nyaya-limbs)、[《正理花束》](library/india.md#nyaya-flowers)、[《真理如意珠·声章》](library/india.md#nyaya-jewel)、[《胜论经》](library/india.md#nyaya-category)、[《句义法纲要》](library/india.md#nyaya-collection)、[《思择纲要及灯释》](library/india.md#nyaya-digest)、[《真理颠覆论（Tattvopaplavasimha）》](library/india.md#nyaya-sceptic) | 8 | 0 |
| [弥曼差派与梵语语言哲学](library/india.md#mimamsa) | [《弥曼差经》](library/india.md#mimamsa-injunction)、[《沙跋罗疏》](library/india.md#mimamsa-comment)、[《弥曼差颂评》](library/india.md#mimamsa-verse)、[《八章书》](library/india.md#mimamsa-grammar)、[《句义论》](library/india.md#mimamsa-speech)、[《舞论》](library/india.md#mimamsa-art)、[《韵光及眼注》](library/india.md#mimamsa-poetry) | 7 | 0 |
| [吠檀多诸派](library/india.md#vedanta) | [《梵经》](library/india.md#vedanta-brahma)、[《梵经疏》](library/india.md#vedanta-advaita)、[《曼都迦颂》](library/india.md#vedanta-mandukya)、[《千教颂（Upadeśasāhasrī）》](library/india.md#vedanta-teacher)、[《梵成就论》](library/india.md#vedanta-brahmasiddhi)、[《薄伽梵歌疏》](library/india.md#vedanta-bhagavad)、[《吠陀义集》](library/india.md#vedanta-ramanuja)、[《薄伽梵歌注》](library/india.md#vedanta-gita)、[《随解（Anuvyākhyāna）》](library/india.md#vedanta-madhva)、[《正理甘露（Nyāyasudhā）》](library/india.md#vedanta-dual) | 10 | 0 |
| [湿婆教与克什米尔再认识派](library/india.md#shaiva) | [《湿婆经及颂释》](library/india.md#shaiva-sutras)、[《振动颂》](library/india.md#shaiva-vibration)、[《自在天再认识颂》](library/india.md#shaiva-recognition)、[《再认识心要》](library/india.md#shaiva-heart)、[《胜义精要》](library/india.md#shaiva-essence)、[《密续之光》](library/india.md#shaiva-tantra) | 6 | 0 |
| [近现代南亚的宗教、教育与社会改革](library/india.md#south-modern) | [《普遍宗教的理想》](library/india.md#south-modern-unity)、[《人生的证悟（Sādhanā）》](library/india.md#south-modern-sadhana)、[《民族主义》](library/india.md#south-modern-nation)、[《印度自治》](library/india.md#south-modern-rule)、[《消灭种姓》](library/india.md#south-modern-caste)、[《伊斯兰宗教思想的重建》](library/india.md#south-modern-iqbal)、[《神圣人生》](library/india.md#south-modern-life)、[《高种姓印度妇女》](library/india.md#south-modern-women) | 8 | 0 |

<a id="area-buddhism"></a>

## 佛教经论与跨地域传承

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [早期佛教与巴利尼柯耶](library/buddhism.md#nikaya) | [《长部·梵网经》](library/buddhism.md#nikaya-views)、[《长部·沙门果经》](library/buddhism.md#nikaya-fruit)、[《长部·起世因本经》](library/buddhism.md#nikaya-origin)、[《长部·善生经》](library/buddhism.md#nikaya-family)、[《中部·蛇喻经》](library/buddhism.md#nikaya-raft)、[《中部·小摩罗迦经》](library/buddhism.md#nikaya-arrows)、[《中部·小业分别经》](library/buddhism.md#nikaya-cause)、[《相应部·迦旃延氏经》](library/buddhism.md#nikaya-middle)、[《相应部·无我相经》](library/buddhism.md#nikaya-notself)、[《相应部·转法轮经》](library/buddhism.md#nikaya-wheel)、[《增支部·给羯腊摩人的教诫》](library/buddhism.md#nikaya-trust) | 11 | 0 |
| [阿毗达磨与部派论书](library/buddhism.md#abhidharma) | [《阿毗达磨俱舍论本颂》](library/buddhism.md#abhidharma-treasury)、[《阿毗达磨俱舍论释》](library/buddhism.md#abhidharma-comment)、[《阿毗达磨灯论》](library/buddhism.md#abhidharma-lamp)、[《俱舍论明义疏》](library/buddhism.md#abhidharma-clear)、[《论事》](library/buddhism.md#abhidharma-person)、[《清净道论》](library/buddhism.md#abhidharma-purity) | 6 | 0 |
| [般若与大乘经论](library/buddhism.md#mahayana) | [《八千颂般若》](library/buddhism.md#mahayana-eight)、[《金刚般若波罗蜜经》](library/buddhism.md#mahayana-diamond)、[《般若心经·略本》](library/buddhism.md#mahayana-heart)、[《般若心经·广本》](library/buddhism.md#mahayana-long)、[《妙法莲华经》](library/buddhism.md#mahayana-lotus)、[《维摩诘所说经》](library/buddhism.md#mahayana-silence)、[《楞伽经》](library/buddhism.md#mahayana-lanka)、[《究竟一乘宝性论》](library/buddhism.md#mahayana-lineage) | 8 | 0 |
| [佛教中观学派](#madhyamaka) | [《中论》](#madhyamaka-conditions)、[《十二门论》](#madhyamaka-twelve-gates)、[《百论》](#madhyamaka-hundred) | 7 | 1 |
| [中观论辩与菩萨行](library/buddhism.md#bodhisattva) | [《回诤论》](library/buddhism.md#bodhisattva-objections)、[《六十正理论颂（残篇）》](library/buddhism.md#bodhisattva-sixty)、[《宝鬘论》](library/buddhism.md#bodhisattva-garland)、[《劝诫王颂》](library/buddhism.md#bodhisattva-letter)、[《明句论》](library/buddhism.md#bodhisattva-clear)、[《入菩萨行论》](library/buddhism.md#bodhisattva-conduct)、[《大乘集菩萨学论》](library/buddhism.md#bodhisattva-training)、[《修习次第》](library/buddhism.md#bodhisattva-meditation) | 8 | 0 |
| [瑜伽行派与唯识](library/buddhism.md#yogacara) | [《唯识二十论》](library/buddhism.md#yogacara-twenty)、[《唯识三十颂》](library/buddhism.md#yogacara-thirty)、[《唯识三十颂释》](library/buddhism.md#yogacara-sthira)、[《三性论》](library/buddhism.md#yogacara-nature)、[《大乘五蕴论》](library/buddhism.md#yogacara-aggregate)、[《辨中边论释》](library/buddhism.md#yogacara-middle)、[《大乘庄严经论》](library/buddhism.md#yogacara-ornament) | 7 | 0 |
| [佛教因明与量论](library/buddhism.md#pramana) | [《正理滴论》](library/buddhism.md#pramana-drop)、[《因滴论》](library/buddhism.md#pramana-reason)、[《释量论颂》](library/buddhism.md#pramana-verse)、[《释量论自注》](library/buddhism.md#pramana-auto)、[《观相属论》](library/buddhism.md#pramana-relation)、[《诤正理论》](library/buddhism.md#pramana-debate)、[《成他相续论》](library/buddhism.md#pramana-other)、[《遮诠成立论》](library/buddhism.md#pramana-exclusion)、[《刹那灭成立论》](library/buddhism.md#pramana-moment) | 9 | 0 |
| [藏传佛教诸学统](library/buddhism.md#tibet) | [《修心八颂》](library/buddhism.md#tibet-mind)、[《三主要道》](library/buddhism.md#tibet-path)、[《黑蛇喻说》](library/buddhism.md#tibet-snake)、[《中观见甚深教言》](library/buddhism.md#tibet-view)、[《大手印前行、正行与结行》](library/buddhism.md#tibet-seal)、[《四宗义种子》](library/buddhism.md#tibet-schools)、[《应成中观精要》](library/buddhism.md#tibet-essence) | 7 | 0 |
| [汉地佛教论辩与三论宗](library/buddhism.md#cn-buddhism) | [《弘明集》](library/buddhism.md#cn-buddhism-mou)、[《沙门不敬王者论》](library/buddhism.md#cn-buddhism-court)、[《神灭论》](library/buddhism.md#cn-buddhism-fan)、[《肇论》](library/buddhism.md#cn-buddhism-motion)、[《三论玄义》](library/buddhism.md#cn-buddhism-three)、[《大乘玄论》](library/buddhism.md#cn-buddhism-truths)、[《大乘起信论义记》](library/buddhism.md#cn-buddhism-awakening) | 10 | 0 |
| [天台宗与教观传统](library/buddhism.md#tiantai) | [《妙法莲华经玄义》](library/buddhism.md#tiantai-lotus)、[《妙法莲华经文句》](library/buddhism.md#tiantai-phrases)、[《摩诃止观》](library/buddhism.md#tiantai-modes)、[《摩诃止观（一念三千）》](library/buddhism.md#tiantai-worlds)、[《修习止观坐禅法要》](library/buddhism.md#tiantai-small)、[《六妙法门》](library/buddhism.md#tiantai-six)、[《天台四教仪》](library/buddhism.md#tiantai-classification) | 7 | 0 |
| [华严宗与法界论](library/buddhism.md#huayan) | [《华严一乘教义分齐章》](library/buddhism.md#huayan-one)、[《华严五教止观》](library/buddhism.md#huayan-contemplation)、[《金师子章云间类解》](library/buddhism.md#huayan-gold)、[《华严法界玄镜》](library/buddhism.md#huayan-world)、[《注华严法界观门》](library/buddhism.md#huayan-empty)、[《原人论》](library/buddhism.md#huayan-origin) | 6 | 0 |
| [禅宗与公案传统](library/buddhism.md#chan) | [《六祖大师法宝坛经》](library/buddhism.md#chan-platform)、[《六祖惠能大师施法坛经》](library/buddhism.md#chan-early)、[《镇州临济慧照禅师语录》](library/buddhism.md#chan-linji)、[《碧岩录》](library/buddhism.md#chan-cliff)、[《从容录》](library/buddhism.md#chan-calm)、[《无门关》](library/buddhism.md#chan-dog)、[《宗镜录》](library/buddhism.md#chan-mirror) | 8 | 0 |
| [净土宗与往生论辩](library/buddhism.md#pureland) | [《安乐集》](library/buddhism.md#pureland-age)、[《观无量寿佛经疏》](library/buddhism.md#pureland-faith)、[《观无量寿佛经疏（二河白道）》](library/buddhism.md#pureland-road)、[《释净土群疑论》](library/buddhism.md#pureland-doubts)、[《净土十疑论》](library/buddhism.md#pureland-compassion) | 5 | 0 |

<a id="area-west-asia"></a>

## 两河、古埃及、伊朗与犹太及伊斯兰思想

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [苏美尔训诫与论辩文学](library/west-asia.md#sumer) | [《舒鲁帕克训诫》](library/west-asia.md#sumer-counsel)、[《人与他的神》](library/west-asia.md#sumer-suffering)、[《羊与谷物之辩》](library/west-asia.md#sumer-debate) | 3 | 0 |
| [古埃及智慧文学](library/west-asia.md#egypt) | [《普塔霍特普训诫》](library/west-asia.md#egypt-ptah)、[《给梅里卡拉王的训诫》](library/west-asia.md#egypt-king)、[《阿蒙涅姆赫特一世训诫》](library/west-asia.md#egypt-trust)、[《父训子书》](library/west-asia.md#egypt-father)、[《忠臣训诫》](library/west-asia.md#egypt-loyalty)、[《赫提训诫》](library/west-asia.md#egypt-scribe) | 6 | 0 |
| [琐罗亚斯德教与中古波斯思想](library/west-asia.md#zoroaster) | [《阿维斯陀·伽萨》](library/west-asia.md#zoroaster-choice)、[《阿维斯陀·牛魂之诉》](library/west-asia.md#zoroaster-justice)、[《创世书（Bundahišn）》](library/west-asia.md#zoroaster-cosmos)、[《智慧之灵的判决》](library/west-asia.md#zoroaster-wisdom)、[《宗教判决书》](library/west-asia.md#zoroaster-deeds)、[《阿尔达·维拉夫书》](library/west-asia.md#zoroaster-journey) | 6 | 0 |
| [犹太思想、律法与卡巴拉](library/west-asia.md#jewish) | [《约伯记》](library/west-asia.md#jewish-job)、[《传道书》](library/west-asia.md#jewish-time)、[《先贤篇》](library/west-asia.md#jewish-fathers)、[《信仰与意见之书》](library/west-asia.md#jewish-saadia)、[《心灵的义务》](library/west-asia.md#jewish-heart)、[《库扎里》](library/west-asia.md#jewish-dialogue)、[《迷途指津》](library/west-asia.md#jewish-guide)、[《八章篇》](library/west-asia.md#jewish-ethics)、[《密西拿托拉·律法根基》](library/west-asia.md#jewish-law)、[《根本原理书》](library/west-asia.md#jewish-roots)、[《形成之书》](library/west-asia.md#jewish-creation)、[《光辉之书》](library/west-asia.md#jewish-radiance)、[《坦雅》](library/west-asia.md#jewish-tanya)、[《耶路撒冷，或论宗教权力和犹太教》](library/west-asia.md#jewish-jerusalem) | 14 | 0 |
| [阿拉伯语哲学与安达卢斯传统](library/west-asia.md#falsafa) | [《论第一哲学》](library/west-asia.md#falsafa-kindi)、[《善城居民意见书》](library/west-asia.md#falsafa-city)、[《柏拉图与亚里士多德的哲学》](library/west-asia.md#falsafa-plato)、[《清净兄弟会书简·数学卷》](library/west-asia.md#falsafa-brethren)、[《清净兄弟会书简·自然卷》](library/west-asia.md#falsafa-animal)、[《治疗书·灵魂篇》](library/west-asia.md#falsafa-soul)、[《指示与提醒·形而上学》](library/west-asia.md#falsafa-being)、[《论爱》](library/west-asia.md#falsafa-love)、[《哈义·本·叶格赞》](library/west-asia.md#falsafa-island)、[《决定性论说》](library/west-asia.md#falsafa-discourse)、[《驳斥之驳斥》](library/west-asia.md#falsafa-reply)、[《揭示信条的证明方法》](library/west-asia.md#falsafa-methods) | 12 | 0 |
| [伊斯兰教义学、伦理与历史哲学](library/west-asia.md#kalam) | [《五项原则释》](library/west-asia.md#kalam-justice)、[《行为的尺度》](library/west-asia.md#kalam-balance)、[《哲学家的宗旨》](library/west-asia.md#kalam-aims)、[《哲学家的矛盾》](library/west-asia.md#kalam-cause)、[《救迷途者》](library/west-asia.md#kalam-doubt)、[《宗教学科的复兴》](library/west-asia.md#kalam-revival)、[《精神医学》](library/west-asia.md#kalam-medicine)、[《鸽子项圈》](library/west-asia.md#kalam-ring)、[《历史绪论》](library/west-asia.md#kalam-history) | 9 | 0 |
| [波斯哲学、苏菲思想与诗教](library/west-asia.md#sufi) | [《光的壁龛》](library/west-asia.md#sufi-light)、[《幸福的炼金术》](library/west-asia.md#sufi-alchemy)、[《照明哲学》](library/west-asia.md#sufi-dawn)、[《智慧珍宝》](library/west-asia.md#sufi-wisdom)、[《四次旅行》](library/west-asia.md#sufi-journeys)、[《群鸟会》](library/west-asia.md#sufi-birds)、[《玛斯纳维》](library/west-asia.md#sufi-reed)、[《蔷薇园》](library/west-asia.md#sufi-garden)、[《鲁拜集》](library/west-asia.md#sufi-time) | 9 | 0 |

<a id="area-classical"></a>

## 古希腊与罗马

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [希腊诗教与城邦思想](library/classical.md#greekcivic) | [《伊利亚特》](library/classical.md#greekcivic-iliad)、[《奥德赛》](library/classical.md#greekcivic-odyssey)、[《神谱》](library/classical.md#greekcivic-theogony)、[《工作与时日》](library/classical.md#greekcivic-works)、[《复仇女神》](library/classical.md#greekcivic-furies)、[《安提戈涅》](library/classical.md#greekcivic-antigone)、[《俄狄浦斯王》](library/classical.md#greekcivic-oedipus)、[《云》](library/classical.md#greekcivic-clouds)、[《伯罗奔尼撒战争史·米洛斯对话》](library/classical.md#greekcivic-melos)、[《伯罗奔尼撒战争史·米提列涅辩论》](library/classical.md#greekcivic-mitylene) | 10 | 0 |
| [早期希腊自然哲学与爱利亚学派](library/classical.md#presocratic) | [《名哲言行录·泰勒斯传》](library/classical.md#presocratic-thales)、[《阿那克西曼德残篇》](library/classical.md#presocratic-anaximander)、[《阿那克西美尼证言》](library/classical.md#presocratic-anaximenes)、[《克塞诺芬尼诗残篇》](library/classical.md#presocratic-xenophanes)、[《赫拉克利特残篇》](library/classical.md#presocratic-heraclitus)、[《赫拉克利特残篇·弓与琴》](library/classical.md#presocratic-heraclitus-bow)、[《论自然·真理之路》](library/classical.md#presocratic-parmenides)、[《论自然·意见之路》](library/classical.md#presocratic-appearance)、[《芝诺残篇》](library/classical.md#presocratic-zeno)、[《物理学·芝诺的运动论证》](library/classical.md#presocratic-motion)、[《麦里梭残篇》](library/classical.md#presocratic-melissus)、[《恩培多克勒残篇·四根》](library/classical.md#presocratic-empedocles)、[《恩培多克勒残篇·净化》](library/classical.md#presocratic-purifications)、[《阿那克萨戈拉残篇》](library/classical.md#presocratic-anaxagoras)、[《留基伯证言》](library/classical.md#presocratic-leucippus)、[《名哲言行录·德谟克利特传》](library/classical.md#presocratic-democritus)、[《阿波罗尼亚的第欧根尼残篇》](library/classical.md#presocratic-diogenes) | 17 | 0 |
| [毕达哥拉斯学派与数论传统](library/classical.md#pythagorean) | [《克塞诺芬尼诗残篇·小犬》](library/classical.md#pythagorean-soul)、[《名哲言行录·毕达哥拉斯传》](library/classical.md#pythagorean-life)、[《毕达哥拉斯派论数的证言》](library/classical.md#pythagorean-number)、[《名哲言行录·菲洛劳斯传》](library/classical.md#pythagorean-philolaus)、[《名哲言行录·阿尔库塔斯传》](library/classical.md#pythagorean-archytas)、[《名哲言行录·欧多克索斯传》](library/classical.md#pythagorean-eudoxus) | 6 | 0 |
| [苏格拉底、智者与苏格拉底诸派](library/classical.md#socratic) | [《回忆苏格拉底》](library/classical.md#socratic-memorabilia)、[《苏格拉底的申辩》](library/classical.md#socratic-apology)、[《经济论》](library/classical.md#socratic-economics)、[《会饮》](library/classical.md#socratic-symposium)、[《居鲁士的教育》](library/classical.md#socratic-cyrus)、[《名哲言行录·普罗泰戈拉传》](library/classical.md#socratic-protagoras)、[《名哲言行录·欧几里得传》](library/classical.md#socratic-megara)、[《名哲言行录·阿里斯提卜传》](library/classical.md#socratic-cyrene)、[《名哲言行录·赫格西亚派》](library/classical.md#socratic-hegesias)、[《名哲言行录·安提斯泰尼传》](library/classical.md#socratic-antisthenes)、[《名哲言行录·第欧根尼传》](library/classical.md#socratic-diogenes)、[《名哲言行录·希帕基娅传》](library/classical.md#socratic-hipparchia) | 12 | 0 |
| [柏拉图与学园对话](library/classical.md#plato) | [《申辩篇》](library/classical.md#plato-apology)、[《游叙弗伦篇》](library/classical.md#plato-euthyphro)、[《克里同篇》](library/classical.md#plato-crito)、[《拉刻斯篇》](library/classical.md#plato-laches)、[《卡尔米德篇》](library/classical.md#plato-charmides)、[《吕西斯篇》](library/classical.md#plato-lysis)、[《伊安篇》](library/classical.md#plato-ion)、[《普罗泰戈拉篇》](library/classical.md#plato-protagoras)、[《高尔吉亚篇》](library/classical.md#plato-gorgias)、[《美诺篇》](library/classical.md#plato-meno)、[《欧绪德谟篇》](library/classical.md#plato-euthydemus)、[《克拉底鲁篇》](library/classical.md#plato-cratylus)、[《斐多篇》](library/classical.md#plato-phaedo)、[《会饮篇》](library/classical.md#plato-symposium)、[《斐德若篇》](library/classical.md#plato-phaedrus)、[《理想国·正义》](library/classical.md#plato-republic)、[《理想国·线喻》](library/classical.md#plato-republic-line)、[《理想国·洞喻》](library/classical.md#plato-republic-cave)、[《巴门尼德篇》](library/classical.md#plato-parmenides)、[《泰阿泰德篇》](library/classical.md#plato-theaetetus)、[《智者篇》](library/classical.md#plato-sophist)、[《政治家篇》](library/classical.md#plato-statesman)、[《斐勒布篇》](library/classical.md#plato-philebus)、[《蒂迈欧篇》](library/classical.md#plato-timaeus)、[《克里提亚篇》](library/classical.md#plato-critias)、[《法律篇》](library/classical.md#plato-laws)、[《第七封信》](library/classical.md#plato-letter)、[《美涅克塞努篇》](library/classical.md#plato-menexenus)、[《小希庇阿斯篇》](library/classical.md#plato-hippias)、[《阿尔基比亚德前篇》](library/classical.md#plato-alcibiades) | 30 | 0 |
| [亚里士多德](#aristotle) | [《工具论》](#aristotle-categories)、[《尼各马可伦理学（技艺与德性）》](#aristotle-virtue-aim)、[《形而上学》](#aristotle-metaphysics)、[《尼各马可伦理学》](#aristotle-ethics) | 13 | 13 |
| [逍遥学派与希腊自然研究](library/classical.md#peripatetic) | [《物理学》](library/classical.md#peripatetic-physics)、[《论天》](library/classical.md#peripatetic-heavens)、[《论生成与消灭》](library/classical.md#peripatetic-generation)、[《气象学》](library/classical.md#peripatetic-meteorology)、[《论灵魂》](library/classical.md#peripatetic-soul)、[《论感觉与感觉对象》](library/classical.md#peripatetic-sense)、[《论记忆与回忆》](library/classical.md#peripatetic-memory)、[《论睡眠与清醒》](library/classical.md#peripatetic-sleep)、[《论梦》](library/classical.md#peripatetic-dreams)、[《论动物的部分》](library/classical.md#peripatetic-parts)、[《动物志》](library/classical.md#peripatetic-history)、[《论动物运动》](library/classical.md#peripatetic-motion)、[《政治学》](library/classical.md#peripatetic-politics)、[《雅典政制》](library/classical.md#peripatetic-constitution)、[《修辞学》](library/classical.md#peripatetic-rhetoric)、[《诗学》](library/classical.md#peripatetic-poetics)、[《性格论》](library/classical.md#peripatetic-characters)、[《论古代医学》](library/classical.md#peripatetic-ancient)、[《论神圣病》](library/classical.md#peripatetic-sacred)、[《几何原本》](library/classical.md#peripatetic-elements) | 20 | 2 |
| [伊壁鸠鲁学派](library/classical.md#epicurean) | [《致美诺伊克斯书》](library/classical.md#epicurean-menoeceus)、[《致希罗多德书》](library/classical.md#epicurean-herodotus)、[《致皮托克勒斯书》](library/classical.md#epicurean-pythocles)、[《主要教说》](library/classical.md#epicurean-doctrines)、[《主要教说·快乐的限度》](library/classical.md#epicurean-limits)、[《物性论·微粒与偏斜》](library/classical.md#epicurean-lucretius)、[《物性论·心灵与死亡》](library/classical.md#epicurean-mortality)、[《物性论·语言的起源》](library/classical.md#epicurean-language)、[《论隐居之训》](library/classical.md#epicurean-obscurity) | 9 | 0 |
| [早期与罗马斯多亚学派](library/classical.md#stoicism) | [《名哲言行录·芝诺传中的逻辑学》](library/classical.md#stoicism-logic)、[《名哲言行录·芝诺传中的伦理学》](library/classical.md#stoicism-ethics)、[《名哲言行录·芝诺传中的物理学》](library/classical.md#stoicism-physics)、[《名哲言行录·阿里斯顿传》](library/classical.md#stoicism-ariston)、[《论天意》](library/classical.md#stoicism-providence)、[《论愤怒》](library/classical.md#stoicism-anger)、[《论幸福生活》](library/classical.md#stoicism-happy)、[《论生命之短暂》](library/classical.md#stoicism-brevity)、[《论恩惠》](library/classical.md#stoicism-benefits)、[《论仁慈》](library/classical.md#stoicism-clemency)、[《自然问题》](library/classical.md#stoicism-nature)、[《手册》](library/classical.md#stoicism-enchiridion)、[《论说集》](library/classical.md#stoicism-discourses)、[《沉思录》](library/classical.md#stoicism-meditations) | 14 | 0 |
| [皮浪派与学园怀疑论](library/classical.md#skepticism) | [《名哲言行录·皮浪传》](library/classical.md#skepticism-pyrrho)、[《名哲言行录·蒂蒙传》](library/classical.md#skepticism-timon)、[《名哲言行录·阿尔克西拉奥斯传》](library/classical.md#skepticism-academy)、[《学园派问题》](library/classical.md#skepticism-academica)、[《皮浪主义纲要·探究》](library/classical.md#skepticism-outlines)、[《皮浪主义纲要·显现》](library/classical.md#skepticism-appearances)、[《皮浪主义纲要·十式》](library/classical.md#skepticism-ten)、[《皮浪主义纲要·五式》](library/classical.md#skepticism-five)、[《皮浪主义纲要·怀疑用语》](library/classical.md#skepticism-phrases) | 9 | 0 |
| [西塞罗与普鲁塔克的伦理政治著作](library/classical.md#roman) | [《论共和国》](library/classical.md#roman-republic)、[《论义务》](library/classical.md#roman-duties)、[《论善恶的目的》](library/classical.md#roman-ends)、[《图斯库卢姆谈话录》](library/classical.md#roman-tusculan)、[《论友谊》](library/classical.md#roman-friendship)、[《论老年》](library/classical.md#roman-age)、[《论道德德性》](library/classical.md#roman-virtue)、[《如何辨别谄媚者与朋友》](library/classical.md#roman-flatterer)、[《论神罚的迟延》](library/classical.md#roman-delay)、[《论流放》](library/classical.md#roman-exile) | 10 | 0 |
| [新柏拉图主义](library/classical.md#neoplatonism) | [《九章集·论美》](library/classical.md#neoplatonism-beauty)、[《九章集·恶是什么》](library/classical.md#neoplatonism-evil)、[《九章集·永恒与时间》](library/classical.md#neoplatonism-time)、[《九章集·三个首要本体》](library/classical.md#neoplatonism-hypostases)、[《九章集·论善或太一》](library/classical.md#neoplatonism-one)、[《导论》](library/classical.md#neoplatonism-isagoge)、[《论戒食动物》](library/classical.md#neoplatonism-abstinence)、[《论宁芙的洞窟》](library/classical.md#neoplatonism-cave)、[《致阿涅波书》](library/classical.md#neoplatonism-anebo)、[《论秘仪》](library/classical.md#neoplatonism-mysteries)、[《柏拉图神学》](library/classical.md#neoplatonism-platonic)、[《欧几里得〈几何原本〉第一卷注》](library/classical.md#neoplatonism-euclid) | 12 | 0 |

<a id="area-medieval"></a>

## 教父、中世纪、文艺复兴与宗教改革

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [早期基督教护教与希腊拉丁教父](library/medieval.md#patristic) | [《第一护教辞》](library/medieval.md#patristic-justin)、[《第二护教辞》](library/medieval.md#patristic-justin-seed)、[《为基督徒申辩》](library/medieval.md#patristic-athenagoras)、[《论死者复活》](library/medieval.md#patristic-resurrection)、[《致丢格那妥书》](library/medieval.md#patristic-diognetus)、[《杂记》](library/medieval.md#patristic-clement)、[《导师》](library/medieval.md#patristic-instructor)、[《论原理》](library/medieval.md#patristic-origen)、[《驳凯尔苏斯》](library/medieval.md#patristic-celsus)、[《论灵魂》](library/medieval.md#patristic-tertullian)、[《护教篇》](library/medieval.md#patristic-apology)、[《论道成肉身》](library/medieval.md#patristic-athanasius)、[《创世六日讲道》](library/medieval.md#patristic-basil)、[《论人的受造》](library/medieval.md#patristic-nyssa)、[《论灵魂与复活》](library/medieval.md#patristic-macrina)、[《论教士的义务》](library/medieval.md#patristic-ambrose)、[《正统信仰阐释》](library/medieval.md#patristic-damascus) | 17 | 0 |
| [奥古斯丁](library/medieval.md#augustine) | [《忏悔录·时间》](library/medieval.md#augustine-time)、[《忏悔录·记忆》](library/medieval.md#augustine-memory)、[《忏悔录·意志》](library/medieval.md#augustine-will)、[《论基督教教义》](library/medieval.md#augustine-signs)、[《论三位一体》](library/medieval.md#augustine-trinity)、[《上帝之城·和平》](library/medieval.md#augustine-city)、[《上帝之城·人民》](library/medieval.md#augustine-people)、[《信望爱手册》](library/medieval.md#augustine-evil)、[《论恩典与自由意志》](library/medieval.md#augustine-grace) | 9 | 0 |
| [中世纪拉丁哲学与经院论辩](library/medieval.md#scholastic) | [《哲学的慰藉》](library/medieval.md#scholastic-consolation)、[《论实体如何因其存在而为善》](library/medieval.md#scholastic-hebdomadibus)、[《驳欧提刻与聂斯脱里》](library/medieval.md#scholastic-person)、[《独白篇》](library/medieval.md#scholastic-monologion)、[《宣讲篇》](library/medieval.md#scholastic-proslogion)、[《为愚人辩护》](library/medieval.md#scholastic-island)、[《答高尼罗》](library/medieval.md#scholastic-reply)、[《上帝为何成人》](library/medieval.md#scholastic-incarnation)、[《是与否》](library/medieval.md#scholastic-abelard)、[《致阿伯拉尔第一封信》](library/medieval.md#scholastic-letters)、[《我的苦难史》](library/medieval.md#scholastic-history)、[《〈箴言集〉笺注定本·启示的需要》](library/medieval.md#scholastic-scotus)、[《〈箴言集〉笺注定本·经文的充分性》](library/medieval.md#scholastic-scripture)、[《逻辑大全·共相》](library/medieval.md#scholastic-ockham)、[《逻辑大全·词项》](library/medieval.md#scholastic-terms) | 15 | 0 |
| [托马斯·阿奎那与托马斯主义](library/medieval.md#aquinas) | [《论存在者与本质》](library/medieval.md#aquinas-being)、[《论自然原理》](library/medieval.md#aquinas-nature)、[《论真理》](library/medieval.md#aquinas-truth)、[《反异教大全》](library/medieval.md#aquinas-gentiles)、[《论理智的单一性以驳阿威罗伊派》](library/medieval.md#aquinas-unity)、[《论世界的永恒性》](library/medieval.md#aquinas-eternity)、[《论君主政治》](library/medieval.md#aquinas-king)、[《神学大全·五路》](library/medieval.md#aquinas-ways)、[《神学大全·神名》](library/medieval.md#aquinas-analogy)、[《神学大全·法律》](library/medieval.md#aquinas-law)、[《神学大全·自然法》](library/medieval.md#aquinas-natural)、[《神学大全·自卫》](library/medieval.md#aquinas-defense) | 12 | 0 |
| [基督教神秘哲学与默观传统](library/medieval.md#mysticism) | [《论神名》](library/medieval.md#mysticism-names)、[《神秘神学》](library/medieval.md#mysticism-theology)、[《天阶体系》](library/medieval.md#mysticism-heaven)、[《心灵向上帝的旅程》](library/medieval.md#mysticism-bonaventure)、[《讲道集·灵魂的能力》](library/medieval.md#mysticism-eckhart)、[《神爱启示录》](library/medieval.md#mysticism-julian)、[《神圣天意对话录》](library/medieval.md#mysticism-catherine)、[《凯瑟琳书信集》](library/medieval.md#mysticism-letters)、[《效法基督》](library/medieval.md#mysticism-imitation)、[《自传》](library/medieval.md#mysticism-teresa) | 10 | 0 |
| [文艺复兴人文主义、政治与自然哲学](library/medieval.md#renaissance) | [《神曲·炼狱篇》](library/medieval.md#renaissance-dante)、[《登旺图山记》](library/medieval.md#renaissance-petrarch)、[《我的秘密》](library/medieval.md#renaissance-secret)、[《论〈玫瑰传奇〉的书信》](library/medieval.md#renaissance-christine)、[《女士之城的珍宝》](library/medieval.md#renaissance-treasure)、[《论有学识的无知》](library/medieval.md#renaissance-cusa)、[《论人的尊严》](library/medieval.md#renaissance-pico)、[《君主论》](library/medieval.md#renaissance-prince)、[《论李维》](library/medieval.md#renaissance-discourses)、[《乌托邦》](library/medieval.md#renaissance-utopia)、[《太阳城》](library/medieval.md#renaissance-sun)、[《愚人颂》](library/medieval.md#renaissance-folly)、[《宫廷人》](library/medieval.md#renaissance-courtier)、[《论自愿为奴》](library/medieval.md#renaissance-servitude)、[《随笔集·论食人者》](library/medieval.md#renaissance-montaigne)、[《随笔集·为雷蒙·塞邦辩护》](library/medieval.md#renaissance-apology)、[《论英雄的激情》](library/medieval.md#renaissance-bruno)、[《天体运行论·献辞》](library/medieval.md#renaissance-copernicus)、[《哥白尼天文学概要》](library/medieval.md#renaissance-kepler)、[《星际信使》](library/medieval.md#renaissance-messenger)、[《关于两大世界体系的对话》](library/medieval.md#renaissance-galileo)、[《论浮体》](library/medieval.md#renaissance-floating) | 22 | 0 |
| [宗教改革与特伦托会议](library/medieval.md#reformation) | [《九十五条论纲》](library/medieval.md#reformation-theses)、[《论基督徒的自由》](library/medieval.md#reformation-liberty)、[《加拉太书注释》](library/medieval.md#reformation-galatians)、[《奥格斯堡信纲》](library/medieval.md#reformation-augsburg)、[《基督教要义·认识》](library/medieval.md#reformation-calvin)、[《基督教要义·世俗治理》](library/medieval.md#reformation-government)、[《比利时信条》](library/medieval.md#reformation-belgic)、[《特伦托会议称义法令》](library/medieval.md#reformation-trent) | 8 | 0 |

<a id="area-early-modern"></a>

## 欧洲近代理性主义、经验主义与启蒙

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [培根与实验哲学](library/early-modern.md#bacon) | [《新工具·四种假象》](library/early-modern.md#bacon-organum)、[《新工具·热的形式》](library/early-modern.md#bacon-heat)、[《学术的进展》](library/early-modern.md#bacon-advancement)、[《新大西岛》](library/early-modern.md#bacon-atlantis)、[《瓦莱里乌斯·特米努斯：论自然的解释》](library/early-modern.md#bacon-terminus)、[《随笔集·论真理》](library/early-modern.md#bacon-truth)、[《怀疑派化学家》](library/early-modern.md#bacon-chymist)、[《关于颜色的实验与思考》](library/early-modern.md#bacon-colours)、[《自然哲学的数学原理》](library/early-modern.md#bacon-principia)、[《光学》](library/early-modern.md#bacon-opticks) | 10 | 0 |
| [笛卡尔](#descartes) | [《第一哲学沉思集》](#descartes-meditations-1)、[《谈谈方法》](#descartes-speech)、[《哲学原理》](#descartes-mechanism)、[《论灵魂的激情》](#descartes-training)、[《反驳与答辩》](#descartes-replies) | 24 | 24 |
| [笛卡尔时代的身心、自然与信仰](library/early-modern.md#cartesians) | [《伊丽莎白与笛卡尔通信》](library/early-modern.md#cartesians-elisabeth)、[《哲学书简》](library/early-modern.md#cartesians-letters)、[《自然哲学的基础》](library/early-modern.md#cartesians-nature)、[《炽焰世界》](library/early-modern.md#cartesians-world)、[《古今哲学原理》](library/early-modern.md#cartesians-conway)、[《论爱上帝》](library/early-modern.md#cartesians-masham)、[《关于德行或基督徒生活的随想》](library/early-modern.md#cartesians-education)、[《形而上学与宗教对话录》](library/early-modern.md#cartesians-malebranche)、[《论幸福》](library/early-modern.md#cartesians-gassendi)、[《思想录》](library/early-modern.md#cartesians-pascal)、[《致外省人书简》](library/early-modern.md#cartesians-provincial) | 11 | 0 |
| [斯宾诺莎](#spinoza) | [《伦理学》](#spinoza-ethics)、[《知性改进论》](#spinoza-intellect)、[《神学政治论》](#spinoza-theology)、[《政治论》](#spinoza-politics) | 15 | 9 |
| [莱布尼茨与同时代论辩](library/early-modern.md#leibniz) | [《单子论》](library/early-modern.md#leibniz-monad)、[《形而上学谈话》](library/early-modern.md#leibniz-discourse)、[《论第一真理》](library/early-modern.md#leibniz-truth)、[《论偶然性》](library/early-modern.md#leibniz-contingency)、[《关于知识、真理和观念的沉思》](library/early-modern.md#leibniz-knowledge)、[《人类理智新论》](library/early-modern.md#leibniz-newessays)、[《论事物的终极根源》](library/early-modern.md#leibniz-origin)、[《以理性为基础的自然与恩典的原则》](library/early-modern.md#leibniz-grace)、[《新系统》](library/early-modern.md#leibniz-system)、[《动力学试论》](library/early-modern.md#leibniz-dynamics)、[《神义论》](library/early-modern.md#leibniz-theodicy)、[《莱布尼茨与阿尔诺通信》](library/early-modern.md#leibniz-arnauld)、[《莱布尼茨与贝尔论辩》](library/early-modern.md#leibniz-bayle)、[《莱布尼茨与克拉克通信》](library/early-modern.md#leibniz-clarke) | 14 | 0 |
| [霍布斯与近代自然法](library/early-modern.md#hobbes) | [《战争与和平法》](library/early-modern.md#hobbes-war)、[《海洋自由论》](library/early-modern.md#hobbes-seas)、[《论物体》](library/early-modern.md#hobbes-body)、[《论公民》](library/early-modern.md#hobbes-citizen)、[《利维坦·自然状态》](library/early-modern.md#hobbes-state)、[《利维坦·契约》](library/early-modern.md#hobbes-covenant)、[《利维坦·人格与授权》](library/early-modern.md#hobbes-authority)、[《利维坦·臣民的自由》](library/early-modern.md#hobbes-liberty)、[《论自由与必然》](library/early-modern.md#hobbes-necessity) | 9 | 0 |
| [洛克与经验论](library/early-modern.md#locke) | [《人类理解论·天赋原则》](library/early-modern.md#locke-innate)、[《人类理解论·观念来源》](library/early-modern.md#locke-ideas)、[《人类理解论·两类性质》](library/early-modern.md#locke-qualities)、[《人类理解论·同一与差异》](library/early-modern.md#locke-person)、[《人类理解论·种名》](library/early-modern.md#locke-language)、[《人类理解论·概率》](library/early-modern.md#locke-probability)、[《论理解力的指导》](library/early-modern.md#locke-conduct)、[《政府论·财产权》](library/early-modern.md#locke-property)、[《政府论·同意》](library/early-modern.md#locke-consent)、[《论宗教宽容》](library/early-modern.md#locke-toleration) | 10 | 0 |
| [贝克莱与非物质论](library/early-modern.md#berkeley) | [《视觉新论·距离》](library/early-modern.md#berkeley-vision)、[《视觉新论·可见与可触》](library/early-modern.md#berkeley-touch)、[《人类知识原理·抽象》](library/early-modern.md#berkeley-abstraction)、[《人类知识原理·存在》](library/early-modern.md#berkeley-esse)、[《海拉斯与斐洛诺斯的三篇对话》](library/early-modern.md#berkeley-dialogues)、[《提问者》](library/early-modern.md#berkeley-querist) | 6 | 0 |
| [休谟](#hume) | [《人性论》](#hume-impressions)、[《人类理解研究》](#hume-dependence)、[《道德原则研究》](#hume-justice)、[《自然宗教对话录》](#hume-dialogues)、[《宗教的自然史》](#hume-preservation)、[《论激情》](#hume-mixture)、[《论灵魂不朽》](#hume-beforebirth)、[《英国史》](#hume-chiefs)、[《人性论摘要》](#hume-abstract-custom)、[《一位绅士给爱丁堡友人的信》](#hume-letter-cause)、[《论趣味的标准》](#hume-taste-judge)、[《论原始契约》](#hume-contract-exit)、[《论贸易平衡》](#hume-trade-balance) | 25 | 17 |
| [英国道德感学派与伦理争论](library/early-modern.md#sentiments) | [《德性或功绩研究》](library/early-modern.md#sentiments-virtue)、[《论机智与幽默的自由》](library/early-modern.md#sentiments-wit)、[《蜜蜂的寓言》](library/early-modern.md#sentiments-bees)、[《论人性讲道集》](library/early-modern.md#sentiments-butler)、[《论德性或道德善观念的起源》](library/early-modern.md#sentiments-hutcheson)、[《论美、秩序、和谐与设计观念的起源》](library/early-modern.md#sentiments-beauty)、[《道德主要问题评论》](library/early-modern.md#sentiments-price)、[《道德情操论·同感》](library/early-modern.md#sentiments-smith)、[《道德情操论·自我判断》](library/early-modern.md#sentiments-spectator)、[《论同情书简》](library/early-modern.md#sentiments-grouchy) | 10 | 0 |
| [苏格兰常识哲学与社会史](library/early-modern.md#commonsense) | [《依常识原理探究人类心灵》](library/early-modern.md#commonsense-mind)、[《人的理智能力论·记忆》](library/early-modern.md#commonsense-memory)、[《人的理智能力论·判断》](library/early-modern.md#commonsense-judgment)、[《人的行动能力论》](library/early-modern.md#commonsense-active)、[《文明社会史论》](library/early-modern.md#commonsense-civil)、[《天文学史》](library/early-modern.md#commonsense-astronomy) | 6 | 0 |
| [法国启蒙、百科全书派与唯物论](library/early-modern.md#lumieres) | [《论法的精神》](library/early-modern.md#lumieres-laws)、[《波斯人信札》](library/early-modern.md#lumieres-letters)、[《哲学通信》](library/early-modern.md#lumieres-england)、[《论宽容》](library/early-modern.md#lumieres-tolerance)、[《老实人》](library/early-modern.md#lumieres-candide)、[《百科全书·序论》](library/early-modern.md#lumieres-encyclopedia)、[《关于盲人的信》](library/early-modern.md#lumieres-blind)、[《达朗贝尔的梦》](library/early-modern.md#lumieres-dream)、[《布干维尔航行记补篇》](library/early-modern.md#lumieres-tahiti)、[《感觉论》](library/early-modern.md#lumieres-sensation)、[《人是机器》](library/early-modern.md#lumieres-machine)、[《论精神》](library/early-modern.md#lumieres-interest)、[《自然体系》](library/early-modern.md#lumieres-nature)、[《人类精神进步史表纲要》](library/early-modern.md#lumieres-progress) | 14 | 0 |
| [卢梭与启蒙时期的社会批判](library/early-modern.md#rousseau) | [《论科学与艺术》](library/early-modern.md#rousseau-arts)、[《论人类不平等的起源和基础》](library/early-modern.md#rousseau-inequality)、[《社会契约论·社会公约》](library/early-modern.md#rousseau-contract)、[《社会契约论·公意》](library/early-modern.md#rousseau-will)、[《社会契约论·公民宗教》](library/early-modern.md#rousseau-religion)、[《爱弥儿》](library/early-modern.md#rousseau-emile)、[《忏悔录》](library/early-modern.md#rousseau-confessions)、[《一个孤独漫步者的遐想》](library/early-modern.md#rousseau-reveries) | 8 | 0 |
| [近代女性哲学与平权论争](library/early-modern.md#egalite) | [《给女士们的严肃建议》](library/early-modern.md#egalite-proposal)、[《婚姻反思》](library/early-modern.md#egalite-marriage)、[《妇女和女性公民权利宣言》](library/early-modern.md#egalite-woman)、[《论准许妇女享有公民权》](library/early-modern.md#egalite-condorcet)、[《女权辩护》](library/early-modern.md#egalite-rights)、[《人权辩护》](library/early-modern.md#egalite-men)、[《论两性平等与妇女处境书简》](library/early-modern.md#egalite-grimke)、[《妇女参政权》](library/early-modern.md#egalite-vote)、[《妇女的屈从地位》](library/early-modern.md#egalite-mill)、[《妇女与社会主义》](library/early-modern.md#egalite-bebel) | 10 | 0 |

<a id="area-nineteenth"></a>

## 德国古典哲学与十九世纪思潮

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [康德](#kant) | [《道德形而上学奠基》](#kant-groundwork)、[《实践理性批判》](#kant-practical-reason)、[《道德形而上学》](#kant-morals)、[《纯粹理性批判》](#kant-pure-reason)、[《未来形而上学导论》](#kant-prolegomena)、[《判断力批判》](#kant-judgment)、[《答复这个问题：什么是启蒙？》](#kant-enlightenment)、[《论永久和平》](#kant-peace) | 9 | 1 |
| [德国观念论：费希特与谢林](library/nineteenth.md#idealism) | [《论知识学的概念》](library/nineteenth.md#idealism-science)、[《知识学概论》](library/nineteenth.md#idealism-outline)、[《人的使命》](library/nineteenth.md#idealism-vocation)、[《自然法权基础》](library/nineteenth.md#idealism-right)、[《封闭的商业国》](library/nineteenth.md#idealism-state)、[《论语言能力和语言的起源》](library/nineteenth.md#idealism-language)、[《对德意志民族的演讲》](library/nineteenth.md#idealism-education)、[《先验唯心论体系》](library/nineteenth.md#idealism-transcendental)、[《近代哲学史讲演录》](library/nineteenth.md#idealism-history) | 9 | 0 |
| [黑格尔](#hegel) | [《逻辑学》](#hegel-logic-being)、[《哲学全书》](#hegel-encyclopedia)、[《精神现象学》](#hegel-phenomenology)、[《法哲学原理》](#hegel-right)、[《谁在抽象地思维？》](#hegel-abstraction)、[《哲学史讲演录》](#hegel-history-philosophy)、[《美学讲演录》](#hegel-aesthetics) | 9 | 0 |
| [德语启蒙与浪漫主义](library/nineteenth.md#romanticism) | [《拉奥孔》](library/nineteenth.md#romanticism-laocoon)、[《人类的教育》](library/nineteenth.md#romanticism-education)、[《智者纳坦》](library/nineteenth.md#romanticism-rings)、[《论语言的起源》](library/nineteenth.md#romanticism-origin)、[《审美教育书简》](library/nineteenth.md#romanticism-play)、[《论宗教》](library/nineteenth.md#romanticism-religion)、[《基督教世界或欧洲》](library/nineteenth.md#romanticism-europe)、[《历史哲学》](library/nineteenth.md#romanticism-history) | 8 | 0 |
| [黑格尔之后的宗教与个体问题](library/nineteenth.md#posthegel) | [《基督教的本质》](library/nineteenth.md#posthegel-essence)、[《未来哲学原理》](library/nineteenth.md#posthegel-future)、[《黑格尔哲学批判》](library/nineteenth.md#posthegel-critique)、[《唯一者及其所有物》](library/nineteenth.md#posthegel-ego)、[《恐惧与战栗》](library/nineteenth.md#posthegel-faith)、[《非此即彼·间奏曲》](library/nineteenth.md#posthegel-aphorisms)、[《基督教的操练》](library/nineteenth.md#posthegel-practice) | 7 | 0 |
| [叔本华与意志哲学](library/nineteenth.md#schopenhauer) | [《论充足理由律的四重根》](library/nineteenth.md#schopenhauer-root)、[《作为意志和表象的世界·表象》](library/nineteenth.md#schopenhauer-presentation)、[《作为意志和表象的世界·身体》](library/nineteenth.md#schopenhauer-body)、[《作为意志和表象的世界·艺术》](library/nineteenth.md#schopenhauer-art)、[《作为意志和表象的世界·否定》](library/nineteenth.md#schopenhauer-denial)、[《论道德的基础》](library/nineteenth.md#schopenhauer-compassion)、[《论辩术》](library/nineteenth.md#schopenhauer-debate)、[《人生的智慧》](library/nineteenth.md#schopenhauer-wisdom) | 8 | 0 |
| [尼采](library/nineteenth.md#nietzsche) | [《悲剧的诞生》](library/nineteenth.md#nietzsche-tragedy)、[《不合时宜的考察·历史对于人生的利弊》](library/nineteenth.md#nietzsche-history)、[《人性的，太人性的》](library/nineteenth.md#nietzsche-human)、[《朝霞》](library/nineteenth.md#nietzsche-dawn)、[《快乐的科学·疯子》](library/nineteenth.md#nietzsche-madman)、[《快乐的科学·最大的重负》](library/nineteenth.md#nietzsche-return)、[《查拉图斯特拉如是说》](library/nineteenth.md#nietzsche-zarathustra)、[《善恶的彼岸》](library/nineteenth.md#nietzsche-beyond)、[《论道德的谱系·善恶与好坏》](library/nineteenth.md#nietzsche-genealogy)、[《论道德的谱系·负债与罪责》](library/nineteenth.md#nietzsche-debt)、[《偶像的黄昏》](library/nineteenth.md#nietzsche-idols)、[《瞧，这个人》](library/nineteenth.md#nietzsche-ecce) | 12 | 0 |
| [实证主义与十九世纪科学方法](library/nineteenth.md#positivism) | [《实证哲学教程》](library/nineteenth.md#positivism-comte)、[《实证主义概论》](library/nineteenth.md#positivism-positive)、[《孔德与实证主义》](library/nineteenth.md#positivism-assessment)、[《逻辑体系》](library/nineteenth.md#positivism-induction)、[《更新的新工具》](library/nineteenth.md#positivism-consilience)、[《逻辑的数学分析》](library/nineteenth.md#positivism-logic)、[《物种起源》](library/nineteenth.md#positivism-species)、[《人类的由来》](library/nineteenth.md#positivism-morals)、[《第一原理》](library/nineteenth.md#positivism-spencer)、[《伦理学资料》](library/nineteenth.md#positivism-ethics)、[《进化论与伦理学》](library/nineteenth.md#positivism-huxley)、[《信念伦理学》](library/nineteenth.md#positivism-belief)、[《自然神学》](library/nineteenth.md#positivism-paley) | 13 | 0 |
| [功利主义与英国伦理学](library/nineteenth.md#utilitarianism) | [《道德与立法原理导论·效用》](library/nineteenth.md#utilitarianism-principle)、[《道德与立法原理导论·苦乐衡量》](library/nineteenth.md#utilitarianism-calculus)、[《道德与立法原理导论·惩罚》](library/nineteenth.md#utilitarianism-punishment)、[《政府片论》](library/nineteenth.md#utilitarianism-government)、[《功利主义·快乐的质》](library/nineteenth.md#utilitarianism-quality)、[《功利主义·证明》](library/nineteenth.md#utilitarianism-proof)、[《功利主义·正义》](library/nineteenth.md#utilitarianism-justice)、[《论自由·思想与讨论》](library/nineteenth.md#utilitarianism-speech)、[《论自由·社会权力的界限》](library/nineteenth.md#utilitarianism-harm)、[《代议制政府》](library/nineteenth.md#utilitarianism-representation)、[《伦理学方法》](library/nineteenth.md#utilitarianism-methods)、[《道德科学纲要》](library/nineteenth.md#utilitarianism-bain) | 12 | 0 |
| [古典政治经济学与社会批评](library/nineteenth.md#economy) | [《国富论·分工》](library/nineteenth.md#economy-division)、[《国富论·价值》](library/nineteenth.md#economy-value)、[《国富论·进口限制》](library/nineteenth.md#economy-trade)、[《人口原理》](library/nineteenth.md#economy-population)、[《政治经济学及赋税原理》](library/nineteenth.md#economy-rent)、[《政治经济学若干未决问题论文集》](library/nineteenth.md#economy-method)、[《论机器和制造业的经济》](library/nineteenth.md#economy-machinery)、[《给这最后来的》](library/nineteenth.md#economy-ruskin) | 8 | 0 |
| [共和主义、宪政与自由主义](library/nineteenth.md#liberalism) | [《自由法》](library/nineteenth.md#liberalism-winstanley)、[《大洋国》](library/nineteenth.md#liberalism-harrington)、[《常识》](library/nineteenth.md#liberalism-paine)、[《联邦党人文集·党争》](library/nineteenth.md#liberalism-factions)、[《联邦党人文集·制衡》](library/nineteenth.md#liberalism-checks)、[《联邦党人文集·司法》](library/nineteenth.md#liberalism-judiciary)、[《对新宪法的观察》](library/nineteenth.md#liberalism-warren)、[《法国革命论》](library/nineteenth.md#liberalism-burke)、[《人权论》](library/nineteenth.md#liberalism-paine-rights)、[《古代人的自由与现代人的自由》](library/nineteenth.md#liberalism-constant)、[《论美国的民主·多数》](library/nineteenth.md#liberalism-tocqueville)、[《论美国的民主·结社》](library/nineteenth.md#liberalism-association)、[《法律》](library/nineteenth.md#liberalism-law)、[《论犯罪与刑罚》](library/nineteenth.md#liberalism-penalty) | 14 | 0 |
| [早期社会主义、互助论与无政府主义](library/nineteenth.md#socialism) | [《自然法典》](library/nineteenth.md#socialism-code)、[《一个日内瓦居民给当代人的信》](library/nineteenth.md#socialism-simon)、[《四种运动和普遍命运的理论》](library/nineteenth.md#socialism-fourier)、[《新社会观》](library/nineteenth.md#socialism-owen)、[《论工厂制度的影响》](library/nineteenth.md#socialism-factory)、[《什么是所有权？》](library/nineteenth.md#socialism-property)、[《经济矛盾的体系，或贫困的哲学》](library/nineteenth.md#socialism-contradictions)、[《上帝与国家》](library/nineteenth.md#socialism-authority)、[《互助论》](library/nineteenth.md#socialism-mutual)、[《面包的征服》](library/nineteenth.md#socialism-bread)、[《懒惰权》](library/nineteenth.md#socialism-leisure)、[《回顾：2000至1887年》](library/nineteenth.md#socialism-bellamy)、[《乌有乡消息》](library/nineteenth.md#socialism-morris) | 13 | 0 |
| [美国超验主义及其思想背景](library/nineteenth.md#transcendentalism) | [《意志自由论》](library/nineteenth.md#transcendentalism-will)、[《论真正德性的本性》](library/nineteenth.md#transcendentalism-virtue)、[《论自然》](library/nineteenth.md#transcendentalism-nature)、[《论自立》](library/nineteenth.md#transcendentalism-self)、[《经验》](library/nineteenth.md#transcendentalism-experience)、[《瓦尔登湖》](library/nineteenth.md#transcendentalism-walden)、[《论公民的不服从》](library/nineteenth.md#transcendentalism-resistance)、[《十九世纪的女性》](library/nineteenth.md#transcendentalism-woman) | 8 | 0 |
| [非裔美国思想、废奴与公民权](library/nineteenth.md#abolition) | [《沃克的呼吁》](library/nineteenth.md#abolition-appeal)、[《弗雷德里克·道格拉斯自述》](library/nineteenth.md#abolition-literacy)、[《我的奴隶生涯与我的自由》](library/nineteenth.md#abolition-bondage)、[《女奴生平纪事》](library/nineteenth.md#abolition-jacobs)、[《美国有色人种的处境、提升、迁徙与命运》](library/nineteenth.md#abolition-delany)、[《来自南方的声音》](library/nineteenth.md#abolition-cooper)、[《红色记录》](library/nineteenth.md#abolition-wells)、[《南方恐怖》](library/nineteenth.md#abolition-southern) | 8 | 0 |
| [俄国宗教哲学与白银时代](library/nineteenth.md#russian) | [《卡拉马佐夫兄弟》](library/nineteenth.md#russian-ivan)、[《善的辩护》](library/nineteenth.md#russian-good)、[《关于战争、进步与世界历史终结的三篇对话》](library/nineteenth.md#russian-war)、[《无根据性的颂歌》](library/nineteenth.md#russian-groundless)、[《哲学与认识论》](library/nineteenth.md#russian-knowledge)、[《经济哲学》](library/nineteenth.md#russian-economy)、[《作为哲学类型的伊万·卡拉马佐夫》](library/nineteenth.md#russian-lecture)、[《自由哲学》](library/nineteenth.md#russian-freedom)、[《创造的意义》](library/nineteenth.md#russian-creation)、[《俄罗斯思想》](library/nineteenth.md#russian-idea) | 10 | 0 |

<a id="area-marxism"></a>

## 马克思主义与批判理论

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [马克思主义哲学](#marx) | [《资本论》](#marx-capital-i)、[《1844年经济学哲学手稿》](#marx-manuscripts)、[《关于费尔巴哈的提纲》](#marx-feuerbach)、[《德意志意识形态》](#marx-german-ideology)、[《共产党宣言》](#marx-manifesto)、[《〈政治经济学批判〉序言》](#marx-preface)、[《哥达纲领批判》](#marx-gotha)、[《反杜林论》](#marx-anti-duhring) | 10 | 0 |
| [历史唯物主义与辩证唯物主义](library/marxism.md#materialism) | [《唯物史观》](library/marxism.md#materialism-history)、[《唯物史观·辩证法》](library/marxism.md#materialism-dialectic)、[《马克思主义的停滞和进步》](library/marxism.md#materialism-progress)、[《唯物主义和经验批判主义》](library/marxism.md#materialism-matter)、[《唯物主义和经验批判主义·自然科学革命》](library/marxism.md#materialism-physics)、[《哲学笔记·辩证法摘要》](library/marxism.md#materialism-notes)、[《论战斗唯物主义的意义》](library/marxism.md#materialism-journal)、[《什么是无产阶级文化及其是否可能》](library/marxism.md#materialism-culture)、[《论辩证唯物主义和历史唯物主义》](library/marxism.md#materialism-manual)、[《辩证逻辑》](library/marxism.md#materialism-logic)、[《当代科学的哲学与方法论》](library/marxism.md#materialism-method) | 11 | 0 |
| [西方马克思主义与实践哲学](library/marxism.md#western-marxism) | [《历史与阶级意识》](library/marxism.md#western-marxism-class)、[《历史与阶级意识·新版序言》](library/marxism.md#western-marxism-preface)、[《马克思主义和哲学》](library/marxism.md#western-marxism-theory)、[《狱中札记·知识分子》](library/marxism.md#western-marxism-intellectuals)、[《意识形态和意识形态国家机器》](library/marxism.md#western-marxism-apparatus)、[《英国的列宁》](library/marxism.md#western-marxism-worker)、[《马克思的异化理论》](library/marxism.md#western-marxism-alien)、[《哲学与革命》](library/marxism.md#western-marxism-humanism) | 8 | 0 |
| [法兰克福学派与批判理论](library/marxism.md#frankfurt) | [《哲学的社会功能》](library/marxism.md#frankfurt-function)、[《启蒙辩证法·文化工业》](library/marxism.md#frankfurt-culture)、[《机械复制时代的艺术作品》](library/marxism.md#frankfurt-art)、[《理性与革命》](library/marxism.md#frankfurt-reason)、[《逃避自由·性格与社会过程》](library/marxism.md#frankfurt-character)、[《认识与兴趣（Knowledge and Human Interests）》](library/marxism.md#frankfurt-interest)、[《交往行为理论》](library/marxism.md#frankfurt-communication)、[《为承认而斗争》](library/marxism.md#frankfurt-recognition) | 8 | 0 |

<a id="area-continental"></a>

## 现象学、存在哲学、解释学与结构主义

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [生命哲学与过程哲学](library/continental.md#process) | [《创造进化论》](library/continental.md#process-evolution)、[《物质与记忆》](library/continental.md#process-memory)、[《自然的概念》](library/continental.md#process-nature)、[《过程与实在》](library/continental.md#process-organism)、[《宗教经验之种种》](library/continental.md#process-experience) | 5 | 0 |
| [现象学与生活世界](library/continental.md#phenomenology) | [《从经验立场出发的心理学》](library/continental.md#phenomenology-brentano)、[《逻辑研究》](library/continental.md#phenomenology-research)、[《纯粹现象学通论》](library/continental.md#phenomenology-ideas)、[《欧洲科学的危机与超越论的现象学》](library/continental.md#phenomenology-crisis)、[《现象学的基本问题》](library/continental.md#phenomenology-being)、[《行为的结构》](library/continental.md#phenomenology-body)、[《知觉现象学》](library/continental.md#phenomenology-perception)、[《论多重实在》](library/continental.md#phenomenology-realities) | 8 | 0 |
| [生存哲学、存在主义及其论争](library/continental.md#existential) | [《存在与时间》](library/continental.md#existential-time)、[《论我的哲学》](library/continental.md#existential-jaspers)、[《存在与虚无》](library/continental.md#existential-nothing)、[《存在主义是一种人道主义》](library/continental.md#existential-humanism)、[《方法问题》](library/continental.md#existential-method)、[《辩证理性批判》](library/continental.md#existential-critique)、[《西西弗神话》](library/continental.md#existential-camus)、[《总体与无限》](library/continental.md#existential-face) | 8 | 0 |
| [解释学与哲学对话](library/continental.md#hermeneutics) | [《精神科学引论》](library/continental.md#hermeneutics-dilthey)、[《黑格尔导读》](library/continental.md#hermeneutics-kojeve)、[《逻辑与实存》](library/continental.md#hermeneutics-logic)、[《真理与方法》](library/continental.md#hermeneutics-truth)、[《时间与叙事》](library/continental.md#hermeneutics-time)、[《我与你》](library/continental.md#hermeneutics-thou) | 6 | 0 |
| [结构语言学、符号学与人类学](library/continental.md#structural) | [《第三次普通语言学课程》](library/continental.md#structural-course)、[《语音与意义六讲》](library/continental.md#structural-sound)、[《结构人类学》](library/continental.md#structural-kinship)、[《野性的思维》](library/continental.md#structural-history)、[《符号学原理》](library/continental.md#structural-semiology)、[《语言与心智》](library/continental.md#structural-language) | 6 | 0 |
| [后结构主义、解构与后现代论争](library/continental.md#poststructural) | [《知识考古学》](library/continental.md#poststructural-archive)、[《规训与惩罚》](library/continental.md#poststructural-prison)、[《论文字学》](library/continental.md#poststructural-writing)、[《千高原》](library/continental.md#poststructural-rhizome)、[《景观社会》](library/continental.md#poststructural-spectacle)、[《后现代状况》](library/continental.md#poststructural-condition)、[《后现代主义，或晚期资本主义的文化逻辑》](library/continental.md#poststructural-culture) | 7 | 0 |

<a id="area-logic"></a>

## 逻辑、分析哲学与实用主义

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [实用主义与新实用主义](library/logic.md#pragmatism) | [《信念的确定》](library/logic.md#pragmatism-fix)、[《怎样使我们的观念清楚》](library/logic.md#pragmatism-clear)、[《什么是符号》](library/logic.md#pragmatism-sign)、[《信仰的意志》](library/logic.md#pragmatism-option)、[《实用主义》](library/logic.md#pragmatism-squirrel)、[《我们怎样思维》](library/logic.md#pragmatism-inquiry)、[《民主主义与教育》](library/logic.md#pragmatism-learning)、[《确定性的寻求》](library/logic.md#pragmatism-certainty)、[《科学与视角的客观性》](library/logic.md#pragmatism-perspective)、[《实用主义与社会学》](library/logic.md#pragmatism-truth)、[《实用主义的后果》](library/logic.md#pragmatism-consequences) | 11 | 0 |
| [数理逻辑、逻辑主义与数学基础](library/logic.md#logicism) | [《思维规律研究》](library/logic.md#logicism-boole)、[《概念文字》](library/logic.md#logicism-frege)、[《算术基础》](library/logic.md#logicism-number)、[《数理逻辑的哲学重要性》](library/logic.md#logicism-russell)、[《数理哲学导论》](library/logic.md#logicism-intro)、[《数学基础》](library/logic.md#logicism-hilbert)、[《直觉主义剑桥讲演》](library/logic.md#logicism-brouwer)、[《论《数学原理》及相关系统中的形式不可判定命题Ⅰ》](library/logic.md#logicism-godel)、[《从哲学观点看数学基础的现代发展》](library/logic.md#logicism-lecture)、[《初等数论的一个不可解问题》](library/logic.md#logicism-church)、[《论可计算数及其在判定问题中的应用》](library/logic.md#logicism-turing) | 11 | 0 |
| [分析哲学与维特根斯坦](library/logic.md#analytic) | [《论意义与指称》](library/logic.md#analytic-sense)、[《论指称》](library/logic.md#analytic-denote)、[《论指称（On Referring）》](library/logic.md#analytic-referring)、[《哲学问题》](library/logic.md#analytic-table)、[《神秘主义与逻辑》](library/logic.md#analytic-mysticism)、[《逻辑哲学论》](library/logic.md#analytic-tractatus)、[《哲学讲演录》](library/logic.md#analytic-lecture)、[《哲学研究》](library/logic.md#analytic-games)、[《哲学研究·遵守规则》](library/logic.md#analytic-rules)、[《论确定性》](library/logic.md#analytic-hinge)、[《回应法恩的模态方案出了什么问题？》](library/logic.md#analytic-nencha) | 12 | 2 |
| [语言哲学与语用学](library/logic.md#language) | [《如何以言行事》](library/logic.md#language-actions)、[《意义》](library/logic.md#language-meaning)、[《命名与必然性》](library/logic.md#language-proper)、[《“意义”的意义》](library/logic.md#language-water)、[《个人主义与心灵》](library/logic.md#language-arthritis)、[《行动、理由与原因》](library/logic.md#language-reason) | 6 | 0 |
| [当代知识论与形而上学](library/logic.md#knowledge) | [《得到辩护的真信念是知识吗》](library/logic.md#knowledge-gettier)、[《认识不正义》](library/logic.md#knowledge-injustice)、[《足够真实（True Enough）》](library/logic.md#knowledge-understanding)、[《克服认识论》](library/logic.md#knowledge-overcome)、[《因果性》](library/logic.md#knowledge-cause)、[《理由与人格》](library/logic.md#knowledge-identity) | 6 | 0 |

<a id="area-science"></a>

## 科学哲学、心灵与人文科学

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [经验批判、逻辑经验主义与物理哲学](library/science.md#vienna) | [《感觉的分析》](library/science.md#vienna-sensation)、[《科学与方法·空间的相对性》](library/science.md#vienna-space)、[《认识论与现代物理学》](library/science.md#vienna-schlick)、[《现代物理学的逻辑》](library/science.md#vienna-operation)、[《与爱因斯坦关于原子物理学认识论问题的讨论》](library/science.md#vienna-bohr)、[《答我的批评者》](library/science.md#vienna-einstein)、[《物理学和哲学》](library/science.md#vienna-physics)、[《物理学的哲学基础》](library/science.md#vienna-theory)、[《经验主义的两个教条》](library/science.md#vienna-dogmas) | 9 | 0 |
| [科学解释、归纳与科学史](library/science.md#science) | [《概率论·纯粹归纳》](library/science.md#science-induction)、[《科学解释的逻辑研究》](library/science.md#science-explain)、[《事实、虚构和预测》](library/science.md#science-green)、[《客观知识》](library/science.md#science-popper)、[《科学革命的结构》](library/science.md#science-revolution)、[《反对方法》](library/science.md#science-method)、[《偶然性与必然性》](library/science.md#science-ethic) | 7 | 0 |
| [心灵哲学与计算观](library/science.md#mind) | [《计算机器与智能》](library/science.md#mind-machine)、[《心灵、大脑与程序》](library/science.md#mind-chinese)、[《成为一只蝙蝠是什么样》](library/science.md#mind-bat)、[《副现象的感质》](library/science.md#mind-mary)、[《功能主义的难题》](library/science.md#mind-function)、[《疯人的痛和火星人的痛》](library/science.md#mind-pain)、[《直面意识难题》](library/science.md#mind-hard)、[《我们活在计算机模拟之中吗》](library/science.md#mind-simulation) | 8 | 0 |
| [实验心理学、行为主义与认知发展](library/science.md#psychology) | [《知觉的事实》](library/science.md#psychology-perception)、[《心理学纲要》](library/science.md#psychology-outline)、[《行为主义者眼中的心理学》](library/science.md#psychology-behavior)、[《格式塔心理学原理》](library/science.md#psychology-gestalt)、[《心理学危机的历史意义》](library/science.md#psychology-crisis)、[《思维与语言》](library/science.md#psychology-thought)、[《发生认识论》](library/science.md#psychology-genetic)、[《认知思想的起源》](library/science.md#psychology-operant) | 8 | 0 |
| [精神分析、分析心理学与存在分析](library/science.md#psychoanalysis) | [《精神分析新论》](library/science.md#psychoanalysis-freud)、[《梦的解析》](library/science.md#psychoanalysis-dream)、[《生命对你意味着什么》](library/science.md#psychoanalysis-adler)、[《分析心理学的基本假设》](library/science.md#psychoanalysis-jung)、[《经验的政治》](library/science.md#psychoanalysis-laing) | 5 | 0 |
| [社会理论与社会科学方法](library/science.md#sociology) | [《社会学的定义》](library/science.md#sociology-weber)、[《普通社会学纲要》](library/science.md#sociology-pareto)、[《社会行动的结构》](library/science.md#sociology-parsons)、[《社会的构成》](library/science.md#sociology-giddens)、[《阶级与分类》](library/science.md#sociology-class)、[《实证经济学的方法论》](library/science.md#sociology-method) | 6 | 0 |

<a id="area-society"></a>

## 伦理、政治、法律与艺术

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [当代规范伦理与应用伦理](library/society.md#ethics) | [《伦理学原理》](library/society.md#ethics-good)、[《现代道德哲学（Modern Moral Philosophy）》](library/society.md#ethics-modern)、[《作为公平的正义》](library/society.md#ethics-justice)、[《堕胎问题与双重效果原则》](library/society.md#ethics-effect)、[《为堕胎辩护》](library/society.md#ethics-rights)、[《饥荒、富裕与道德》](library/society.md#ethics-aid)、[《什么的平等》](library/society.md#ethics-equality)、[《追寻美德》](library/society.md#ethics-virtue) | 8 | 0 |
| [二十世纪政治哲学与公共制度](library/society.md#politics) | [《人的境况》](library/society.md#politics-arendt)、[《政治的概念》](library/society.md#politics-schmitt)、[《两种自由概念》](library/society.md#politics-berlin)、[《知识在社会中的运用》](library/society.md#politics-hayek)、[《正义论》](library/society.md#politics-rawls)、[《无政府、国家与乌托邦》](library/society.md#politics-nozick)、[《正义诸领域》](library/society.md#politics-walzer)、[《自由主义与正义的局限》](library/society.md#politics-sandel)、[《公共事物的治理之道》](library/society.md#politics-ostrom)、[《共和主义》](library/society.md#politics-pettit) | 10 | 0 |
| [法哲学与现代法理学](library/society.md#law) | [《法理学的范围》](library/society.md#law-austin)、[《法哲学导论》](library/society.md#law-pound)、[《纯粹法理论》](library/society.md#law-kelsen)、[《制定法的不法与超制定法的法》](library/society.md#law-radbruch)、[《法律的概念》](library/society.md#law-hart)、[《实证主义与法律和道德的分离》](library/society.md#law-separation)、[《实证主义与忠于法律》](library/society.md#law-fidelity)、[《法律的道德性》](library/society.md#law-fuller)、[《洞穴奇案》](library/society.md#law-cave)、[《规则模式》](library/society.md#law-dworkin)、[《法律的权威》](library/society.md#law-raz) | 11 | 0 |
| [女性主义哲学与性别理论](library/society.md#feminism) | [《第二性》](library/society.md#feminism-second)、[《女性低劣的神话》](library/society.md#feminism-myth)、[《女性的奥秘》](library/society.md#feminism-mystique)、[《女性，最漫长的革命》](library/society.md#feminism-revolution)、[《性政治》](library/society.md#feminism-politics)、[《性的辩证法》](library/society.md#feminism-dialectic)、[《表演行为与性别构成》](library/society.md#feminism-perform)、[《绘制边缘》](library/society.md#feminism-map)、[《性别与种族是什么、我们希望它们是什么》](library/society.md#feminism-constructed) | 9 | 0 |
| [女性主义知识论与社会批判](library/society.md#standpoint) | [《情境知识》](library/society.md#standpoint-situation)、[《再思立场认识论》](library/society.md#standpoint-strong)、[《男人创造的语言》](library/society.md#standpoint-speech)、[《为需要而斗争》](library/society.md#standpoint-needs)、[《女性主义与后现代主义》](library/society.md#standpoint-alliance) | 5 | 0 |
| [环境伦理、生态思想与技术哲学](library/society.md#environment) | [《生态危机的历史根源》](library/society.md#environment-roots)、[《公地的悲剧》](library/society.md#environment-commons)、[《浅层与深层的长远生态运动》](library/society.md#environment-deep)、[《盖娅，地球生命的新视野》](library/society.md#environment-gaia)、[《沙乡年鉴》](library/society.md#environment-land)、[《技术物有政治性吗》](library/society.md#environment-artifact)、[《技术的追问》](library/society.md#environment-question) | 7 | 0 |
| [近现代艺术哲学与美学](library/society.md#aesthetics) | [《艺术是什么？》](library/society.md#aesthetics-tolstoy)、[《美学原理》](library/society.md#aesthetics-croce)、[《艺术》](library/society.md#aesthetics-bell)、[《文学批评原理》](library/society.md#aesthetics-richards)、[《艺术原理》](library/society.md#aesthetics-collingwood)、[《艺术即经验》](library/society.md#aesthetics-dewey)、[《艺术界》](library/society.md#aesthetics-danto)、[《艺术的语言》](library/society.md#aesthetics-goodman) | 8 | 0 |

<a id="area-world"></a>

## 非洲、美洲、加勒比与大洋洲

| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |
| --- | --- | ---: | ---: |
| [非洲哲学、贤哲传统与知识史](library/world.md#africa) | [《探究·泽拉·雅各布篇》](library/world.md#africa-zera)、[《探究·瓦尔达·海沃特篇》](library/world.md#africa-walda)、[《班图哲学》](library/world.md#africa-bantu)、[《非洲哲学，神话与现实》](library/world.md#africa-critique)、[《贤哲哲学》](library/world.md#africa-sages)、[《文化普遍性与特殊性》](library/world.md#africa-language)、[《非洲的发明》](library/world.md#africa-archive)、[《透过乌班图理解非洲哲学》](library/world.md#africa-ubuntu)、[《女性的发明》](library/world.md#africa-gender)、[《死亡政治》](library/world.md#africa-death) | 10 | 0 |
| [泛非主义与非洲解放思想](library/world.md#pan-africa) | [《黑人的灵魂》](library/world.md#pan-africa-soul)、[《新殖民主义，帝国主义的最后阶段》](library/world.md#pan-africa-neo)、[《重新考察非洲社会主义》](library/world.md#pan-africa-social)、[《阿鲁沙宣言》](library/world.md#pan-africa-arusha)、[《理论的武器》](library/world.md#pan-africa-theory)、[《民族解放与文化》](library/world.md#pan-africa-culture)、[《妇女解放与非洲自由斗争》](library/world.md#pan-africa-women)、[《欧洲如何使非洲不发达》](library/world.md#pan-africa-development) | 8 | 0 |
| [拉丁美洲的自主、教育与解放哲学](library/world.md#latin) | [《答索尔·菲洛特娅修女书》](library/world.md#latin-letter)、[《牙买加书简》](library/world.md#latin-jamaica)、[《供美洲人使用的卡斯蒂利亚语语法》](library/world.md#latin-grammar)、[《我们的美洲》](library/world.md#latin-america)、[《爱丽儿》](library/world.md#latin-ariel)、[《关于秘鲁现实的七篇论文》](library/world.md#latin-peru)、[《被压迫者教育学》](library/world.md#latin-pedagogy)、[《解放伦理学》](library/world.md#latin-ethics)、[《权力的殖民性、欧洲中心主义与拉丁美洲》](library/world.md#latin-coloniality)、[《作为哲学本身的美洲哲学》](library/world.md#latin-zeal) | 10 | 0 |
| [加勒比思想、反殖民与关系诗学](library/world.md#caribbean) | [《黑色雅各宾派》](library/world.md#caribbean-revolution)、[《论殖民主义》](library/world.md#caribbean-discourse)、[《黑皮肤，白面具》](library/world.md#caribbean-language)、[《全世界受苦的人·民族意识的困境》](library/world.md#caribbean-nation)、[《民族文化和自由斗争的相互基础》](library/world.md#caribbean-congress)、[《关系诗学》](library/world.md#caribbean-relation)、[《古巴的社会主义和人》](library/world.md#caribbean-cuba) | 7 | 0 |
| [美洲原住民与大洋洲思想](library/world.md#indigenous) | [《波波尔·乌》](library/world.md#indigenous-creation)、[《古纳瓦特尔诗歌》](library/world.md#indigenous-flower)、[《向自然世界致意》](library/world.md#indigenous-thanks)、[《编结甜草》](library/world.md#indigenous-gift)、[《如我们一直以来所做的》](library/world.md#indigenous-resurgence)、[《红皮肤，白面具》](library/world.md#indigenous-recognition)、[《怀唐伊条约·毛利文》](library/world.md#indigenous-maori)、[《乌鲁鲁发自内心的声明》](library/world.md#indigenous-uluru)、[《我们的岛屿之海》](library/world.md#indigenous-ocean)、[《去殖民化研究方法》](library/world.md#indigenous-research) | 10 | 0 |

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

## 首批体系的选读详情

首批体系保留原有页内链接。其他体系的详情按分区分册，点击上表中的书名即可跳到选读位置。

<a id="spinoza"></a>

## 斯宾诺莎

追踪从定义到命题的每一步，区分概念依赖、因果关系与本性上的优先。

[书目数据](catalog/spinoza.json) · [回到总览](#哲学原典研究总览)

形式化难度 ★★ · 研究潜力 ★★★★★

<a id="spinoza-ethics"></a>

### S01 《伦理学·第一部》

`spinoza-ethics` · 核心 · **待独立复核** · [#3](https://github.com/rravvenu-bot/Lean-PHI/issues/3)

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 论神，定义 3、5 与命题 1 的证明

**待核原文推断（节述）**

- P1　D3 说实体在自身中，构想它无需别物的概念。
- P2　D5 说样态在另一物中，也通过那一物被构想。
- C　实体在本性上先于它的样态。

**从“借某物构想”推到“必须借它构想”，这条规则需要覆盖一切相异对象，还是只需覆盖前者在后者之中的情况？**

保留实体和它的样态，再让实体也能借样态构想，却不在样态之中也不依赖它，比较两条规则。

关键词　实体、样态、概念依赖、本性在先

**不能推出**　分开通过、需要和本性优先时，D3、D5 单独不足。局限于在另一物中的概念依赖规则足以得到概念优先，本性优先仍需额外依据。对应缺口已在 S07 的 I.1 登记。

[研读笔记](studies/spinoza-s01.md) · [restrictRule / conceptFromRestricted / natureFromRestricted / separation / reversedPriority](LeanPhi/Spinoza/RestrictedThrough.lean)

<a id="spinoza-ethics-i2"></a>

### S02 《伦理学·第一部（属性和共同内容）》

`spinoza-ethics-i2` · 核心 · **待独立复核** · [#4](https://github.com/rravvenu-bot/Lean-PHI/issues/4)

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 命题 2 及证明，对照定义 3、4

**待核原文推断（节述）**

- P1　两实体具有不同的属性。
- P2　各实体都在自身中并通过自身构想，一个的概念不涉及另一个的概念（D3 及 I.2 证明）。
- C　两实体毫无共同之处。

**两个实体的属性不同，能否保证没有共同的概念内容？命题二的证明明确引用了哪条定义？**

令两份属性表各有一个不同项，再加入一项共同属性。另试属性完全不交却有共同概念内容的情形。

关键词　属性、共同内容、实体、引证

**不能推出**　证明明引定义三。不同的属性表仍可部分重合。即使属性完全不交，也要限制共同内容的来源才能得到较宽的结论。

[研读笔记](studies/spinoza-e1p02-08.md) · [p02](LeanPhi/Spinoza/E1P02_08.lean) · [disjointButCommon / differentYetShare](LeanPhi/Spinoza/E1Tests.lean)

<a id="spinoza-ethics-2"></a>

### S09 《伦理学·第二部》

`spinoza-ethics-2` · 核心 · **待独立复核**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_secunda_-_De_natura_et_origine_mentis>) · 论心灵的性质和起源，命题 7、证明与附释，回看第一部公理 4

**待核原文推断（节述）**

- P1　对结果的认识依赖并涉及对原因的认识（I.A4）。
- P2　每一结果的观念依赖对其原因的认识（II.7 证明）。
- C　观念的次序和联系与事物的次序和联系相同。

**观念与事物的次序相同，要求对应关系双向保持依赖，还是只要求每条因果联系都有观念上的对应？**

给三件事物和三个一一对应的观念，令事物甲只引起乙，在观念侧另加一条丙到乙的依赖。

关键词　观念、因果、次序、对应

**不能推出**　I.A4 给出从因果到观念依赖的方向。即使一一对应，观念之间仍可多一条依赖。若同序只取前向保持，则可推出。附释的关系同一读法另查。

[研读笔记](studies/spinoza-idea-order.md) · [forward / missingDirection / ordered / noPairing / countermodel / commonOrder / compatible](LeanPhi/Spinoza/IdeaOrder.lean)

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

**读者追问**　两点循环可以反复回溯。加上无环性，每个预定深度都能找到互不相同的先因。自然数链还给出了一条适用于所有深度的序列。

[研读笔记](studies/spinoza-joint.md) · [cycleExcluded / distinctAncestors / acyclic / infiniteChain](LeanPhi/Spinoza/Joint/Regress.lean)

<a id="spinoza-aliter"></a>

### S04 《伦理学·第一部（命题十一的另证）》

`spinoza-aliter` · 延伸 · **待独立复核**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913）](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 命题 11 的首证、两段 Aliter 及其后的附释

**待核原文推断（节述）**

- P1　如果必然存在的只有有限者，有限者便比绝对无限者更有能力。
- P2　有限者比绝对无限者更有能力是荒谬的。
- P3　我们存在，在自身中或在另一个必然存在者中。
- C　所以绝对无限者，也就是神，必然存在。

**第二段另证排除必然存在者只有有限者之后，如何排除仅在自身种类中无限的实体？首证的明引能否替代第一段另证的理由要求？**

固定首证中的本质和可构想性判断，只改变缺席有无阻碍理由。另设必然存在的实体只有属性 0，有限者在其中存在。分别按 D2 和非绝对无限解释有限者。

关键词　另证、理由、能力、必然存在

**不能推出**　第二段另证按 D2 读有限者时，从排除只有有限者到绝对无限者必然存在之间仍有第三种情形。宽读法和至少一次共现的补证另列。第一段另证只作条件检验。

[研读笔记](studies/spinoza-s04.md) · [byReasons / sameFirstProof / unblocked](LeanPhi/Spinoza/AliterReasons.lean) · [rejectOnlyFinite / broadReading / withDichotomy / possibleIffNecessary / overlapControl / description / fifth / located / finiteMode / kindOnly / bound / comparison / countermodel / missingPossibility / noAbsoluteWitness / broaderBoundFails](LeanPhi/Spinoza/AliterPower.lean)

<a id="spinoza-chain-content"></a>

### S05 《伦理学·第一部（整数链与共同内容）》

`spinoza-chain-content` · 延伸 · **待独立复核**

斯宾诺莎 · [维基文库拉丁文，Appuhn 校订本（1913），页面版本 248479](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 公理 4、5 与命题 3 的证明，对读命题 28、36 及其证明

**若每个有限样态都有不同于自身的直接结果，怎样给整数链分配概念内容，既保留因果边，又让命题三的前件有实例？**

固定 1 → 0 → −1。让每个样态的内容都含自身和直接先因的编号，再只从 −1 的内容中删去 0。对照相邻两项和相隔两步的两项。

关键词　共同内容、有限样态、直接致因、无环回溯

**读者追问**　每项记入自身和直接先因的编号，既保留 0 → −1，也让 1 与 −1 毫无共同内容。只从 −1 删去 0 就会与公理 4、5 冲突。若要求涉及关系可传递，链上不再有相异且无共同内容的对象对。

[研读笔记](studies/spinoza-s05.md) · [oldContent / admissibleIff / boundaryConflict / separated / compatible / transitiveCollapse / noTransitive / allAncestors](LeanPhi/Spinoza/Joint/ChainContent.lean)

<a id="spinoza-strong"></a>

### S06 《伦理学·第一部（因果模型的界限）》

`spinoza-strong` · 延伸 · **待独立复核**

斯宾诺莎 · [拉丁文维基文库，Appuhn 校订本（1913），修订号 248479](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 第一部命题 3、28、36 及证明，对照 I.25 推论、I.34、I.16

**I.36 最后一步能否从神性整体推出个体有作用？改用直接因果边解决了哪一个模型问题？**

先查所引各条是否为每一个体分配了作用。再独立比较自然数链端点和整数链上的 1、0、−1。

关键词　原证与模型、产生、作用、整数链

**读者追问**　同一模型实现开篇条件和含加强版 I.36 的 36 项。个体有强结果等价于在图中有同方式后继，后继来自构造。原证明末步见 S07、S08。

[研读笔记](studies/spinoza-s06.md) · [ordered / acyclicOf / successor](LeanPhi/Spinoza/Strong/Core.lean) · [finiteContent / separated / first](LeanPhi/Spinoza/Strong/First.lean) · [middle / twoStages](LeanPhi/Spinoza/Strong/Middle.lean) · [j36 / weakOnly / last](LeanPhi/Spinoza/Strong/Last.lean) · [fromEdges / edgeCriterion / definitions / principles / verified](LeanPhi/Spinoza/Strong/All.lean)

<a id="spinoza-argument-audit"></a>

### S07 《伦理学·第一部（论证逐步复查）》

`spinoza-argument-audit` · 核心 · **待独立复核**

斯宾诺莎 · [拉丁文维基文库，Appuhn 校订本（1913），修订号 248479](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · 第一部命题 1–36，重点核查 I.25 正证援引公理四的一步与 I.36 末句

**从神不是本质因能否推出可以脱离神构想本质？从整体有结果能否推出每个表达者都有结果？**

依次核对明引。在同一解释下令构想依赖为真而致因为假。另给整体无限多种结果，让某一表达者没有结果。

关键词　推理方向、必要条件、整体与个体、原证明

**不能推出**　I.25 正证的逆向推断和 I.36 从整体到逐物的过渡均有局部反例。另查共同模型中哪些结果已由定义决定。I.36 的第二个模型见 S08。

[研读笔记](studies/argument-audit.md) · [countermodel](LeanPhi/Spinoza/EffectGap.lean) · [localStepFails / localConclusionFails / j25SameRelation / j25ByDefinition / j14ByDefinition / j11ByDefinition / j33ByDefinition / j36Meaning / finiteOutputNeverCauses / noFinitePathIsResult / opposedPairs / noIndividualEffect](LeanPhi/Spinoza/ArgumentAudit.lean) · [withoutPriorityBridge / withoutNecessity](LeanPhi/Spinoza/E1P1.lean) · [noCauseAtAll / cannotUnifyProfiles / cannotStrip](LeanPhi/Spinoza/E1Tests.lean) · [d4WithoutComparison / Test.withoutTransfer / Test.withoutImagination / Test.withoutRealization / manyWithoutAll](LeanPhi/Spinoza/E1P09_16.lean) · [sameExpressionDifferentContents / withoutSoleCause / dependenceWithoutCause / internalPressure](LeanPhi/Spinoza/E1P17_26.lean) · [distinctGrounds / missingLocalPower / changeWithoutPreservation / localUniquenessOnly / sameFactsDifferentOrder](LeanPhi/Spinoza/E1P27_36.lean)

<a id="spinoza-effect-gap"></a>

### S08 《伦理学·第一部（每一个体都有结果吗）》

`spinoza-effect-gap` · 核心 · **待独立复核**

斯宾诺莎 · [拉丁文维基文库，Appuhn 校订本（1913），修订号 248479](<https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo>) · I.36 末句引 I.16，回查 I.25 推论、I.34 和 I.28

**待核原文推断（节述）**

- P1　每个存在者都以确定的方式表达神的本质（I.36 依 I.25 推论作此概括）。
- P2　神的能力就是神的本质（I.34）。
- P3　由神的本性必然以无限多种方式推出无限多的事物（I.16）。
- C　每个存在者的本性都推出某种结果。

**即使承认项目已有的 I.1–35，能从上述前提推出每一物都有因果结果吗？**

将原因与结果放入同一论域。允许因果路径经过任意有限个中介，检查每个样态都有前因时，间接无限样态能否仍没有结果。

关键词　整体与个体、因果路径、无限样态、前提充分性

**不能推出**　在 Joint 的开篇条件和 I.1–35 下，每物都有前因且同一方式下有别的结果，仍可能没有从自身出发的正长度因果路径。有限端点和间接无限样态均见证此事。

[研读笔记](studies/spinoza-effect-gap.md) · [firstStep / through35 / allExpress / incoming / noPath / obstruction / countermodel](LeanPhi/Spinoza/EffectGap.lean)

<a id="mozi"></a>

## 墨家

对照《兼爱上》的乱源总括和《兼爱中》的必然判断。分开诸侯不惮出兵、实际攻国和发生野战，再查《非攻上》的确数、《非命上》的全称和《小取》中读者补入的条件。

[书目数据](catalog/mozi.json) · [回到总览](#哲学原典研究总览)

[《墨子》研究内容、待办与全书篇目](research/mozi.md)

形式化难度 ★★★ · 研究潜力 ★★★★★

<a id="mozi-xiaoqu"></a>

### M01 《墨子·小取》

`mozi-xiaoqu` · 核心 · **待独立复核** · [#1](https://github.com/rravvenu-bot/Lean-PHI/issues/1)

墨家 · [维基文库《墨子》简体转换本，页面版本 2637047](<https://zh.wikisource.org/zh-hans/墨子/小取>) · “一周而一不周”段，连读爱人与乘马两组正反例

**“不乘马”要每匹马都没骑，还是只要有一匹没骑？**

同一骑手在约定时段只骑了甲马，没骑乙马。分别检验两种否定能否与“乘马”同时成立。

关键词　周、否定、量词、乘马

**可推出**　固定骑手、时段和马群，将“不乘马”读成对“乘马”的否定。由骑过一匹便算乘马，可推出不乘马就每匹都没骑。逆向和查几匹的问题由读者另提，未发现原文此步有误。

[研读笔记](studies/mozi-m01.md) · [noneIffAllUnridden / allUnriddenOfNotRiding / notRidingIff / forwardOnlyCounterexample / allToSomeIffNonempty / emptyStable / mixedIffDistinct / twoHorses / checksSufficeIff / checkYiOfLinked](LeanPhi/Mozi/Riding.lean)

<a id="mozi-daqu"></a>

### M10 《墨子·大取》

`mozi-daqu` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，版本 2637046。参校《墨子閒詁》卷十一，版本 1161781](<https://zh.wikisource.org/zh-hans/墨子/大取>) · 篇首爱人与利人两例之后，断指存腕与遇盗段

**待核原文推断（节述）**

- P1　断指保腕在所面临的损害中取了较小的一项。
- P2　遇盗时以断指保全自身被称为利，遭逢盗贼本身仍被称为害。
- C　在损害中取小，所取的是利。

**把损害较小的行动称为有利，是相对当下可选的行动，还是相对遇险前的状态？**

遇险前身体完好，遇险后仅能保腕或失腕。把同一选择分别与失腕和未遇险比较。

关键词　权、利害、不得已、比较基准

**可推出**　只比较当事人原有之物，若一种选择所失是另一种所失的真子集，就会多保住东西。与未遇险相比仍少一指。原文分说免身与遇盗，未见它据此断言比事前更好。

[研读笔记](studies/mozi-daqu.md) · [keepMore / swapSplit / lessLostIffMoreKept / belowStart / noNewItem / accounts / baselineWitness](LeanPhi/Mozi/Daqu.lean)

<a id="mozi-daqu-necessity"></a>

### M11 《墨子·大取（取大、取小与不得已）》

`mozi-daqu-necessity` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，版本 2637046。参校《墨子閒詁》卷十一，版本 1161781](<https://zh.wikisource.org/zh-hans/墨子/大取>) · 第四十四篇论权之后的断指存腕例，对读论求之后连说不得已及已有、未有的四句

**待核原文推断（节述）**

- P1　断指存腕被归为利中取大，也被归为害中取小。
- P2　后文说利中取大并非不得已，害中取小则是不得已。
- C　合读检验要求给这一次断指存腕作出一致的不得已判定。

**同一次断指存腕能否既取大利又取小害，并同时符合后文关于不得已的两句？**

先按两个无例外的通则检验，再逐句撤去。分别试验非字的范围以及取大是否专指取得新物。

关键词　权、取大、取小、不得已、否定范围

**前提冲突**　若两处取大、取小指同一分类，后两句又逐例适用，断指存腕就同时出于不得已和不出于不得已。四项判断任去其一均可相容。若只否定一概受迫，或后段取大限于新得，冲突不再成立。

[研读笔记](studies/mozi-daqu-necessity.md) · [wristConflict / compatibleIffDisjoint / row / deletionWitnesses / notAlwaysForced / twoComparisons](LeanPhi/Mozi/DaquNecessity.lean)

<a id="mozi-jing-shang"></a>

### M12 《墨子·经上》

`mozi-jing-shang` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，版本 2637042。对读《经说上》版本 2637044 与《墨子閒詁》卷十版本 853994](<https://zh.wikisource.org/zh-hans/墨子/經上>) · 第四十篇“尽”条，在穷与始之间。连读宇至化，并对照《经说上》同条与见条

**把“尽”解释为没有反例，是否足以推出至少有一例成立？**

圈外有马。分别令圈内无马、只有白马、只有黑马、白黑各一匹。比较没有非白马、有马和有白马，再查否定整句时是否仍以有马为前提。

关键词　尽、莫不然、空类、存在

**读者追问**　空圈与白马圈都没有非白马，只有后者有白马。已知没有反例且可判色时，有白马与有马等价。形式推断已机验。原句是释义，未见作者从无反例推出存在。“尽”是否以已有对象为使用条件，仍待复核。

[研读笔记](studies/mozi-jing-shang.md) · [noExceptionIff / positiveIffPresent / ruleIffPresent / unrestrictedIffDNE / scopesWithSubjects / scopesWithoutSubjects / outsideAndTestable / emptyPenCounterexample / whitePens / blackPenCounterexample / mixedPenCounterexample / countIffSameSize / unknownCountWithWitness / unknownCountWithZero](LeanPhi/Mozi/JingShang.lean)

<a id="mozi-jing-xia"></a>

### M13 《墨子·经下》

`mozi-jing-xia` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，版本 2637043。对读《经说下》版本 2637045 与《墨子閒詁》卷十版本 853994](<https://zh.wikisource.org/zh-hans/墨子/經下>) · 第四十一篇“物之所以然”至“说在病”，在“假必悖”与“疑”之间。对读《经说下》“物”条，接读“疑”条

**待核原文推断（节述）**

- P1　《经说下》举出有物致伤的情形。
- P2　见而知。
- P3　告而使人知。
- C　物之所以然、所以知之、所以使人知之不必同。

**知道某事的依据是否必须与造成这件事的原因相同？**

石击和树枝撞击都能破窗。甲只见碎片，乙只听甲转告。比较每例中的致事、得知与告知，再问二人能否判别窗况和撞击来源。

关键词　所以然、所以知、所以使人知、不必同、说在病、知、证据、因果

**可推出**　按同一次受伤中的活动比较，伤已发生而观察尚未发生的一例足以排除三者必同。单凭“不必同”还不能指定哪两项不同。石击和树枝撞击都可留下碎片，甲乙能判对窗况，仍无法单凭碎片和转告判定物因。

[研读笔记](studies/mozi-jing-xia.md) · [sharedAnswerIff / oneDifference / injuryBeforeSeeing / orderedExample / injuryExample / sameResultOtherCause / columnsWithoutSplit / splitOnlyAtReport / notNecessarilyIsNotNever / throughReport / distinctActsAccurateContent / knowWhetherBroken / distinguishableButFalse / cannotIdentifyBlow / reportMayOmit](LeanPhi/Mozi/JingXia.lean)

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

### M05 《墨子·兼爱上》

`mozi-jianai` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，页面版本 2200468](<https://zh.wikisource.org/zh-hans/墨子/兼愛上>) · 第十四篇第二段的盗例与乱源总括，第三段视人之室的设问

**待核原文推断（节述）**

- P1　窃取别人家的财物以利自家的人，爱自家而不爱别人家。盗贼也在所举的乱事之内。
- P2　对这些乱事，文中概括其起因都是不相爱。
- P3　假定兼相爱，视他人之家如同自己之家。
- C　在这种情形下，就没有人行窃。

**若每次盗窃都起于某处不相爱，从兼相爱到无盗还需要穷尽所有盗窃动机吗？**

分别保留对盗者的概括与对一切乱事的总括。另查若只保留曾有的盗例，能否断定兼爱时必定无盗。旧题的四比一权重不能充当视人如己。

关键词　兼相爱、亏人自利、乱源、必要条件

**可推出**　若每次盗窃都起于不相爱，兼相爱就排除了盗窃的必要条件，无须穷尽各种动机。只保留曾有的盗例会丢掉总括，不计为反例。仍须核对该总括的范围。

[研读笔记](studies/mozi-jianai.md) · [noTheftOfProfile / originOfProfile / noTheftOfOrigin / reportedTheft / inclusiveHomes / exampleOnly](LeanPhi/Mozi/Jianai.lean)

<a id="mozi-jianai-hatred"></a>

### M06 《墨子·兼爱上（交相恶则乱）》

`mozi-jianai-hatred` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，页面版本 2200468](<https://zh.wikisource.org/zh-hans/墨子/兼愛上>) · 第十四篇第二、三段列乱事与乱源，末段以故字收束的两项判断

**待核原文推断（节述）**

- P1　所列不孝、不慈、盗、贼、乱家、攻国等乱事，都起于不相爱。
- P2　若天下兼相爱，所列乱事都消失，天下治。
- C　若天下人彼此相恶，天下就乱。

**哪一步保证相恶一定通过至少一种乱事表现出来？若相恶指心中的敌意，前文能排除相恶却克制的情形吗？**

保留每类乱事的实例、乱源总括和兼爱则治。区分不相爱与交相恶。分别查慈孝是否包含内心态度，以及中篇是否另给了足够的前提。

关键词　交相恶、必要条件、充分条件、慈孝

**不能推出**　仅按相恶指内心敌意、乱事按行为判断，所列乱事都起于不相爱，并不足以排除彼此敌视却各自克制。若相恶已包含失慈或攻伐必发，反例不适用。

[研读笔记](studies/mozi-jianai-hatred.md) · [lovePreventsEach / orderOfLove / fixedEvidence / hatredCounterexample / oneRuleSuffices / warDirection / warBridge / rulesForceIff](LeanPhi/Mozi/JianaiOrder.lean)

<a id="mozi-jianai-battle"></a>

### M07 《墨子·兼爱中（诸侯与野战）》

`mozi-jianai-battle` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，页面版本 2200469。参校《墨子閒詁》卷四，版本 853988](<https://zh.wikisource.org/zh-hans/墨子/兼愛中>) · 第十五篇首段，从诸侯不惮举国进攻到是故句。对读次段相爱不野战及后文攻城野战

**待核原文推断（节述）**

- P1　国与国相攻是天下之害，文中将这种害归因于不相爱。
- P2　诸侯只知爱本国、不爱别国，因而不惮举国进攻别国。
- C　诸侯不相爱，就必定发生野战。

**即使双方都只顾本国且不惮出兵，能否保证一定攻国，并且至少有一次野战？上篇的乱需要推到哪一步？**

先把野战放宽到任何攻国，检验不惮出兵而未攻。再给足实际进攻，检验只有攻城而无野战。查两种情境分别是否仍合原词。

关键词　不惮、攻国、野战、必然性

**不能推出**　把不惮读为不畏用兵、野战限于野外交战，前文尚不能排除和议不攻、攻城无野战。相爱则无野战可以推出。上篇由攻国推出乱只需走到实际进攻。若两处词义已涵盖后一步，则须改判。

[研读笔记](studies/mozi-jianai-battle.md) · [readyOfCold / noFieldOfLove / claimIffTwoSteps / upperOfLaunch / sampleEvidence / pactCounterexample / siegeCounterexample / bothStepsWitness](LeanPhi/Mozi/JianaiBattle.lean)

<a id="mozi-jianai-ease"></a>

### M08 《墨子·兼爱中（兼爱何难）》

`mozi-jianai-ease` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，页面版本 2200469。参校《墨子閒詁》卷四，版本 853988](<https://zh.wikisource.org/zh-hans/墨子/兼愛中>) · 第十五篇答士君子以兼为难的异议，连读晋文公、楚灵王、越王三例及其后复述

**待核原文推断（节述）**

- P1　君主喜好某些难事时，民众也能做到。文中举恶衣、少食和赴死等例子。
- P2　兼相爱、交相利有别于所举难事。爱人、利人会得到他人相应的回报。
- C　据此反问实行兼爱有何难处，并把未实行归因于在上者未用以为政、士未用以为行。

**君主提倡时民众能做难事，加上爱人利人会得到回报，能否推出兼爱容易实行？**

先查对方质疑的是做不到，还是很难做到。保留君主提倡和互惠两条理由，分别检验有人做得到、众人都能做、实行不难。

关键词　兼爱、能与难、互惠、类比

**不能推出**　若逐人比较同一尺度上的负担，能做更难的事可推出有能力实行兼爱。即使人人受到回助，净负担低于各项难事，也可人人都还费力。若反问只求说明可行，前一推断成立。未判定未实行的原因。

[研读笔记](studies/mozi-jianai-ease.md) · [canOfComparison / canOfEasy / easyIffAidCovers / pairGrounds / effortCounterexample / reliefWitness / someWithoutAll](LeanPhi/Mozi/JianaiEase.lean)

<a id="mozi-jianai-parents"></a>

### M09 《墨子·兼爱下（孝子的回报）》

`mozi-jianai-parents` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，版本 2370666。参校《墨子閒詁》卷四，版本 853988，回查《诗经·大雅·抑》版本 10649202](<https://zh.wikisource.org/zh-hans/墨子/兼愛下>) · 第十六篇答兼爱是否妨碍孝道，从孝子为亲打算的设问读到引《大雅》及其解释

**待核原文推断（节述）**

- P1　孝子希望别人爱利自己的双亲。墨子让他在先爱利别人的双亲和先恶贼别人的双亲之间比较。
- P2　下文引用《大雅》，说施德有报，爱人、恶人也各有相应的回应。
- C　要得到别人以爱利我亲来回报我，我就必须先爱利别人的双亲。

**孝子若要得到惠及自己双亲的回报，是否只能先帮对方的双亲？**

先限于原问的两种行为，再允许只帮对方本人。保留善恶都有回应，检查回报能否惠及最初施助者的双亲。

关键词　孝子、互惠、先后、必要条件

**不能推出**　给定恶待对方双亲得不到善报，限于原问两项时能选出善待。若声称别无他法，尚可只救对方本人，由对方为报恩给我的双亲送药。若报仅指双方双亲之间同类照料的回报，这一反例不适用。

[研读笔记](studies/mozi-jianai-parents.md) · [withinPair / necessityIffExclusion / priorBenefit / commonGrounds / casesActive / rescueCounterexample / sameBeneficiaryWitness](LeanPhi/Mozi/JianaiParents.lean)

<a id="mozi-feigong"></a>

### M03 《墨子·非攻上》

`mozi-feigong` · 延伸 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，页面版本 2200471](<https://zh.wikisource.org/zh-hans/墨子/非攻上>) · 第十七篇，从窃桃李到攻国的例组与下一段杀一人、十人之比

**待核原文推断（节述）**

- P1　亏人越多，罪越重。
- P2　杀一人有一死罪。
- C　推到杀十人有十死罪，杀百人有百死罪。

**从罪加重和一人一罪，能否推出十人与百人的确切死罪数？**

保留按人数计算的不义重数，单独检验死罪数。分别查至少、恰好和逐人计罪三种说法，避免把罪的轻重直接当成罪的个数。

关键词　攻国、亏人、类推、单调性

**不能推出**　按确数读，即使让死罪项数从一开始并随人数严格递增，也只能保证下界。要得到十项和百项，还须从一至百每步至多增一。若原句已约定逐人计罪，该反例不适用。

[研读笔记](studies/mozi-feigong.md) · [lowerBound / squareCounterexample / totalsDoNotFollow / linearWitness / exactBelow / totalsIffStepCap](LeanPhi/Mozi/Feigong.lean)

<a id="mozi-feiming"></a>

### 《墨子·非命上》

`mozi-feiming` · 延伸 · **待校读**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/非命上>) · 篇首批评执有命者之后，立仪与三表段

**本、原、用三项必须共同满足，还是分别提供可相互权衡的理由？**

某项主张有古例和见闻支持，施行却伤民。令三项分别为真、真、假，比较全部通过与多数通过两条候选规则。

关键词　三表、本、原、用

<a id="mozi-feiming-order"></a>

### M04 《墨子·非命上（义人与治世）》

`mozi-feiming-order` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本，页面版本 2637038](<https://zh.wikisource.org/zh-hans/墨子/非命上>) · 三表及先王之书以后，论义人在上，连读汤、文王两例至“吾用此知之”

**待核原文推断（节述）**

- P1　汤推行兼爱交利，获拥戴而王天下。
- P2　文王亦施此政，获拥戴而王天下。
- C　义人在上，天下必治。

**即使承认汤、文王在位时天下都治，两个事例能否推出任一义人在位时天下都治？**

保留两例的全部正面判断，检查原文明示的理由能否排除第三位义人在位而未治的情境。分开经验支持与演绎保证。

关键词　义人、汤、文王、归纳、全称命题

**不能推出**　把“必”读为无例外的保证。即使汤和文王都治，单凭这两个事例仍排除不了另一次义人在位却未治的情境。经验支持的强弱另论。

[研读笔记](studies/mozi-feiming-order.md) · [someOrdered / thirdReign / orderCounterexample / examplesForceIffCovered](LeanPhi/Mozi/Feiming.lean)

<a id="mozi-xiaoqu-love"></a>

### XQ 《墨子·小取（爱人与爱获）》

`mozi-xiaoqu-love` · 核心 · **待独立复核**

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/小取>) · “是而然”段的获、臧两例与“一周而一不周”段的“爱人”

**把爱获与周爱两处的“爱人”作同一判断，是否必然产生冲突？**

先让获、臧都被爱，再只爱获。逐项撤去前提，检查在哪一种情境下才会推出矛盾。

关键词　周爱、同义、必要条件、删去前提

**尚未判定**　两处用词相同。矛盾另需前一判断可转到后一判断，且有人爱获而不爱臧。两段没有同时断言这些条件，现有模型不足以判定原文自相矛盾或偷换概念。

[研读笔记](studies/mozi-xiaoqu.md) · [conflict / sameReadingAll / splitReadingWitness](LeanPhi/Mozi/Xiaoqu.lean)

<a id="mozi-xiaoqu-coverage"></a>

### M02 《墨子·小取（第三人）》

`mozi-xiaoqu-coverage` · 核心 · **待独立复核** · [#2](https://github.com/rravvenu-bot/Lean-PHI/issues/2)

墨家 · [维基文库《墨子》简体转换本](<https://zh.wikisource.org/zh-hans/墨子/小取>) · “是而然”段的获、臧两例，回查“周爱人”

**若有人被爱就能推出人人被爱，推导是否依赖获和臧穷尽论域？**

先让每个人都是获或臧。再加入第三个人，只爱第三人，保持原来的两条个例、周爱条件和同义假设。

关键词　覆盖、存在量词、全称量词、反模型

**读者追问**　只爱第三人可反驳读者从爱某个人到爱所有人的推广。原段只举获、臧，未明说此推广，不计作原典缺口。

[研读笔记](studies/mozi-xiaoqu.md) · [universalOfCoverage / coveredPairWitness / thirdPersonCounterexample](LeanPhi/Mozi/Coverage.lean)

<a id="names"></a>

## 名家

先区分物、名称、性质和请求的满足条件，再用同一组对象检查换名、计数和类推。

[书目数据](catalog/names.json) · [回到总览](#哲学原典研究总览)

形式化难度 ★★ · 研究潜力 ★★★★

<a id="names-white-horse"></a>

### N01 《公孙龙子·白马论》

`names-white-horse` · 核心 · **待独立复核**

旧题公孙龙 · [维基文库繁体录文，正文与夹注分读](<https://zh.wikisource.org/wiki/公孫龍子/2>) · 第二篇，“有白马”与求马、求白马的问答，对读《墨子·小取》乘白马例

**乘白马能推出乘马，是否意味着求马与求白马在每种供给下都能互换？**

骑手骑过白马。先让白、黄二马都能牵来，再只让黄马到场，逐次检查两项请求能否满足。

关键词　白马非马、类包含、外延、可致

**读者追问**　骑白马可以推出骑马。仅黄马在场时，两种请求的答复不同。允许逐匹检验时，所有范围下的答复相同等价于合格对象相同。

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

以六篇《沉思》、七组反驳与答辩及三部著作的系统审查为基础。逐项核对原文、反驳者和作者的答复，优先复查会改变结论的跨篇前提。

[书目数据](catalog/descartes.json) · [回到总览](#哲学原典研究总览)

形式化难度 ★★★ · 研究潜力 ★★★★★

<a id="descartes-meditations-1"></a>

### D01 《第一哲学沉思集·第一沉思》

`descartes-meditations-1` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，修订号 83387，对照 Adam 与 Tannery 本第七卷（1904）](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_I>) · 第 2–8 段，感觉、梦境与算术，AT VII 18–20，参照第 9 段（第 21 页）

**单凭梦境与清醒经验难以区分，已经能动摇所有判断，还是仅能动摇其中一些判断？**

暂不引入更强的欺骗者假设。清醒时坐在炉边，睡着时也梦见自己坐在炉边，两次都算出二加三等于五。让做梦的人先躺在床上，再改为坐在炉边打盹，比较两种结果。

关键词　怀疑、梦境、确定性、算术

**读者追问**　§8 暂时保留加法等式。躺在床上做梦能动摇“我坐在炉边”，坐在炉边打盹却保留了这个判断。两种情境都保留二加三等于五。“梦醒难分就能动摇每一项判断”是读者的加强，不能将此反例算作笛卡尔的错误。

[研读笔记](studies/descartes-meditations-1.md) · [supportedIff / addDreamsIff / neitherSide / jointIff / firesideIff / answerIff / bedCase / scopeCounterexample / chairCase / refinedCase](LeanPhi/Descartes/Dream.lean)

<a id="descartes-waking-signs"></a>

### D01A 《第一哲学沉思集·第一沉思（梦醒的标志）》

`descartes-waking-signs` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，修订号 83387，核对 Adam 与 Tannery 本第七卷（1904）](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_I>) · 第一沉思第 5 段末，AT VII 19，第 7–22 行。对读第六沉思第 7、24 段

**待核原文推断（节述）**

- P1　我常在梦里确信自己穿衣坐在炉边，实际却躺在床上。
- P2　此刻我自以为清醒地看纸并有意伸手。回想起来，以前在梦中也曾被相似的想法骗过。
- C　我细想后看出，凭确切的标志从来不能分辨清醒与睡梦。

**从过去做梦时也有相似想法，能推出从来没有确切的梦醒标志吗？**

先区分一套每次都能分类的规则和一条仅在某次足以肯定清醒的标志。让两条线索分别在梦中出现，检验它们是否必须在同一个梦中重现。

关键词　怀疑、梦境、确切标志、量词次序、记忆

**不能推出**　限于 §5 的强读法。即使过去有一对梦醒经历的全部线索相同，今天的两项线索也各能入梦，仍可能只有清醒时才会同时出现这两项。过去那一对只排除了每次都能分对的规则。若原文已断言每次都能整组重现，强结论成立。

[研读笔记](studies/descartes-waking-signs.md) · [onePair / jointBlocks / noSignIff / eachMark / pastPair / reliableNow / pastCounterexample / switchTest](LeanPhi/Descartes/WakingSigns.lean)

<a id="descartes-meditations-2"></a>

### D02 《第一哲学沉思集·第二沉思》

`descartes-meditations-2` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_II>) · 第 3 段末，AT VII 25，第 5–13 行。对读第 4、6、7 段和《第二组答辩》AT VII 140

**待核原文推断（节述）**

- P1　即使先前说服自己什么都没有，若我确曾说服自己，当时就有我。
- P2　若有人欺骗我，受骗时我就存在。
- P3　无论欺骗者如何做，只要我还在想自己是某物，他就不能使我什么也不是。
- C　“我在，我存在”这句话每当由我说出或在心中构想时，必然为真。

**从受骗时必有受骗者，到每次说出或构想“我存在”就必真，原文如何保证这两处的“我”指同一人？**

先查发言者、思维者和代词所指如何确定。若形式化已限定只有存在者才能发言，要交代结论是否来自这条约定。再保留旧追问，比较当下受骗者在下一时刻继续存在或已不存在，区分每次思维当下与跨时持续。

关键词　我思、存在、时间、主体

**可推出**　按沉思者本人当下有意识地说出或构想来读，两种使用都落在 §3 已给的思及自身的保证内。若只凭行动者当下存在，要对任意行动记录保真，必须保留同一个人和同一时刻。代换主体、延续到稍后及录音回放均超出原句，不计为作者的失误。

[研读笔记](studies/descartes-meditations-2.md) · [coverageIff / channelsIff / firstPerson / referenceIff / allowed / laterIff / twoHistories / shiftedReadings / playback](LeanPhi/Descartes/Cogito.lean)

<a id="descartes-meditations-3"></a>

### D03 《第一哲学沉思集·第三沉思》

`descartes-meditations-3` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>) · 第 13–16 段，尤其第 14 段从一般因果原则到观念的表象内容，AT VII 40–42

**待核原文推断（节述）**

- P1　各观念就思维样态看没有显出的等级差异，就所表象的东西看却有客观实在性的差别。
- P2　完全的动力因至少须有和结果一样多的实在性。笛卡尔把这条原则也用于观念。
- P3　若观念中有某项在原因中全无，它就来自虚无。但在理智中作为表象而存在并非全无。
- P4　首要原因仅仅也以该物为表象对象还不够。即使一个观念来自另一个，最终也须追到有原型作原因的最初观念。
- C　观念之所以含有这种而非另一种客观实在性，须有一个形式实在性至少与之相当的原因。

**从观念所表象的内容并非虚无，怎样推出原因的形式实在性至少要达到该内容的客观实在性？**

把活动的等级和表象的等级分开。令两次同等级的思维分别表象样态和实体，检查只及样态的原因。标出哪一步需要跨两种等级作比较，查第 14 段是论证了这一比较、直接主张它，还是仅排除了无因产生。

关键词　观念、客观实在性、形式实在性、因果、因果充分性、卓越地包含

**可推出**　按 §§14–15 逐项追问所表象的完满性，可得原因等级的下界。只排除思维活动来自无，或只保留两组等级各自的次序，都不够。单项且以等级足够解释具有时，缺项条件已与目标等强。§16 另须排除我自身，所得是另一原因存在。

[研读笔记](studies/descartes-adequacy.md) · [cannotLack / itemBound / missingIff / oneItemIff / objectiveBound / forcesIff / traceBound / otherCause / otherByRank / testIff / orderOnly / sameScale / actsOnly / objectiveOnly / finiteCopies / beyondMe / machineExample / machineContrast](LeanPhi/Descartes/Adequacy.lean)

<a id="descartes-conservation"></a>

### D03A 《第一哲学沉思集·第三沉思（此刻的保存者）》

`descartes-conservation` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，核对 Adam 与 Tannery 本第七卷（1904）](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>) · 第 31–35 段，尤其第 33 段末和第 34 段，AT VII 49–50

**待核原文推断（节述）**

- P1　早先存在不足以保证现在存在。我没有自己维持存在的能力，须依赖一个与我不同的存在者。
- P2　保存者至少要有结果那么多的实在性。笛卡尔由此断言，保存者也思维且有关于上帝的全部完满性的观念。
- P3　若该存在者依自身而存在，笛卡尔判定它就是上帝。若依赖他者，便可对后者重问同样的问题。
- C　如此追问终将到达最终原因。第 34 段明说不能无限追溯，特别指出这里问的是此刻维持我存在的原因。

**即使承认每一步都有此刻的保存者，为什么沿同一时刻的依赖关系追问就一定能到达自存者？**

先区分第 34 段提出的理由与其断言。固定同一个现在，排除循环，保留每步的等级要求。令一条依赖链持续延伸，另一条在任意预设的检查深度之后终止。再把终止性本身作为前提检验第 33 段的结论。

关键词　保存、自存、无限回溯、最终原因、同时性

**不能推出**　仅凭每一步都是现在的保存关系和实在性不降，不能排除无穷多层。从 1 出发只会遇到 2、3、…，即使 0 已经自存也到不了它。《第一组答辩》另加能保存他者就能自存，这足以让第一次追问即告结束。

[研读笔记](studies/descartes-conservation.md) · [propagated / reachesIffEnds / localData / traceValue / noReturn / missesZero / presentCounterexample / finiteControl / samePrefix / replyStep / replyExample / endWithoutReply](LeanPhi/Descartes/Conservation.lean)

<a id="descartes-keeper"></a>

### D03B 《第一组答辩（保存他者与自存）》

`descartes-keeper` · 核心 · **待独立复核**

笛卡尔 · [Adam 与 Tannery 编《笛卡尔全集》卷七（1904），参校法文《第一组答辩》](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/141>) · AT VII 111，第 9–19 行。参看第 110、112 页，《第二组答辩》公理 VIII、IX 及《第四组答辩》

**待核原文推断（节述）**

- P1　我现在没有维持自身存在的力量，故须由他者维持。
- P2　我的直接保存者有足够的力量维持一个在它之外的事物。
- C　这个保存者更能凭自己的力量维持自身，因而自存。连第二个原因也无须再问。

**乙有足够的力量维持甲存在，为什么更能凭自身的力量存在？**

固定同一时刻，要求每位保存者都实际有能力维持其所保存的对象。比较保存两个不同实体的难度，再查从难到易的规则究竟给了哪一个比较。用一条能到头的链排除无穷回溯的干扰。

关键词　保存、自存、能力、难易、第一组答辩

**不能推出**　乙能维持甲存在，仍可能要靠丙维持自己。追问在丙终止。若要只凭从难到易断定乙自存，还须比较维持乙和维持甲的难度。

[研读笔记](studies/descartes-keeper.md) · [comparisonIff / thresholdIff / respectsVIII / byComparison / chainLocal / chainFits / middleCounterexample / equalDifficulty / directExample](LeanPhi/Descartes/Keeper.lean)

<a id="descartes-perfections"></a>

### D03C 《第二组答辩（保存我的原因与它自己的完满性）》

`descartes-perfections` · 核心 · **待独立复核**

笛卡尔 · [维基文库法文《第二组答辩》，对读 Adam 与 Tannery 编卷七拉丁文](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/R%C3%A9ponses_de_l%E2%80%99auteur_aux_secondes_objections>) · 几何式陈述，公理 VII–IX，命题三开头及末段，AT VII 166、168–169

**待核原文推断（节述）**

- P1　直接保存者能够维持我存在，并有对所谈完满性的认识。
- P2　能做更难的事就能做较容易的事。创造或保存实体比创造或保存其属性更难。
- P3　思维者知道自己缺少某种完满性且有能力给自己，就会立即给自己。
- C　我的保存者若缺少这些完满性，就有能力把它们给自己，故不能缺少它已认识的这些完满性。

**从维持甲这一实体存在，能推出有能力给乙自己增添它所认识而缺少的完满性吗？**

区分我的属性与保存者自己的属性。比较命题三开头和末段对同一公理的使用，分别检验只比较同一实体及其属性、以及允许跨实体比较的读法。

关键词　公理九、完满性、实体、属性、第二组答辩

**不能推出**　按谈话记录限定的同一实体读法，命题三开头的能力推断成立，末段却从维持甲转到赋予乙一项属性。若另给跨实体的难易比较，末段才可沿这条路推出。

[研读笔记](studies/descartes-perfections.md) · [ownStep / transferIff / wideStep / viaSelf / noLack / possession / narrowCounterexample / changedAttribute](LeanPhi/Descartes/Perfections.lean)

<a id="descartes-meditations-4"></a>

### D04 《第一哲学沉思集·第四沉思》

`descartes-meditations-4` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_IV>) · 第 9–12 段，尤其第 12 段关于偶然猜对的让步，AT VII 59–60

**待核原文推断（节述）**

- P1　我对真相的领会还不够清楚分明，此时仍可以肯定、否定或暂不判断。
- P2　按自然之光，知性的领会应当总是先于意志的决定。
- C　此时作出肯定或否定就没有正确使用自由意志，即使偶然选对也不能免于过失。

**第 12 段明说判断可能碰巧为真。由知性的领会应先于意志决定，怎样推出把握不够清楚时即使猜对也有过失？**

保留盒中石子的例子，让猜测碰巧属实。再比较事先已有少量证据与已有清楚分明领会。查“先于”只说时间顺序，还是还要求领会达到某种程度。不得把作者承认的猜对当成对他的反例。

关键词　错误、意志、知性、悬置判断

**可推出**　按理论判断须由充分领会引导的规范，未看清就决定即使猜中也属失当。若只要求在时间上曾先有领会，猜测也可满足这个次序。结论不涉及紧急行动。

[研读笔记](studies/descartes-judgment.md) · [noLicense / suspension / luckyPair / agreementIff / conjecture](LeanPhi/Descartes/Judgment.lean)

<a id="descartes-meditations-5"></a>

### D05 《第一哲学沉思集·第五沉思》

`descartes-meditations-5` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_V>) · 第 7–11 段，尤其是第 9 段的异议与第 10、11 段的回应

**待核原文推断（节述）**

- P1　我有最完满者的观念。凡清楚分明地认识到属于某物的性质，确实属于它。
- P2　每当思考最完满者，就必须把一切完满性归给他。存在是一种完满性，我清楚分明地理解永远存在属于他的本性。
- C　存在与上帝不可分离，因而上帝确实存在。

**从存在与上帝的本质不可分离到上帝现实存在，凭什么多走一步？作者自己承认山谷不可分离不能证明世上有山。**

先在无山而保留山谷不可分离的情境下检验第 9 段异议。逐条保留第 7、10、11 段的回应，查“事物本身的必然性决定我这样想”究竟有独立根据，还是已经用了所求。不能只反驳作者也拒绝的山谷推断。

关键词　本质、必然存在、实例、类比

**尚未判定**　即使凡有实例就必然存在，也可能没有实例。§10 另诉诸事物本身的必然性，答辩还论及可能性与凭自身力量存在。强前提足够，但是否已有独立理由支持它仍待查。

[研读笔记](studies/descartes-essence.md) · [instanceIff / thoughtContrast / valley / assertsExistence / unconditionalIff / ownPower / positiveCase](LeanPhi/Descartes/Essence.lean)

<a id="descartes-attention"></a>

### D05A 《第五沉思（注意与记忆）》

`descartes-attention` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本，对读答辩](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_V>) · §§13–16，AT VII 69–71。对读第三沉思 §§2–4、28，第四沉思 §17 及第四组答辩

**待核原文推断（节述）**

- P1　正在清楚分明地领会一段论证时，我不能不信。离开证明，只记得曾经明白，怀疑仍可重来。
- P2　作者说，专注于证明的理由时可先确知上帝存在。知道上帝存在且不欺骗后，回忆曾清楚领会才足以维持确定性。
- C　区分当下审视和事后回忆，便可以先取得保证，再保存过去的确定性。

**若保留证明要先知道上帝不欺骗，证明这件事本身是否一定绕回对记忆的保证？**

把当下独立证明与借助记忆的证明分开。让两个理由先后看清，再让一次审视涵盖两个理由。检查指控循环究竟需要排除什么。

关键词　笛卡尔循环、注意、回忆、确定性

**尚未判定**　在只准用当下独立领会与事后获得保证的回忆这两条规则时，需要一条能独立起步的证明。每个理由都曾各自看清，不能保证在一次审视中看清全部。作者的证明能否这样把握仍待查。

[研读笔记](studies/descartes-attention.md) · [needsStart / recallIff / separateReasons / commonAttention](LeanPhi/Descartes/Attention.lean)

<a id="descartes-meditations-6"></a>

### D06 《第一哲学沉思集·第六沉思》

`descartes-meditations-6` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) · 第 9 段，AT VII 78，实在区分论证

**待核原文推断（节述）**

- P1　我清楚分明地理解的东西，上帝都能按照我这样理解的样子使之成立。
- P2　我对自己有一个清楚分明的观念，即只是思维而无广延的东西。对身体也有一个分明的观念，即只是广延而不思维的东西。
- C　我和我的身体实在有别，我可以离开身体而存在。

**清楚分明地分开理解心与身，怎样才能推出两者能够分离存在？**

原文已明说上帝能实现清楚分明之所思。先保留这条前提，查“分别理解两组属性”是否已是“理解一方能不带另一方存在”。再用旧题的两张表比较可理解和可实现的情形，标出哪种反例违反了明说的前提。

关键词　心身、可设想性、可能性、实在区分

**可推出**　若完整地理解心灵能无身体而在，且神能按所理解的情形实现分离，便可推出心身有别。分开列举相反属性可以说明不同，单凭这一点不能保证可分离。

[研读笔记](studies/descartes-separation.md) · [canSeparate / opposite / profilesOnly / fullExample](LeanPhi/Descartes/Separation.lean)

<a id="descartes-continuity"></a>

### D06A 《第六沉思（梦醒与一生的连续性）》

`descartes-continuity` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本，对读答辩](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) · §24，AT VII 89–90。回查第一沉思 §5 和第六沉思 §7

**待核原文推断（节述）**

- P1　梦境不会像清醒经历那样，经记忆接到一生其余全部行动上。
- P2　这一次的事件有清楚的来处、时间和地点，能与我其余生活无间断地相接。
- C　这一次我可以确知事情发生于清醒时。

**第一沉思排除的标志与这里认出清醒的根据是否相同？**

同一组经历，分别只给眼前线索、实际连续关系和自以为连续的报告。区分能判定一次与每次都能判定。

关键词　梦、记忆、清醒、连续性

**可推出**　若梦不能接入整段生活，且确知眼前经历与过去真正相接，就能断定这一次清醒。梦也可以显得连贯。只凭连贯感，或要求每次都能判定，均超出这一步。

[研读笔记](studies/descartes-continuity.md) · [wakingFromLink / trueLink / seemingLink](LeanPhi/Descartes/Continuity.lean)

<a id="descartes-parts"></a>

### D06B 《第六沉思（看不出部分与不可分）》

`descartes-parts` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本，对读答辩](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) · §19，AT VII 85–86。参看《提要》§2 及《第五组答辩》AT VII 390

**待核原文推断（节述）**

- P1　我反省自己时不能分辨出部分，并把自己理解为一个整全的东西。
- P2　失去身体的部分没有减掉心灵的一部分。意愿、感受、领会出自同一心灵，作者不把这些机能当成部分。
- P3　任何广延物在思想中都可以划分。
- C　心灵不可分，身体可分。即使没有先前的证明，单凭这一区别也足以判定心身有别。

**反省时分辨不出心灵的部分，加上同一主体行使不同机能，能否推出心灵根本不可分？**

先把整全理解为一个主体统摄活动。保留作者对肢体和机能的排除，检查是否还容许一种反省不能分辨的划分。再分别检验直接从分辨能力到区别的读法与把整全读成绝对单纯的读法。

关键词　可分性、心身、部分、反省

**不能推出**　若“整全”指同一主体在思维，排除按肢体和机能划分仍容许反省辨不出的一种划分。若直接确知绝对单纯，此例即被排除。此处只查从反省到不可分的一步，保留 §9 和 §19 的其他读法。

[研读笔记](studies/descartes-parts.md) · [detectsIff / different / hiddenCut / directTest](LeanPhi/Descartes/Parts.lean)

<a id="descartes-power"></a>

### D03D 《第三沉思（保存自己的力量）》

`descartes-power` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本，对读答辩](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_III>) · §§31–32，AT VII 49。对读《第一组答辩》AT VII 111 和《第四组答辩》末段关于能力的限定

**待核原文推断（节述）**

- P1　我在此处只就自身作为思维之物来考查。
- P2　若有使我继续存在的力量，我就会觉知它。我也体验到自己没有这样的力量。
- P3　我的继续存在需要原因。
- C　我不能凭自身的力量维持存在，须依赖另一个存在者。

**我能觉知正在思维，是否就能觉知使我在下一刻仍存在的力量？**

固定当下思维都可觉知。分别设想未使用的能力、正在行使却未辨明作用的能力、被清楚觉知的自我保存。核对从活动到自身力量的转移，另查此处的体验是否直接指向力量不存在。

关键词　保存、自知、能力、活动

**可推出**　若直接接受我没有自存力量且保存必有原因，排除自己后可得他因。若只采信我未觉察这种力量，还要查我有没有准备使用它。

[研读笔记](studies/descartes-power.md) · [byAbsence / byAttention / unused / testWithOutside](LeanPhi/Descartes/SelfKnowledge.lean)

<a id="descartes-sensation"></a>

### D06C 《第六沉思（感觉的主动来源）》

`descartes-sensation` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本，对读答辩](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>) · §10，AT VII 79–80。对读第三沉思 §§8–11 和本篇 §§7、9

**待核原文推断（节述）**

- P1　我有正在使用的被动感觉能力，必有产生观念的主动能力。
- P2　产生这些观念不先要求理智活动。我没有参与，它们甚至常违背我的意愿出现。
- P3　§9 把此处的我作为思维之物来考察。
- C　产生这些观念的主动能力属于与我有别的实体。

**第三篇准许未知的内在能力产生观念，第六篇凭什么排除它？**

分开考察不随意、没有自觉参与和无需任何理智活动。保留梦例，再加上 §9 的本性论，查哪种内在来源仍然可能。将判为物体的第二步另查。

关键词　感觉、意志、思维、外因

**可推出**　在把我限定为思维者、在我的能力必涉及理智而产生感觉的主动能力不涉及理智时，可以排除内因。单靠不随意则不能。

[研读笔记](studies/descartes-sensation.md) · [outside / notChosen / twoRoles](LeanPhi/Descartes/Sensation.lean)

<a id="descartes-wax"></a>

### D02A 《第二沉思（蜡的变化）》

`descartes-wax` · 核心 · **待独立复核**

笛卡尔 · [维基文库拉丁文，Adam 与 Tannery 本](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_II>) · §§11–14，AT VII 30–33。对读第六沉思 §§1–3 论想象与理解

**待核原文推断（节述）**

- P1　承认加热前后还是同一块蜡，感官性质已变。
- P2　我知道它能有无数变化，无法把这些变化逐一想象出来。
- C　把握蜡的可变性依靠心智的审察。

**不能逐一想象蜡的无数变化，足以说明凭什么把握它的可变性吗？**

同一块蜡可以用一条规则连续改变形状。比较逐幅描画、按规则生成与理解规则。对读千边形，另查追踪同一块蜡是否已被预先接受。

关键词　蜡、想象、理解、同一性

**尚未判定**　一批有限图像不能穷尽蜡的可能变化。若要排除随规则逐次生成的想象，须说明作者说的把握要求什么。

[研读笔记](studies/descartes-wax.md) · [beyond / changing / inspect / instanceOfInspection](LeanPhi/Descartes/Wax.lean)

<a id="descartes-speech"></a>

### D07A 《谈谈方法第五部分（言语与理性）》

`descartes-speech` · 核心 · **待独立复核**

笛卡尔 · [维基文库法文，Cousin 校订本（1824）](<https://fr.wikisource.org/wiki/Discours_de_la_m%C3%A9thode_%28%C3%A9d._Cousin%29/Cinqui%C3%A8me_partie>) · 第五部分末，紧接自动机的两项辨别办法，参照第一部分开头

**待核原文推断（节述）**

- P1　作者认为人只需很少理性就能通过话语或自创符号表达思想。
- P2　他报告动物不能这样表达，即使某些动物能发音，且同种动物在训练表现上有差异。
- C　动物不只理性更少，而是全无理性。

**各种动物的表现即使有差异，为何最好者只要有一点理性就应达到表意门槛？**

把最低门槛设得很低。保留同种差异、分属不同本性、能发音和人能用手势，检查动物是否仍可有未达门槛的能力。

关键词　表意、能力、门槛、种差

**不能推出**　若按程度检验第五部分的比较理由，同种有高下、表意所需很少，仍不能保证最高者跨过门槛。把理性当成不可分的种差时，须另查这一前提。

[研读笔记](studies/descartes-speech.md) · [exclude / thresholdIff / belowThreshold / reached](LeanPhi/Descartes/Speech.lean)

<a id="descartes-mechanism"></a>

### D08B 《哲学原理（从现象反推构造）》

`descartes-mechanism` · 核心 · **待独立复核**

笛卡尔 · [第三部拉丁文与第四部 AT VIII-1、IX-2 法文对读](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_9/Texte_entier>) · 第三部 §§43–47，第四部 §§203–206，AT VIII-1 目次及正文第 325–329 页，AT IX-2 第 321–325 页

**待核原文推断（节述）**

- P1　不同构造的钟表能够使指针给出同样的读数。
- P2　某一候选机制满足所观察的现象，目标性质在该机制中成立。
- C　当前现象足以确定实际构造具备该性质。区分一般性质和特定细节。

**两个内部机制能产生同样的外部现象时，哪些性质仍可由现象确定？**

让两表读数一直相同而内部装置不同。另设一张读数不同的表，检查可辨认的一般性质是否必须由所有同读数的表共享。对照第三部对初态的让步。

关键词　假说、确定性、同效、构造

**尚未判定**　同一组现象可以确定共通性质而不确定具体构造。作者承认多种机制可能同效。能否由光等现象推出他在 §206 所需的普遍构造，尚待另证。

[研读笔记](studies/descartes-mechanism.md) · [transferIff / sameDial / general / robust](LeanPhi/Descartes/Mechanism.lean)

<a id="descartes-impact"></a>

### D08A 《哲学原理第二部（第六条碰撞规则）》

`descartes-impact` · 核心 · **待独立复核**

笛卡尔 · [Adam 与 Tannery 第九卷第二分册法文，参校第八卷拉丁文](<https://fr.wikisource.org/wiki/%C5%92uvres_de_Descartes/%C3%89dition_Adam_et_Tannery/Tome_9/Texte_entier>) · II §§36、40、43–45、51–53。拉丁本 AT VIII-1，法文增释 AT IX-2，第 92–93 页

**待核原文推断（节述）**

- P1　两个孤立、完全坚硬、大小相等的物体相遇。B 带四级速率，C 静止。
- P2　作者在法文中把两个可转移的量分给推动与反弹，认为没有更强的理由偏向其中一方。
- C　B 传给 C 一级，自身以三级反弹。

**交换等大物体的名称与交换两种效果有相同的对称性吗？**

以半级为单位。让等量、部分传递、部分反弹和交换两球名字均保持，比较不同分配。再加入两个效果均分。

关键词　运动、对称、均分、碰撞

**不能推出**　在把无偏理解为等大物体交换名称不影响物理结果时，仍定不出四级中的一级。若无偏已要求两种效果等分，原数值随即成立。

[研读笔记](studies/descartes-impact.md) · [covariance / conserved / alternative / exchangeIff](LeanPhi/Descartes/Impact.lean)

<a id="descartes-training"></a>

### D09A 《论灵魂的激情第一部（训练与支配）》

`descartes-training` · 核心 · **待独立复核**

笛卡尔 · [维基文库法文，Cousin 校订本（1824）](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Premi%C3%A8re_partie>) · 第一部 §§45–50，特别是 §50 末。对读 §§148、211–212

**待核原文推断（节述）**

- P1　训练可改变狗遇鸟和闻枪声时的习惯动作。
- P2　人可以做得更好。让步承认每个人对每一项激情都能学会一种适当的调节。
- C　即使最弱的人，善加训练也能获得对全部激情的支配。

**每项分别能练成，是否担保同一个人能保有一套兼顾全部的调节能力？**

保留动物训练成功、普通人能兼得、较弱者每项能分别学会。考察最后学成一种是否可使另一种失效。

关键词　训练、激情、量词、相容

**不能推出**　若全部支配指一个人能够保有一套涵盖各项的调节能力，逐项可训练仍未排除后一次学习破坏前一次所得。

[研读笔记](studies/descartes-training.md) · [combineIff / individual / interference / accumulation](LeanPhi/Descartes/Training.lean)

<a id="descartes-replies"></a>

### D10 《第七组反驳与答辩（可疑与假）》

`descartes-replies` · 核心 · **待独立复核**

笛卡尔 · [Adam 与 Tannery 第七卷拉丁文，布尔丹质疑与作者批注分读](<https://fr.wikisource.org/wiki/Page:Descartes_-_%C5%92uvres,_%C3%A9d._Adam_et_Tannery,_VII.djvu/511>) · 布尔丹第一问与笛卡尔批注 AT VII 454–465、481。参照第一沉思 §§2、11–12

**待核原文推断（节述）**

- P1　求确定时，对可疑与已知假的旧意见一概不予采纳。
- P2　随后逐一检查，只重新采纳得到确证的意见。
- C　求知期间可暂时把可疑意见当假处理，后来仍可依新根据接纳。

**暂时拒作依据是否等于断定反命题为真，或永远无法重新接纳？**

同一篮里放一真一假，先全取出，再只放回确认完好的。分开检验使用、真值和后续接纳。

关键词　方法怀疑、反驳、暂缓、真值

**作者已反驳**　对寻找确定依据这项用途，暂时不用可疑意见和不用已知假的意见相容。由此断言其反面或断言日后一直不可知，都超出作者的方法。

[研读笔记](studies/descartes-replies.md) · [sound / basket / later](LeanPhi/Descartes/Reply.lean)

<a id="descartes-method"></a>

### D07 《谈谈方法》

`descartes-method` · 延伸 · **待独立复核**

笛卡尔 · [维基文库法文，Cousin 校订本（1824）](<https://fr.wikisource.org/wiki/Discours_de_la_m%C3%A9thode_%28%C3%A9d._Cousin%29/Deuxi%C3%A8me_partie>) · 第二部分，四条规则中的第二至第四条

**待核原文推断（节述）**

- P1　研究者把选中的困难分成若干小项，按次序求解。
- P2　每个已列出的小项都得到正确解答。
- C　整项研究无遗漏。这里有意抽去第四条以考察它的作用。

**把困难分解并按顺序解决每一部分，能否替代对遗漏的全面检查？**

将一个问题分成三种情形，只列出并正确解决前两种。分别检查已列情形的解答和分类是否穷尽。

关键词　方法、分解、次序、穷尽

**读者追问**　一个依次解完已列小题的人仍可能漏题。第四条明确把复查写进方法，删去它产生的反例不归作者。

[研读笔记](studies/descartes-method.md) · [scopeIff / omission / review](LeanPhi/Descartes/Method.lean)

<a id="descartes-principles"></a>

### D08 《哲学原理》

`descartes-principles` · 延伸 · **待独立复核**

笛卡尔 · [维基文库法文，Desrez 版（1838）](<https://fr.wikisource.org/wiki/Principes_de_la_philosophie>) · 第一部第 45–46 条，疼痛的例子

**待核原文推断（节述）**

- P1　分明的知觉按定义先须清楚，还须与其余内容分开。
- P2　人可以清楚地感到疼痛，却把感觉同关于身体的含混判断混在一起。
- C　分明蕴含清楚。反向并非总成立。

**清楚与分明可以互换吗？两个方向是否都成立？**

某人清楚地感到疼痛，同时把痛感与受伤部位的性质混为一谈。检查这能反驳哪一个方向。

关键词　清楚、分明、知觉、判断

**可推出**　分明须先清楚。清楚的痛感仍可混入一个关于体内事物的判断，逆向失效是作者明举的例子。

[研读笔记](studies/descartes-principles.md) · [clearOfDistinct / converseIff / pain](LeanPhi/Descartes/Clarity.lean)

<a id="descartes-passions"></a>

### D09 《论灵魂的激情》

`descartes-passions` · 延伸 · **待独立复核**

笛卡尔 · [维基文库法文，Cousin 校订本（1824）](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/Premi%C3%A8re_partie>) · 第一部第 13 条，参照第 16–18 条

**待核原文推断（节述）**

- P1　即使知道朋友不会真的击打，眼睑仍会闭上。
- P2　闭眼违背当下意愿。有从刺激到运动的身体通路。
- C　这次闭眼不依赖意愿。另查这是否已经排除心灵的一切介入。

**从身体发生了运动能否推出主体有意使它发生？**

比较主动闭眼与朋友佯装击打时违背意愿的闭眼。让动作相同，只改变是否有相应意愿的设定。

关键词　身体运动、意志、激情、行动

**作者已反驳**　违背意愿的闭眼已足以排除从身体运动到相应意愿的全称推断。推到心灵没有任何介入则要另分主动发起和伴随的知觉。

[研读笔记](studies/descartes-passions.md) · [twoClosures / noInitiation / concurrent](LeanPhi/Descartes/Blink.lean)

<a id="aristotle"></a>

## 亚里士多德

逐步核查原典中作者实际采用的推断。排除作者已反驳的观点和读者追问。重点检查全称换位、严格原因和由程度比较转向目标相同的论证。

[书目数据](catalog/aristotle.json) · [回到总览](#哲学原典研究总览)

形式化难度 ★★ · 研究潜力 ★★★★

<a id="aristotle-categories"></a>

### A01 《工具论·范畴篇》

`aristotle-categories` · 核心 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，E. M. Edghill 英译](<https://classics.mit.edu/Aristotle/categories.1.1.html>) · 第 2 章，按述说主体和存在于主体作四分

**“能用来述说某个主体”与“存在于某个主体中”是否为同一个关系？**

把“人”之于某个具体的人和某一份语法知识之于某个心灵并列，分别标出哪一关系成立。

关键词　谓述、主体、内在

**读者追问**　第 2 章未从两种关系各有主体推出二者共享主体。模型区分了这两个条件，未发现作者在这里作出该推断。

[研读笔记](studies/aristotle-categories.md) · [distinguish / sharedImpliesBoth / sharedOfTransfer / modelRows / knowledgeSharedIff / compareModels](LeanPhi/Aristotle/Categories.lean)

<a id="aristotle-interpretation"></a>

### A02 《工具论·解释篇》

`aristotle-interpretation` · 核心 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，E. M. Edghill 英译](<https://classics.mit.edu/Aristotle/interpretation.1.1.html>) · 第 9 章，19a23 起的必然性限定与 19a30 起的明日海战

**“必然发生或不发生”能否推出“必然发生，或者必然不发生”？**

从同一个今天分出两个可能的明天，一个有海战，一个没有。让必然性分别作用于整句和每个选项。

关键词　未来偶然命题、必然性、析取、范围

**作者已反驳**　19a30 起作者自己否定了把必然性分给两个选项的推断。海战与无战都可能的模型支持这一反驳，不能用来指控作者犯了该错误。

[研读笔记](studies/aristotle-interpretation.md) · [settledImpliesWhole / neitherNecessary / settledIffNoSplit / ruleIffUnique / oppositePair / seaBattle / timeStillOpen](LeanPhi/Aristotle/SeaBattle.lean)

<a id="aristotle-prior"></a>

### A03 《工具论·前分析篇》

`aristotle-prior` · 核心 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，A. J. Jenkinson 英译](<https://classics.mit.edu/Aristotle/prior.1.i.html>) · 第一卷第 2 章 25a17–19 的全称肯定换位，回查 I.1 24b26–30，对照 I.4 25b37–40 及《解释篇》7，17b16–26

**待核原文推断（节述）**

- P1　每个乙都是甲。
- P2　可用前段已经证明的全称否定换位规则。
- C　有些甲是乙。

**由反设换位得到“没有乙是甲”，凭什么判定它和“每个乙都是甲”矛盾？**

先按 I.1 末句的排除反例条件检验 I.2。再逐句核查《解释篇》7 关于反对句和矛盾句的规则，检查同一模型是否满足这些要求。I.4 的全称结论另行核查。

关键词　三段论、换位、存在预设、空类

**可推出**　据《解释篇》7 对反对句和矛盾句的要求，反证成立。只按类包含构造的空项模型违反反对句不能同真的规则，已撤回原典缺口初判。I.2 未明引该章，跨篇适用性待独立复核。

[研读笔记](studies/aristotle-prior.md) · [excludesException / denialIff / noneConverts / compatibleIffEmpty / barbara / emptyMinor / conversionIffWitness / anySufficientCondition / withSubject / occupiedMinor / refuteDenial / conversionFromOpposition / emptyMinorViolatesOpposition / oppositionIffWitness / oppositionExample](LeanPhi/Aristotle/Prior.lean)

<a id="aristotle-posterior"></a>

### A07 《工具论·后分析篇》

`aristotle-posterior` · 核心 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，G. R. G. Mure 英译，核对 Aristotle Reader 的 Ross 1964 希腊文](<https://classics.mit.edu/Aristotle/posterior.1.i.html>) · 第一卷第 13 章，78a22–78b4，行星远近与闪烁的例子，参看第一卷第 3 章对循环证明的限制

**待核原文推断（节述）**

- P1　行星不闪烁，凡不闪烁的天体都近。后一个前提在本例中从归纳或感知取得。
- P2　本例还给定凡近的天体都不闪烁，近是其不闪烁的原因。
- C　第一段推出行星近。以近为中项，第二段推出行星不闪烁，作者说这一次还给出了缘故。

**两个可互换的谓词都能充当中项时，证明事实与说明原因有何差别？**

沿用文中的天文学设定，暂取“近”和“不闪烁”同外延且只有前者解释后者。交换中项，检查结论真假与解释方向。

关键词　证明、中项、事实、原因

**可推出**　从行星不闪烁推出行星近，再以近解释不闪烁，两次推理分别有效。若原先一条行星判断也没有，仅靠互换无法起步。作者给定了起点和解释方向，未从互推本身证明哪一项是原因。

[研读笔记](studies/aristotle-posterior.md) · [nearOfSteady / steadyOfNear / sound / needsStart / bothIffStart / directionUnderdetermined / observationTest](LeanPhi/Aristotle/Planets.lean)

<a id="aristotle-virtue-aim"></a>

### A04 《尼各马可伦理学（技艺与德性）》

`aristotle-virtue-aim` · 核心 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，W. D. Ross 英译](<https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html>) · 第二卷第 6 章，1106b8–16 的条件句，前接训练者例，后接情感和行动段

**待核原文推断（节述）**

- P1　各门技艺做好作品时，都以相对于人的适中为目标和衡量标准。
- P2　德性如同自然，比任何技艺更精确、更好。
- C　德性也以适中为目标。

**精确和优良程度的比较，能否把技艺的目标传给德性？**

保留两种比较和每门技艺的目标，只改变德性是否以适中为目标。核查 1106b16 起是否另行给出支持结论的依据，分清类比和严格推出。

关键词　德性、技艺、中道、类比推理

**不能推出**　仅据 1106b8–16，技艺以适中为目标，加上德性更精确、更好，不能保证德性也以适中为目标。若此处只是类比，结论只限定其证明力。后文关于行动与情感的理由须另查。

[研读笔记](studies/aristotle-virtue-aim.md) · [premisesUnchanged / independentGoal / samplePremises / comparisonCounterexample / noEntailment](LeanPhi/Aristotle/VirtueAim.lean)

<a id="aristotle-wall"></a>

### A05 《工具论·后分析篇（墙为何不呼吸）》

`aristotle-wall` · 核心 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，G. R. G. Mure 英译](<https://classics.mit.edu/Aristotle/posterior.1.i.html>) · 第一卷第 13 章，78b13–28，行星和月相例之后的墙例

**待核原文推断（节述）**

- P1　若非动物是墙不呼吸的严格原因，动物性就应是呼吸的原因。
- P2　并非每个动物都呼吸。
- C　非动物并非墙不呼吸的严格原因。

**从“并非每个动物都呼吸”到排除所提的严格原因，用到了哪一条全称要求？**

先检验“呼吸者皆为动物，墙皆非动物，故墙皆不呼吸”。再就排除严格原因的另一步，回查 I.4 和 II.16–17，查明何种原因要求凡具此性者皆有此结果。保留前一判断，勿将第二格推理误判为无效。

关键词　严格原因、第二格、全称条件

**可推出**　墙不呼吸由第二格推出。排除严格原因还需肯定原因在相应范围内保证结果。按 I.13 对整个动物类的检验，结合 II.16 的原因要求，这一步成立。若所限范围排除了全部不呼吸的动物，单凭全域的反例无法排除该原因。

[研读笔记](studies/aristotle-wall.md) · [wallFact / absenceSuffices / weakFlipFails / rejectCause / testIffCoverage / allAnimalsIff / rejectionIff / rejectionCriterion / oneExceptionEnough / fixedFacts / rangeContrast](LeanPhi/Aristotle/Wall.lean)

<a id="aristotle-explanation-denial"></a>

### A06 《工具论·后分析篇（原因的否定）》

`aristotle-explanation-denial` · 核心 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，G. R. G. Mure 英译，核对 Aristotle Reader 的 Ross 1964 希腊文](<https://classics.mit.edu/Aristotle/posterior.1.i.html>) · 第一卷第 13 章 78b16–23 的冷热例与转换规则，连读第二卷第 16 章 98b25–38 和第 17 章

**待核原文推断（节述）**

- P1　某个肯定条件是一个属性出现的原因。
- C　该条件的否定就是该属性不出现的原因。

**从有此因便有此果，能否进而要求无此因便无此果，并由此解释结果的缺失？**

核对原段的原因种类和论域。先检验同一适用范围内是否容许另一原因单独产生同一结果。再查 II.16 关于同一结果有不同原因的论述是设问还是定论。即使原因与结果同外延，也要单独检验解释方向。

关键词　正反转换、原因、必要条件、多因一果

**尚未判定**　若凡有结果者都有此条件，便能推出无此条件则无此结果。仅凭事实互推和肯定解释，仍不能选定否定解释。I.13 明说正反规则。若允许代入否定项并在解释中消去双重否定，可从前一规则得到后一规则。能否这样代入待复核。

[研读笔记](studies/aristotle-explanation-denial.md) · [denialIffNoException / denialOfNecessary / necessityOfDenial / excludeBoth / rangeTest / explanationChoice / flipOnClosedTerms / closedTermsExample](LeanPhi/Aristotle/ExplanationDenial.lean)

<a id="aristotle-cause-extent"></a>

### A06B 《工具论·后分析篇（结果一定比原因更广吗）》

`aristotle-cause-extent` · 核心 · **待独立复核**

亚里士多德 · [希腊文据 Aristotle Reader 的 Ross 1964 校本，参照 MIT Internet Classics Archive 的 G. R. G. Mure 英译](<https://aristotle.johnhboyer.com/APo/book/2/?loc=99a%3A36>) · 第二卷第 17 章 99a30–37，连读 99a37–99b7 的另一个原因及第二卷第 16 章的月食例

**待核原文推断（节述）**

- P1　每个 B 都有 A。B 适用于各个 D 种，且比每一个单独的种更广。
- P2　就这些 D 而言，B 是 A 的原因。
- C　A 必须比 B 更广。

**仅凭 B 解释各个 D 种的 A，能否推出至少有一个对象有 A 而没有 B？**

核对 99a32 的“更广”修饰哪一项。让 B 恰好覆盖各个种的总体，再分别让另一种有、没有一例脱离 B 的 A。对照已假定多种互斥原因的读法。

关键词　解释方向、外延、多因一果

**不能推出**　若 99a32 只说 B 比各单独的种更广，则单凭 B 解释 A 推不出 A 比 B 更广。甲乙兼有两项、丙两项皆无就能反驳。若按 Mure 英译已给定 A 更广，或另有一类经排斥 B 的原因得到 A，反例不适用。

[研读笔记](studies/aristotle-cause-extent.md) · [notWiderIffDenial / widerOfOtherKind / widerIffSeparate / sameExtentCounterexample / otherKindContrast](LeanPhi/Aristotle/CauseExtent.lean)

<a id="aristotle-topics"></a>

### A08 《工具论·论题篇》

`aristotle-topics` · 核心 · **待独立复核**

亚里士多德 · [W. A. Pickard-Cambridge 英译，核对 Aristotle Reader 的 Ross 1958 希腊文](<https://classics.mit.edu/Aristotle/topics.1.i.html>) · 第一卷第 1 章 100b18–101a5，从公认意见的界定到争辩推理的两种情形

**待核原文推断（节述）**

- P1　所讨论的争辩推理从公认或看似公认的意见出发。要区分前提仅仅看似公认和推理仅仅看似有效。
- P2　真正公认的意见，表象没有一个完全浮于表面。
- P3　作者说争辩论证的前提中有这种浅表假象，接着谈到虚假易被识破。
- C　并非一切看似公认的意见都真正公认。

**作者凭什么从争辩推理的前提出发，断定存在看似公认而实际不公认的意见？**

分开两类争辩推理。先找一个看似公认的具体前提，核对“通常”修饰什么，检查是否已由定义预设要找的实例。再对照原问题。多数人接受的见解是否一定能取得科学证明所需的前提资格？让多数人接受一个实际为假的前提，分别核查认同和真值。

关键词　公认意见、辩证推理、证明

**可推出**　若争辩论证中确有一条前提的假象完全浮于表面，结合原文的分类和排除条件，可找出看似公认而实际不公认的意见。只列推理类型不够。前提全公认而推理仅似有效的情形，在《辨谬篇》2 的前提限制下会被漏掉。

[研读笔记](studies/aristotle-topics.md) · [premiseCases / witnessOfSurface / notAllGenuine / firstAlreadySupplies / omittedCaseIff / notAllSurface / surfaceExample / classificationAlone / votesDoNotGuaranteeTruth](LeanPhi/Aristotle/Endoxa.lean)

<a id="aristotle-refutations"></a>

### A09 《工具论·辨谬篇》

`aristotle-refutations` · 核心 · **待独立复核**

亚里士多德 · [W. A. Pickard-Cambridge 英译，核对 Aristotle Reader 的 Ross 1958 希腊文](<https://classics.mit.edu/Aristotle/sophist_refut.1.1.html>) · 第 5 章 167b1–8，后件谬误的雨例。对读第 2 章 165b7–8、第 11 章 171b7–21 和《论题篇》I.1

**待核原文推断（节述）**

- P1　作者举例说明人们怎样把后承关系倒过来。若下过雨，地面就湿。
- P2　现在地面湿。
- C　人们据此断定下过雨。作者明确说这个结论并非必然。

**从下雨必使地湿和地湿推出下雨，是否需要排除其他湿地原因？**

在一个情境中下雨，在另一个情境中只洒水，两地均湿。比较单向蕴含和双向蕴含。

关键词　后件、谬误、逆命题

**作者已反驳**　下过雨会地湿，地湿却未必下过雨。无雨而洒水的一行使两个前提真、结论假。作者自己否定了这一推断的必然性。若两前提都公认，错误仍可出在推理方式上，正好检验 A08 对读的分类差异。

[研读笔记](studies/aristotle-refutations.md) · [converseIffOtherRequiresRain / converseIffNoExtra / rainCase / overlapCase / classificationTest / sameDialogue](LeanPhi/Aristotle/Consequent.lean)

<a id="aristotle-metaphysics"></a>

### A10 《形而上学》

`aristotle-metaphysics` · 延伸 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，W. D. Ross 英译。对照 Ross 校本希腊文](<https://classics.mit.edu/Aristotle/metaphysics.4.iv.html>) · 第四卷第 3 章 1005b19–32，从同一主体、同一时间和同一方面到同一个人的意见

**待核原文推断（节述）**

- P1　条件一，相反的属性不能在相同时间、相同方面属于同一主体。
- P2　条件二，互相矛盾的意见彼此相反。
- C　同一个人不能同时相信同一个事物既如此又不如此。

**作者从相反属性不能共存过渡到同一个人不可能同时持有相互矛盾的意见，这一步用了哪些条件？**

分清对象具有属性、一个人持有意见、同一个人说出两句话。检查意见本身和持有意见这两个判断是否可互换。保留原问题作对照，若省掉时间或考察方面，不矛盾律会误判哪些陈述？同一块板正面白、背面不白，次日又把正面染黑。分别固定和放开时间、板面。

关键词　不矛盾律、同一性、时间、方面

**可推出**　若相反的意见是同一个人所持的相反状态，原文的两条条件可以排除兼信。没有肯定也可能只是悬置。只凭对象的属性不能同真，不能排除有人同时持有两个内容相反的判断。

[研读笔记](studies/aristotle-metaphysics.md) · [noJoint / noMistake / pairExclusionIff / board / suspension / contentsOnly](LeanPhi/Aristotle/Belief.lean)

<a id="aristotle-choice-taste"></a>

### A10B 《形而上学》

`aristotle-choice-taste` · 延伸 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，W. D. Ross 英译。对照 Ross 校本希腊文](<https://classics.mit.edu/Aristotle/metaphysics.4.iv.html>) · 第四卷第 4 章 1008b12–27，尤其是 18–23 行从择优到判断人和甜味

**待核原文推断（节述）**

- P1　人会去麦加拉而不留在家中，遇井会避开。他认为一项较好，另一项并不较好。
- P2　人认为饮水、见人较好，便去追求这些事。他没有同样地追求和判断一切。
- P3　如果同一事物同样是人又不是人，他本应同样对待一切。
- C　他也必须认为这个是人、那个不是人，这个甜、那个不甜。

**即便已经能识别人和非人，择优避险和追求饮水见人能否保证同一个人也肯定某物甜、另一个东西不甜？**

保持行动、评价、人的分类和食物的实际味道不变，只改变是否尝过甜食并判断它甜。对照 1008b25–27 只要求至少对好坏有确定判断的结语。

关键词　不矛盾律、实践判断、甜味、必然性

**不能推出**　若 1008b18–20 要求行动者实际作出两组判断，即使他避井、寻水、见人并认得人和非人，仍可能只判过水和清汤不甜，未判断过任何东西甜。若甜味只是例子，段末至少有好坏之分的结论仍成立。

[研读笔记](studies/aristotle-choice-taste.md) · [contrastIffPositive / practicalLimit / choices / accurate / tasteIff / tasteCounterexample / sameChoices](LeanPhi/Aristotle/ChoiceTaste.lean)

<a id="aristotle-ethics"></a>

### A11 《尼各马可伦理学》

`aristotle-ethics` · 延伸 · **待独立复核**

亚里士多德 · [MIT Internet Classics Archive，W. D. Ross 英译，核对 Bywater 1890 希腊文](<https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html>) · 第二卷第 6 章 1106a26–b7，训练者分配食物的例子及紧随其后的技艺通则

**待核原文推断（节述）**

- P1　在数目上，6 距 10 和 2 一样远。相对于人的适量则既不过多也不过少。
- P2　6 份对米洛可能太少，对初学者可能太多。跑步和摔跤也有类似情形。
- C　每一种技艺的行家都避免过多和过少，追求并选择相对于我们的适中。

**相对于人的适量能否定义成两个极端的算术平均？训练例子能支持关于每种技艺的通则吗？**

把上下界固定为 10 和 2，比较同样的 6 份食物对新手和训练有素者是否都适量。再检验从训练到每种技艺的范围变化，区分例证与证明。A04 另查从技艺到德性的过渡。

关键词　德性、中道、相对性

**不能推出**　六份太少或太多是作者自己的反例。即使食量、跑步和摔跤全都选对，仍不能单凭这些例子推出每个行家实际都追求和选择适量。掌握合适速度的乐师可以有意选快。若仅说明通常表现或成功施艺的标准，这个偏例不能反驳该概括。

[研读笔记](studies/aristotle-ethics.md) · [separate / trainer / instancesAlone / successIffAim / allExamples / generalIff / expertCounterexample / rightResult](LeanPhi/Aristotle/RelativeMean.lean)

<a id="kant"></a>

## 康德

以虚假承诺为共同案例，区分准则能否普遍化、对方能否同意和行动能否履行，再比较不同判断所要求的普遍性。

[书目数据](catalog/kant.json) · [回到总览](#哲学原典研究总览)

形式化难度 ★★★★ · 研究潜力 ★★★★★

<a id="kant-groundwork"></a>

### K01 《道德形而上学奠基》

`kant-groundwork` · 核心 · **待独立复核**

伊曼努尔·康德 · [波恩康德语料库，德文学院版（AA）](<https://korpora.org/kant/aa04/422.html>) · 第二章，AA IV 422.15–36，第 2 例（借款），对照 403.6–17

**待核原文推断（节述）**

- P1　借款者认为自己急需钱，知道无法偿还，又知道不明确承诺按期还钱就借不到钱。
- P2　设想把自认为陷入困境便许下无意履行的承诺这条准则普遍化。
- C　康德认为届时无人会相信这种许诺，因而许诺及借此实现其目的都会变得不可能。

**普遍作虚假承诺的矛盾来自语句本身，还是依赖听者不再信任承诺这一条件？**

先查从普遍化到无人相信的根据，再查由不信到目的落空。区分能说出许诺和能用许诺获得贷款。勿把康德明说的中间判断记作未提及的前提。

关键词　准则、普遍法则、虚假承诺

**不能推出**　按普遍遵守条件准则的读法，听者即使知道规则，也可能把困境者当成普通借款人。若能看出处境且放贷要求信任，才得到本次借款失败的条件证明。

[研读笔记](studies/kant-promise.md) · [universal / countermodel / doubt / trustIff / noLoan / comparison](LeanPhi/Kant/Promise.lean)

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

以休谟全集为范围，逐段核对前提能否支持结论。区分作者主张、对话人物、经验报告与读者追问，修补另列。

[书目数据](catalog/hume.json) · [回到总览](#哲学原典研究总览)

形式化难度 ★★★★ · 研究潜力 ★★★★★

<a id="hume-impressions"></a>

### 《人性论·第一卷·观念的起源》

`hume-impressions` · 核心 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，第一卷（1739），按网站段落编号](<https://davidhume.org/texts/t/1/1/1>) · T 1.1.1.9–11，SBN 5–7，缺失的蓝色色调，连读第 5–8、12 段

**待核原文推断（节述）**

- P1　T 1.1.1.8 分别诉诸简单印象与观念的恒常配对、对应印象在先的观察。
- P2　T 1.1.1.9 以感官缺失或未接触对象时缺少对应观念为佐证。
- C　T 1.1.1.7 提出简单观念初次出现时来自对应印象。第 10 段由作者自己提出一个例外。

**每个简单观念初现前都已有对应印象吗？休谟自己提出的缺色例在什么条件下反驳这一全称断言？**

分开察觉空缺、可能补出和实际补出。检查第 8 段是否另有先后观察，第 10 段是否报告实际发生的事，并核对下一节对例外的说明。

关键词　印象、简单观念、摹写原则、例外、内插、缺失的蓝色

**作者自举反例**　在补色成功的情境中，缺色观念先于同色印象，严格全称命题失败。休谟本人承认例外。能够设想成功不能证明实际成功，也不能由此断言原文自相矛盾。

[研读笔记](studies/hume-impressions.md) · [strictToInterpolation / rulesAgreeIff / adjacentSource / fillTwice / sharedPairs / gapEvidence / middleFirstIff / interpolationTrial / strictTrialIff / compareTrials](LeanPhi/Hume/MissingShade.lean)

<a id="hume-dependence"></a>

### 《人类理解研究·因果定义中的改述》

`hume-dependence` · 核心 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1777 年版](<https://davidhume.org/texts/e/7#29>) · E 7.29，SBN 76–77，第一项定义的改述。连读 E 7.28、7.30 和注 17

**待核原文推断（节述）**

- P1　E 7.29 在本次事例中，甲出现，接着乙出现。
- P2　与甲相似的各对象之后，都有与乙相似的对象出现。
- C　休谟随即改述，若前一个对象没有出现，后一个也就不会出现。

**所有同类甲之后都有同类乙，是否等于若没有这一次甲，这一次乙就不会发生？**

保留实际的甲先乙后。逐一检查相似事例的全称条件，再固定背景撤去本次甲。检验原文改述的两个方向，另查《人性论》T 1.1.1.8 的依赖推断。

关键词　因果、恒常结合、反事实、必要条件、充分条件

**不能推出**　有甲时总有乙，撤去甲后仍可能有别的途径产生乙。即使只比较相同背景，正向推断仍失败。反过来，本次乙离不开甲，也不能保证同类甲在其他背景下一定足够。

[研读笔记](studies/hume-dependence.md) · [forwardCounterexample / reverseCounterexample / forwardWithin / reverseWithinIff / unobservedRows / regularIffStableWith / butForIffStableWithout / fourCombinations / commonSource](LeanPhi/Hume/CausalInference.lean)

<a id="hume-causation"></a>

### 《人性论·第一卷·必然联系》

`hume-causation` · 核心 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，第一卷（1739），按网站段落编号](<https://davidhume.org/texts/t/1/3/14#33>) · T 1.3.14.31–33，SBN 169–171，因果关系的两种定义及第二条推论。连读第 28–30、35 段

**待核原文推断（节述）**

- P1　T 1.3.14.33 把对象恒常结合与心灵的过渡合起来称为物理必然，撤去这些便是偶然。
- P2　对象或结合或不结合，心灵或被决定从一个过渡到另一个，或没有这样被决定。
- C　不可能在偶然与绝对必然之间容许中间情形。

**对象是否结合、心灵是否形成预期各有两种可能，能否推出偶然与绝对必然之间没有中间情形？**

同类事件的恒常结合和观察者由此及彼的联想，在哪些条件下会给出不同的因果判断？令每次甲都紧接着发生乙，固定先后与邻接。熟悉这一规律的人看见甲就想到乙，初见者没有这种联想。核对“撤去这些”指两项皆无还是不再兼具。

关键词　因果、恒常结合、必然联系、联想、偶然、排中律

**不能推出**　若偶然要求两项皆无，分别作二分无法排除有规律而初见者尚无预期。若偶然只要求两项不同时具备，二分成立，却容许这种不同步。

[研读笔记](studies/hume-causation.md) · [noMiddleIff / withIndifference / complementReading / twoTrials / trainingCounterexample / unseenRow / allTablesIff](LeanPhi/Hume/Necessity.lean)

<a id="hume-common-quality"></a>

### 《人性论·第一卷·判断因果的第五条规则》

`hume-common-quality` · 核心 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，第一卷（1739），按网站段落编号](<https://davidhume.org/texts/t/1/3/15#7>) · T 1.3.15.6–7，SBN 173–174，从第四条规则到第五条。连读第 3–5、8、11 段

**待核原文推断（节述）**

- P1　第四条规则要求同因同果，同果同因。
- P2　几个不同对象产生同一效果。第五条的理由是相似的效果意味着相似的原因。
- C　这些对象必定通过我们发现它们共有的某种性质产生该效果。

**同果同因能保证在已经发现的相似之处找到共同起作用的性质吗？**

分开两两相似、全体共有、已发现及起作用。即使让同一个原因种类始终决定同一种结果，已知的共同点能否区别正例与对照？

关键词　同果同因、相似、共同性质、因果规则

**不能推出**　同果同因可以严格成立，但共同起作用的内芯可能尚未被识别。同面卡能发不同音，单凭已知图案无法归因。若第五条只要求继续寻找共同原因，反例并不否定这项研究方法。

[研读笔记](studies/hume-common-quality.md) · [contrastIff / classifiesIff / sameKind / pairwiseMarks / noSharedMark / noVisibleContrast / swapTests / cardCounterexample / inspectCore / individualIffUnique / twoContacts](LeanPhi/Hume/CommonQuality.lean)

<a id="hume-identity"></a>

### 《人性论·第一卷·人格同一性》

`hume-identity` · 核心 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，第一卷（1739），按网站段落编号](<https://davidhume.org/texts/t/1/4/6#20>) · T 1.4.6.18–21，SBN 260–262，记忆、相似与因果联系。对读 T App.20–21

**待核原文推断（节述）**

- P1　第 18 段说记忆唤起相似意象，促进知觉之间的过渡。第 19 段把心灵描述为有因果联系的知觉系统。
- P2　第 20 段说我们靠记忆获得因果观念，也承认有些完全忘却的日子属于自己的过去。
- C　可以把同一条因果链及人格同一性延伸到记忆以外。在考察因果关系时，记忆主要帮助发现同一性。

**从记忆使人获得因果观念，能否推出人格同一性可以延伸到已完全遗忘的经历？**

某人记得童年和昨天，忘记中间的一日。区分形成因果观念需要记忆、认出这一条因果链需要记忆、链中每一环都必须记得。再查为何能把遗忘的那一天接入同一条链。

关键词　人格同一性、知觉、记忆、因果链

**可推出**　若已把遗忘的一日纳入同一知觉系统，逐项记得就不是归属的必要条件。两段历史可以有相同的记忆而中间经历不同。仅凭因果观念不能认定某一件往事。

[研读笔记](studies/hume-identity.md) · [followChain / beyondRecall / preserves / eachHistory / noCommonMiddle / facultyContrast](LeanPhi/Hume/Memory.lean)

<a id="hume-motivation"></a>

### 《人性论·第二卷·意志的动机》

`hume-motivation` · 核心 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，第二卷（1739），按网站段落编号](<https://davidhume.org/texts/t/2/3/3#3>) · T 2.3.3.1–4，SBN 413–415，意志的动机与直接对抗。连读第 5–7 段

**待核原文推断（节述）**

- P1　第 2 段将推理分为论证与经验推理，并断言抽象论证对行动的影响只经由对因果的判断。
- P2　第 3 段说经验推理发现因果联系。若对象本身都不引起关切，发现联系也不会产生冲动。
- P3　第 4 段说直接对抗激情需要反向冲动，这个冲动若单独作用也能发动意志。
- C　理性单独不能发动意志，因而也不能以自己的反向冲动直接对抗激情。

**人若不在乎手段与结果，知道两者的因果关系也不促使他行动。由此能否推出理性永远不能单独激发行动？**

两人都知道按下按钮能点亮灯。甲想读书，乙对亮暗和按键均无偏好。先问手段知识是否足够，再查休谟对抽象推理和因果推理的划分能否覆盖所有可能的动机。

关键词　理性、激情、动机、手段

**可推出**　在明说的两分和因果判断限制下，两种推理都不能在毫无关切时发动行动。纠正错误的手段判断可以使人停手，无须产生相反欲求。关于理性职权的规范判断另见事实与应当单元。

[研读笔记](studies/hume-motivation.md) · [noIndependentStart / deletion / noDirectOpposition / lamp / correction / twoRoutes](LeanPhi/Hume/Motivation.lean)

<a id="hume-duty-circle"></a>

### 《人性论·第三卷·道德辨别能力与循环指控》

`hume-duty-circle` · 核心 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，第三卷（1740），按网站段落编号](<https://davidhume.org/texts/t/3/1/1#25>) · T 3.1.1.25，SBN 467–468，连读第 21–24、26–27 段

**待核原文推断（节述）**

- P1　对方用辨别能力的有无，解释相同行为关系何以在不同主体身上得到不同判定。
- P2　休谟指出，理性要认出某项过错，该过错必须先已存在。
- C　休谟断定上述答辩显然构成循环论证。

**将责任归于有辨别能力的主体，是否已经把待证的过错当成前提？**

将一般能力、义务适用和实际辨认分开。检查确立能力是否用到这项义务。再让步承认相同关系足以决定同一义务，区分前提冲突与循环。

关键词　道德、理性、义务、能力、循环论证

**不能推出**　一般辨别能力可先于义务适用，义务适用又先于实际辨认，全程无环。若认定能力本身已预设这项义务，才会出现返回路径。强关系论与答辩冲突也不能单独证成循环。

[研读笔记](studies/hume-duty-circle.md) · [ranked / generalReply / circleIff / capacityCounterexample / scopeConflict](LeanPhi/Hume/Circles.lean)

<a id="hume-ought"></a>

### 《人性论·第三卷·道德区分》

`hume-ought` · 核心 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，第三卷（1740），按网站段落编号](<https://davidhume.org/texts/t/3/1/1#27>) · T 3.1.1.26–27，SBN 468–470，从事实到应当。循第 8 段注 67 对读 T 2.3.3.4

**待核原文推断（节述）**

- P1　第 27 段指出所见道德体系往往由事实叙述转入应当判断，没有交代新的关系如何得出。
- P2　休谟要求解释这一过渡，并说明如何从完全不同的关系推出它。
- C　段末说注意这一点将使人看出，善恶之分并非只奠基于对象关系，也不由理性察知。

**从一些道德体系没有解释由“是”到“应当”的过渡，能否进一步推出善恶之分不能由理性察知？**

区分休谟要求别人给出理由和他在段末作出的判断。用研究者的还书例固定“甲说过明天会还书”及其语境，改变义务的真假。另查“此话构成承诺”和“承诺应履行”各起什么作用，回查前文是否另有依据。

关键词　事实、应当、规范前提、承诺

**不能推出**　单凭省略理由不能排除另有比较标准，前文另有论证。沿注 67 回查第二卷，若“应当”限定正当职权，从理性实际只能辅助到理性只应辅助，少了职权受能力限制的依据。只计这一有条件的缺口。

[研读笔记](studies/hume-ought.md) · [withBoth / deleteEither / matchIff / bareFacts / balanceFits / byCancellation / unspokenStandard / localCounterexample / earlierFork / officeIff / officeCounterexample](LeanPhi/Hume/Ought.lean)

<a id="hume-induction"></a>

### 《人类理解研究》

`hume-induction` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1777 年版](<https://davidhume.org/texts/e/4#19>) · E 4.18–20，SBN 35–36，第四节第二部分的循环指控。连读第 16、17、21 段

**待核原文推断（节述）**

- P1　有关存在的论证以因果关系为根据。
- P2　对因果关系的知识来自经验。
- P3　所有经验结论都以未来将符合过去为预设。
- C　若再用这类论证证明同一个预设，就会循环。

**有限次一致的经验能否演绎地确定下一次结果？若用以往的成功为这种预期辩护，又用了什么前提？**

两条记录在前百次试验中完全相同，第一百零一次结果不同。逐一标出排除其中一条记录所需的假设。

关键词　归纳、经验、齐一性、循环论证

**可推出**　接受所有经验推断都预设同一条齐一性原则时，用这种推断证明该原则会循环。固定该原则只预测下一个事例，并不构成这个回路。

[研读笔记](studies/hume-induction.md) · [empiricalReturn / inductionLoop / forecastOnly / finitePast](LeanPhi/Hume/Circles.lean)

<a id="hume-repetition"></a>

### 《人类理解研究·一次与一百次》

`hume-repetition` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1777 年版](<https://davidhume.org/texts/e/4#20>) · E 4.20，SBN 36，一次和一百次相同观察。连读 E 4.19、4.21 和 6.2–3

**待核原文推断（节述）**

- P1　从看起来相似的原因预期相似的效果。
- P2　休谟要求比较一次观察和与它没有区别的一百次观察。
- C　如果这种结论由理性形成，初见一次就应和长期经验之后一样完善。

**如果同一条推理规则始终有效，一次与一百次同样的观察就必须带来同样的把握吗？**

固定预测对象、备选情形与推理规则。分别比较重复读取同一记录和得到新的同值记录，检查对未来的把握能否不同。

关键词　归纳、经验、证据、概率、重复观察

**不能推出**　若“完善”指对同一预测的把握，同一计数规则在一次与一百次同值观察后可以给出不同支持度。重读同一条记录则没有这个效果。模型预先给定抽签机制，没有证明自然齐一性。

[研读笔记](studies/hume-repetition.md) · [allTickets / remaining / reread / copyOnly / readingCounts / equalIff / oneVsHundred](LeanPhi/Hume/Repetition.lean)

<a id="hume-justice"></a>

### 《道德原则研究》

`hume-justice` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1777 年版，按网站段落编号](<https://davidhume.org/texts/m/3#3>) · M 3.1–5，SBN 183–184，普遍丰裕与正义。对读 M 3.6、3.12、附录三第 7–8 段

**待核原文推断（节述）**

- P1　每个人都不费力地取得所欲的外物，别人取走某物也能立即得到等值替代品。
- P2　在这样的条件下，防止取物损失无需划分私人财产。
- C　休谟由此称正义全无用处，不能在德目中占一席之地。

**从一切外物都充分丰裕时无需划分财产，能否推出正义在这种社会里毫无用途？**

先保留一切外物都能随取随有、替代物等值的设定，检查正义的所有用途是否已被排除。再只改变村庄水源的稀缺程度，比较私有份额的用途。区分单一资源与全部外物。

关键词　正义、效用、财产、稀缺

**不能推出**　外物完全可替代，两人仍可能需要可靠的约定才会合奏。守诺也是休谟列出的正义内容。若把丰裕扩大到保证他人合作，或只讨论财物划分，这个反例不适用。

[研读笔记](studies/hume-justice.md) · [replacement / incentives / plan / redundantIff / partitionNeutral / abundanceCounterexample / restricted](LeanPhi/Hume/Justice.lean)

<a id="hume-dialogues"></a>

### 《自然宗教对话录》

`hume-dialogues` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1779 年初版，按网站段落编号](<https://davidhume.org/texts/d/2#5>) · D 2.5、2.17–18，KS 143、147，对读第 7–9、14–16、21–24 段

**待核原文推断（节述）**

- P1　克里安西斯认为，自然与人工机器在手段配合目的这一点十分相似。
- P2　他援用从相似结果推相似原因的经验类比，斐洛追问局部经验能否移用于世界整体。
- C　克里安西斯推断，自然的成因在某些方面类似人的设计心智。

**克里安西斯从自然与机器都表现出手段和目的的配合，能在多大程度上推出自然的成因类似人的设计心智？**

让人工装置与自发形成的系统具有相同的功能配合。分开类比提供多少支持和能否排除其他成因。对读斐洛关于环境差异的质疑，分别标明两位说话者的主张。

关键词　类比、设计、经验、推理强度

**不能推出**　保持人工制品经验不变，世界中同一种功能配合对类人原因的支持可以升高、持平或下降。若接受证据方向可跨域保留，方向才确定。检验的是克里安西斯的类推，未计为休谟本人的缺口。

[研读笔记](studies/hume-dialogues.md) · [direction / threeExtensions / notCertain / notForced / transport / weakerThanMatching](LeanPhi/Hume/Analogy.lean)

<a id="hume-preservation"></a>

### 《宗教的自然史·信仰的保存》

`hume-preservation` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1777 年本，按网站段落编号](<https://davidhume.org/texts/n/1#7>) · N 1.7–8，Bea 36 起，连读第 5–6 段，参看 N 8.1–2

**待核原文推断（节述）**

- P1　假定最初人们因考察自然秩序而信奉一位至上者，同一论据明白到足以使大众信服。
- P2　创立并证明学说比支持和保留它更难。
- C　在这个起源假设下，人们绝不可能放弃这种信仰而转向多神信仰。

**一条理由容易理解、保存旧说比创立它容易，足以排除原先信服的人后来放弃它吗？**

比较同一论据反复受到注意和后来不再受到注意的情形。单独查第 8 段是否已断言结果。

关键词　保存、理由、注意、模态

**不能推出**　同样的论据足以保留信仰，不能由此排除人们后来改信。第 8 段明确另给浅显论据保证保存的断言，接受它和深奥论据不能普及的分支，条件推理成立。

[研读笔记](studies/hume-preservation.md) · [canKeep / lapse / easeInsufficient / dilemma / sustained](LeanPhi/Hume/Preservation.lean)

<a id="hume-mixture"></a>

### 《论激情·希望与恐惧的组成》

`hume-mixture` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1777 年本，按网站段落编号](<https://davidhume.org/texts/p/1#12>) · P 1.8–12、1.21–24，Bea 3–6，尤其第 12 段的棱镜类比

**待核原文推断（节述）**

- P1　对同一事件，想象在正反两面间摆动，分别激起瞬间的喜与悲。
- P2　增减不利机会时，恐惧和希望的表现随之改变，两端分别趋向纯悲与纯喜。
- C　第 12 段将这种变化作为希望与恐惧由喜悲混合而成的证据，第 23 段明确主张二者同时在场。

**改变不利机会时，感受从快乐经希望和恐惧转入悲伤，这能单独证明喜悲在同一时刻共存吗？**

让同时混合与先后出现的两种过程产生同样的报告，另查第 10 段的余振说明和第 23 段的共存主张。

关键词　情感、混合、观察、类比

**读者追问**　两种过程可以有相同的喜悲合计，一种交替，另一种共存。把观察限为合计是读者所加，第 10 段还诉诸情感消退较慢，本项不计入发现。

[研读笔记](studies/hume-mixture.md) · [sameReports / apart / indistinguishable / persistence](LeanPhi/Hume/Mixture.lean)

<a id="hume-beforebirth"></a>

### 《论灵魂不朽·生前与死后的切身关系》

`hume-beforebirth` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，苏格兰国家图书馆藏《四篇论文》校样，按网站段落编号](<https://davidhume.org/texts/is#6>) · IS 6，Mil 592，连读第 4–7 段

**待核原文推断（节述）**

- P1　按自然常程，不假定新的外力干预，休谟主张不灭者也不生成，因而不朽的灵魂在出生前已经存在。
- P2　假定先前的存在状态与我们毫无关系。
- C　后来的存在状态也与我们毫无关系。

**即使承认不朽的灵魂先于出生就存在，生前状态与我无涉能推出死后也与我无涉吗？**

保持同一承载者，不改变自然规律，只改变相邻阶段的记忆传递。区分存在与关切。

关键词　不朽、同一、关切、时间

**不能推出**　同一灵魂可以始终存在，心理痕迹只在出生时中断。按心理延续理解关切，生前无涉不能排除死后有涉。

[研读笔记](studies/hume-beforebirth.md) · [asymmetricTrace / existenceInsufficient / matchedResets / bothDisconnected](LeanPhi/Hume/Concern.lean)

<a id="hume-chiefs"></a>

### 《英国史·不列颠部族与首领的权力》

`hume-chiefs` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1778 年本，按网站段落编号](<https://davidhume.org/texts/h/1#3>) · H 1.3，连读第 1–5 段，旁参 H App.1 开头

**待核原文推断（节述）**

- P1　不列颠人分成小部族，尚武，财产只有武器和牲畜。
- P2　休谟把结论限在他们已经爱好自由之后，同段还写到各邦内部有派系。
- C　在这些条件下，王公或首领不可能在他们之上建立专制权力。

**小部族尚武、财产只有武器和牲畜且喜爱自由，能排除首领建立专制权力的可能吗？**

保持总兵力、财产和自由偏好不变，检验派系能否联合反抗对结论的影响。

关键词　专制、自由、派系、协调

**不能推出**　两派各自持械、愿意反抗，总力也超过卫队。若不能同时出动，首领仍可逐一压服。此例只检验用武力反复迫使各派服从的能力。

[研读笔记](studies/hume-chiefs.md) · [separated / armsInsufficient / united](LeanPhi/Hume/Chiefs.lean)

<a id="hume-exceptions"></a>

### 《宗教的自然史·无宗教民族与无一例外》

`hume-exceptions` · 延伸 · **待独立复核**

休谟 · [Hume Texts Online 英文校订本，1777 年本，按网站段落编号](<https://davidhume.org/texts/n/0#1>) · N 0.1、1.4，Bea 33–34，对读导言与第一节

**待核原文推断（节述）**

- P1　若旅行者和历史学家的记述可信，就有民族没有任何宗教情感。
- P2　第一节把无一例外的断言用于休谟在美洲、非洲和亚洲点名的一类部族。
- C　两处话是否矛盾是读者的交叉检验。休谟在导言实际要排除的是宗教观念源于遍及所有民族的原初本能。

**导言有条件地接受无宗教民族的报道，第一节说偶像崇拜无一例外。这两句话是否已经冲突？**

接受报道仍分别测试两种论域。要求给出一个既属于断言范围又没有宗教情感的见证，再判两句冲突。

关键词　矛盾、论域、量词、见证

**读者追问**　报道即便可信，无宗教民族也可能在第一节断言的范围外。一个范围内的无宗教见证才足以给出冲突。这是交叉检验，不计为作者的矛盾。

[研读笔记](studies/hume-exceptions.md) · [compatible / outside / overlapConflict / excludesPrimary](LeanPhi/Hume/Exceptions.lean)

<a id="hume-abstract-custom"></a>

### 《人性论摘要·习惯的唯一性》

`hume-abstract-custom` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文校订本，1740 年本，按网站段落编号](<https://davidhume.org/texts/a#15>) · A 11–16，SBN 650–652，亚当与台球

**排除演绎和以过去为根据的证明，能排除习惯以外的全部预期来源吗？**

列出实际被排除的机制，检查第 15 段的唯一性。

关键词　习惯、归纳、排他

<a id="hume-letter-cause"></a>

### 《一位绅士给爱丁堡友人的信·驳第二项指控》

`hume-letter-cause` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文校订本，1745 年本，按网站段落编号](<https://davidhume.org/texts/l#26>) · L 26–29，Nor 426–427

**否认因果原则的某种证明等于否认原则本身吗？这一推断出自谁？**

分开指控与答辩，比较相信原则但不承认其可直观把握的情形。

关键词　因果、证明、归属

<a id="hume-appendix-unity"></a>

### 《人性论·附录中的知觉联系》

`hume-appendix-unity` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文校订本，1740 年本，按网站段落编号](<https://davidhume.org/texts/t/app#21>) · T App.20–21，SBN 635–636

**知觉各自独立和心灵从未察觉实在联系能同时成立吗？休谟还要求解释什么？**

区分两命题相矛盾与两命题不足以说明统一性。

关键词　同一、知觉、矛盾

<a id="hume-taste-judge"></a>

### 《论趣味的标准·评判者的资格》

`hume-taste-judge` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文校订本，1777 年本，按网站段落编号](<https://davidhume.org/texts/empl1/st#23>) · ST 23–25，Mil 241–242

**识别合格批评家是否必须先接受由他们裁定的标准？**

逐条回查资格的独立依据。只有出现回到原结论的依赖链才报循环。

关键词　趣味、标准、循环

<a id="hume-contract-exit"></a>

### 《论原始契约·离开的自由》

`hume-contract-exit` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文校订本，1777 年本，按网站段落编号](<https://davidhume.org/texts/empl2/oc#24>) · OC 23–25，Mil 475 附近

**穷工匠留在本国何时才表示默许？休谟在为谁的推断举反例？**

比较有合法离境权和确有条件移居的两位工匠，注明对手立场。

关键词　同意、自由、反例

<a id="hume-trade-balance"></a>

### 《论贸易平衡·一夜间改变货币量》

`hume-trade-balance` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文校订本，1777 年本，按网站段落编号](<https://davidhume.org/texts/empl2/bt#9>) · BT 9–11，Mil 311–312

**一次剧烈偏差将被纠正，能推出同一机制会预防逐渐累积的偏差吗？**

构造只在偏差越过门槛后才有反应的贸易流，核对第 11 段的限制语。

关键词　贸易、货币、反事实

<a id="hume-religion-return"></a>

### 《宗教的自然史·信仰的往复》

`hume-religion-return` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文校订本，1777 年本，按网站段落编号](<https://davidhume.org/texts/n/8#1>) · N 8.1–2，Bea 58 起，对读 N 1.7–8

**从一神信仰回到偶像崇拜的倾向，与第一节的排除判断讨论同一类信仰吗？**

检查从赞颂升格和从自然结构推论两种起源是否重合。

关键词　宗教、论域、矛盾

<a id="hume-dialogues-remote"></a>

### 《自然宗教对话录·遥远的类比》

`hume-dialogues-remote` · 延伸 · **待校读**

休谟 · [Hume Texts Online 英文校订本，1779 年初版，按网站段落编号](<https://davidhume.org/texts/d/12#33>) · D 12.32–34，KS 226–228

**斐洛附条件承认的相似性足够支持克里安西斯在第二部分的具体推断吗？**

保存说话者与条件句，分别检验相似、设计者属性与实际推论。

关键词　类比、宗教、条件

<a id="madhyamaka"></a>

## 佛教中观学派

先分清论敌的主张、答者的反诘和注释的解释，再检查所破的是自性、独立性，还是日常说法本身。

[书目数据](catalog/madhyamaka.json) · [回到总览](#哲学原典研究总览)

形式化难度 ★★★★★ · 研究潜力 ★★★★★

<a id="madhyamaka-conditions"></a>

### 《中论·观因缘品》

`madhyamaka-conditions` · 核心 · **待校读**

龙树造、青目释 · [维基文库鸠摩罗什汉译，分读偈颂与释文](<https://zh.wikisource.org/wiki/中論_%28佛教%29/卷第一>) · 卷一第一品，开篇赞佛二偈之后，四种生法的否定及释文

**排除自生、他生、共生、无因生，是否也排除了随条件而说的生起？**

设一粒种子须遇水与适温才发芽，芽无独立自性。先让四分法涵盖所有变化，再限定为主张有自性的生起，比较两次划分。

关键词　自生、他生、共生、无因生、自性

<a id="madhyamaka-motion"></a>

### ZL02 《中论·观去来品》

`madhyamaka-motion` · 核心 · **待独立复核**

龙树造、青目释 · [鸠摩罗什汉译，维基文库转录，核对 SAT《大正藏》第 30 册第 1564 号](<https://zh.wikisource.org/wiki/中論_%28佛教%29/卷第一>) · 卷一〈观去来品第二〉第 5、6 偈及青目释，T30.1564.4a13–22。参读第 2–4 偈

**待核原文推断（节述）**

- P1　问者以动作可见为由，主张去时有去。答者认为离去法便无从得到去时。
- P2　答者分别列出据以称作去时的去和在去时中的去，称为二种去。
- P3　答者说，离开行者便不能有去法。
- C　答者以二去法推出二去者，借此反驳问者。

**先用行走来界定“去时”，再说去时有行走，是否需要两次行走？即使有两次，又凭什么说有两位行者？**

先让同一次过桥既界定时段又发生在其中。再承认有两个不同动作，只更换第二个动作的行者。回查释文是否已经明说一人不得有二去。

关键词　去时、去法、事件同一、时间

**不能推出**　限于按动作和行者数目读第 5、6 偈。一次过桥可以既划出时段又发生在其中。即使动作有二，各有一位行者，也可以都是甲。若释文已排除一人在同一去时有二去，第二步有了额外依据。

[研读笔记](studies/madhyamaka-motion.md) · [witnesses / oneMoveCounterexample / pairData / pairIff / sharedWalkerCounterexample / splitMoves / splitWalkers / distinctExample](LeanPhi/Madhyamaka/Motion.lean)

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

形式化难度 ★★★★★ · 研究潜力 ★★★★★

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

形式化难度 ★★★★★ · 研究潜力 ★★★★★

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

形式化难度 ★★★★★ · 研究潜力 ★★★★★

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

请修改[书目](catalog)、[分区](research/sections.json)或[对读路线](research/routes.json)，再运行 `python scripts/phi.py build` 更新本页。
