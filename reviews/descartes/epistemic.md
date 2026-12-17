# 两种“辨不出”有何证明力？《沉思集》D01A 与 D06B 审读

**计数建议**　按可定位的论证缺口、机验反例、未经证明的隐含前提的顺序，底稿两项各列 1 / 1 / 1。建议各撤下 1 / 1 / 1，合计 −2 / −2 / −2。保留两组形式结果并注明条件。这里调整的是归给作者的证据，两个模型仍然可以检验各自的读法。本报告本身未改登记。

| 题目 | 原文有把握支持的判断 | 不宜据旧模型断言的事 |
| --- | --- | --- |
| [D01A](../../LIBRARY.md#descartes-waking-signs) | 凭眼前的分明感，还不足以消除梦疑。 | 笛卡尔自称已证明凭原有的根据，哪怕只想确认一次清醒，也绝无可靠标志。 |
| [D06B](../../LIBRARY.md#descartes-parts) | 若按身体的广延划分，认定心无广延即可排除这种分法。同一性质一有一无即可判异。 | 作者只给了行动主体同一的前提，且必须承认一种无从辨识的内部划分。 |

**审读路径**　2026-12-17，底稿 `9f973c4`。先读项目说明和指南（指南举 D01A 的问题为例），用 `next --first-read` 取得两项定位。先读[《提要》§§1–2](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Synopsis_Sex_Sequentium_Meditationum>)、正文和答辩，写下独立初判，再打开完整任务、旧笔记、登记和 Lean 源码，补核法译及《激情》。段号依拉丁维基文库，页码依 [Adam 与 Tannery 编第七卷，巴黎，1904](<https://fr.wikisource.org/wiki/Livre%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu>)，下称 AT VII。答辩的转录有识别错误，采用短引和节译。此为未参与底稿撰写的 AI 所作独立审读，核查文本和定理所说的内容，未另行重放内核，不能代替人类同行评审或学术签署。

## D01A　相似的梦足以让人怀疑什么？

### 沉思者的推理

[《第一沉思》§§2–6](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_I>)，尤其 [AT VII 19，7–23 行](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/49>)。

- **P1**　§2 的准则是有理由怀疑即可暂缓同意。§§3–4 承认远处或细小事物有时骗我，沉思者随即为近处的经验辩护，譬如自己就在炉边，手上还拿着纸。
- **P2**　§5 的沉思者回想，躺在床上时也屡次确信自己穿衣坐在炉边。如今看纸、动头、伸手如此分明，睡着岂能如此？他随即反问，自己不也曾被 *similibus … cogitationibus*（相似的想法）骗过吗？
- **I1**　若用“这一次我明明是清醒的”回答梦疑，过去的受骗经验正好使这种回答失去说服力。这里的相似涉及**自以为能辨醒**，不只涉及炉边景物。
- **C**　§5 末确有 *nunquam certis indiciis*（从来不能凭确切标志）这一强说法。§6 实际采取的步骤是姑且假定做梦。按 P1，走到这一步只须眼下仍有可疑之处。

**答辩改变了归因。** 在[第三组第 1 条，AT VII 171](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/201>)，霍布斯认可怀疑理由，笛卡尔却说自己仅把它们当作 *verisimiles*（看来可信）提出，[续页 172](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/202>)还说明后面的沉思将回应这些理由。《提要》§1 也限定为尚无别的知识基础之时。应当保留 §5 的全称语气，同时交代这一阶段的任务。不能仅据 *nunquam* 把一次有意引向怀疑的反省写成作者对全称命题的严格证明。

### 旧表检验了哪一种“从来”？

[旧笔记](../../studies/descartes-waking-signs.md)与 [WakingSigns.lean](../../LeanPhi/Descartes/WakingSigns.lean) 用两个数字记录是否觉得自己在炉边看纸、是否觉得自己正有意伸手。旧日清醒与炉边梦同为 `10`。任何只读这两位的规则都不能每次把醒梦分对（`onePair`）。伸手梦为 `01`，今日清醒为 `11`。只在 `11` 时答“醒”，其余保留判断，就能答对这一次且不误认表内任何梦（`pastCounterexample`）。若把伸手梦改为 `11`，这项保证随即消失（`switchTest`）。

判断这张表适用到哪里，要核对三个问题。

1. §5 的 *eadem omnia*（同样这一切）紧接上段疯者的例子，[法译](<https://fr.wikisource.org/wiki/M%C3%A9ditations_m%C3%A9taphysiques/M%C3%A9ditation_premi%C3%A8re>)明确把这里的比较对象写成那些人醒着时的体验。它没有清楚承诺每一次清醒的全部证据都能合入同一梦。[《第六沉思》§7，AT VII 77](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>)回顾醒时自以为感觉到的东西也可能在梦里仿佛感觉到。若复合体验本身亦在量词范围，不能事先拆成两项就算已满足该前提。
2. 原文给的是相似，整组相同是模型让步。两位穷尽可用证据、没有另一个 `11` 梦，均属模型设定。在固定的候选范围内，若能判定醒睡以及某组记录是否有梦重现，`noSignIff` 证明“每次均无单向可靠标志”等价于“每次的整组记录均有梦复制”。这是对所选强读法的精确刻画。
3. [`Supported`](../../LeanPhi/Descartes/Dream.lean) 只要求存在一条在表中可靠的规则。即使规则碰巧完全可靠，正在看纸的人也未必有根据排除另一个梦。**从表中有规则到主体确知规则充分，仍差一步。**

### 第六篇的答复

[第六篇 §24，AT VII 89–90](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>)先问经历的来处、时地以及能否无间断地接上其余生平，随后才问所见是否真实，后一问还调集感官、记忆和知性，诉诸神不欺骗。一个突然出现又消失的人影，醒时也可能碰见。缺少接续并不直接推出睡着。

[霍布斯末问，AT VII 195](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/225>)追问能否梦见自己把往事都接上了。[笛卡尔答，196，5–14 行](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/226>)承认可以梦见接续，否认真的接上，并说醒后易于认错。他还允许无神论者凭记忆推出自己醒着，但要知道标志足以确保无误，须知道创造者不欺骗。[法译第 16 条](<https://fr.wikisource.org/wiki/M%C3%A9ditations_M%C3%A9taphysiques/Troisi%C3%A8mes_objections%2C_faites_par_M._Hobbes%2C_et_r%C3%A9ponses>)保留了这两层区别。

试让醒者和梦者都报告“刚才读过前一页”。只有醒者真能接到既往生活。凭报告无法区分两人，凭已识别的真实接续则可以。这与 [D06A 的对照](../../LeanPhi/Descartes/Continuity.lean)一致。醒后能发现错觉，怎样保证眼下认准了真接续？这仍可追问。第一篇的怀疑无需预先回答它。

**新检验的范围。** [DreamReply.lean](../../LeanPhi/Descartes/DreamReply.lean) 中，`suspend` 给定一个尚未排除的梦，否定现有候选全都清醒。`withContinuity` 要求每个候选都真接续且真接续足以判醒。`apparentOverlap` 展示报告相同的醒、梦实例。`warrantContrast` 另将接续事件固定为 `true`，在情境 `w` 中恰有事件 `e = w` 清醒。实际情境 `true` 中标志可靠，若尚未排除 `false`，可靠性便未获确知。后者故意设想梦也真接续，与作者的排除条件不相容，只能检验知道规则充分所需的证据。缩小备选范围本身没有说明主体如何做到这一步。

**发表建议**　保留“逐项可梦不能单独推出整组可梦”。把“从无一次有可靠规则”的检验列作读者追问，连同相应的条件和反模型撤出作者缺口统计。

## D06B　“一个整全者”排除了什么？

### 两条推理须分别审查

[《第六沉思》§§18–20](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Meditatio_VI>)，从 [AT VII 85 末](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/115>)至 [86，1–15 行](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/116>)。上文问水肿患者为何仍会口渴，下段转入脑与感觉。§19 在两者之间再论心身有别，明说即使自己尚未从别处得知，单凭这一差异也足以判别心与身。

本段先断言心 *plane indivisibilis*（全然不可分），再给理由。

- **P1**　当笛卡尔仅就自己是思维之物来反省时，他既说分辨不出部分，又说 *rem plane unam & integram me esse intelligo*（我理解自己是全然一个整全之物）。
- **P2**　失去肢体不会使心灵也缺掉一块。意愿、感受、理解是同一颗心的活动，作者据此拒绝把各项能力分作心灵的各个部分。§10 已把想象和感觉的能力说成依存于主体的样态。
- **P3**　每个物体作为广延物都能在思想中分割，作者由此认定物体可分。
- **I1**　由 P1 所列的自我理解和 P2 的排除，是否足以认定心根本不可分？这是有争议的一步。
- **C**　若心确实不可分，身体在同一意义下可分，同一对象不能兼有相反属性，故心身有别。这一末步成立，尚未由此证明死后不朽。

### 原词、答辩和范围

**积极理解有多强？** [《提要》§2，AT VII 13](<https://la.wikisource.org/wiki/Meditationes_de_prima_philosophia_%28Adam_et_Tannery%29/Synopsis_Sex_Sequentium_Meditationum>)说我们只能把心灵理解为不可分的事物，又以无法设想 *mentis mediam partem*（半个心灵）说明。作者把这段称为对区别的进一步确认。§9 已给出“思维而无广延”的自我观念。若只问能否像物体一样依空间大小分半，接受无广延就能排除这种二分，不需要先假定心身有别。若要求 §19 单独证明一切意义的不可分，须另说明为何积极的整全认识有这个范围。把结论放回 P1 会消掉待查的一步。

法译在这里有异文。[AT IX-1，第 68 页](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_IX.djvu/94>)说“我把自己理解为单一而整全的东西”。[Cousin 1824 年本](<https://fr.wikisource.org/wiki/M%C3%A9ditations_m%C3%A9taphysiques/M%C3%A9ditation_sixi%C3%A8me>)此处另有 *fort clairement*（十分清楚地）。不能借这一措辞断定 AT VII 86 已明说对绝对单纯性有清楚分明的认识。

**答辩排除了哪些推法？** [第四组答辩，AT VII 220](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/250>)至 [221](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/251>)分开“把握一个完整事物”与“穷尽它的一切性质”。[第 227 页](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/257>)借三角形说明，没有想到一项性质与明白它可被否定有别。这是针对先前分离论证的回应，不能据此断言他要求反省穷尽所有属性。

[伽森狄，第五组反驳，AT VII 344](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/374>)至 [345](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/375>)问，若手臂与脚同时痛，接收两处痛的心是否也须有不同部分？[答辩 389](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/419>)至 [390](<https://fr.wikisource.org/wiki/Page%3ADescartes_-_%C5%92uvres%2C_%C3%A9d._Adam_et_Tannery%2C_VII.djvu/420>)指出，心与身体结合不使心在体内铺展。若认识对象的大小就要自有同样大小，理解地球的心岂不要大过地球？这可以挡住从对象有部分推到心也须照样分区的推断。它没有逐一排除其他内部构成。

[《论灵魂的激情》第一部 §§30、47，1649 年本](<https://fr.wikisource.org/wiki/Les_Passions_de_l%E2%80%99%C3%A2me/%C3%A9dition_de_1649/Premi%C3%A8re_partie>)可校验两种用法。§30 把不能设想灵魂的二分之一或三分之一同物质的维度并谈，同时称身体按器官相互依赖也在某种意义上不可分。§47 又明确否认心中各部分之别，所争的是感觉和理性是否分属两部分。晚书能说明用词范围，不能倒填为早文的一条证明。

### 反模型是否保住了这段话？

[旧笔记](../../studies/descartes-parts.md)所引 [Parts.lean](../../LeanPhi/Descartes/Parts.lean) 的 `hiddenCut` 固定三项活动的承担者，反省可辨的划分一项也没有，按肢体或机能划分也均失败。只让第三种划分 `other` 在甲表可行，在乙表不可行。

- 若“整全”只说三种活动同属一个主体，甲表确实反驳了从这些资料推出毫无划分的尝试。给定无一可辨，`detectsIff` 证明“若可分，至少能辨一种分法”与不可分等强。这项条件能诊断弱读法，不能充当独立证据。
- 若 `other` 指空间分割，就与无广延冲突。若指非空间构成，表内只给一个真值，没有说明此种构成怎样算作原文说的分割，或如何符合积极把握的整全性。若这种把握已经排除所有分割，甲表违反它。甲表是否符合原文对心灵的理解，**尚未判定**。
- `different` 与 `directTest` 使用同一对象属性时可以判异。[新检验 DivisionReply.lean](../../LeanPhi/Descartes/DivisionReply.lean) 的 `objectTest` 和 `distinctReferents` 写明同一对象换描述后仍须保持该性质。`descriptions` 表明，按一种描述可以想象划分，换一种描述却不能，两种描述仍可能指向同一对象。这样就能看出只比较两份认识报告的限度。`noSpatialHalf` 明列分半须有广延的条件。`nonspatialQuestion` 仅把空间分割与任意构成区分开，未给出笛卡尔承认的非空间心灵部件。

**发表建议**　保留同一可分义下的判异与弱读法的反例。对 §19 能否独立排除所有内部构成，保留“尚未判定”。后续应先问“半个心灵”指像物体那样的一半，还是也穷尽了可能的实体划分。这关系到原文是否容许甲表中的情境。现有证据还不足以把它记作作者漏掉的可能。
