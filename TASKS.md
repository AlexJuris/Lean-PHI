# 选一道题

> **哲学家声称能够从这些前提推出这个结论，他真的推出来了吗？**

优先选能在原文中圈出推理起点和终点的问题。按[五步顺序](research/README.md#研究顺序)先检验原前提，找出首个失效步骤或如实记录成立、未判定。下表保留旧检验与延伸问题。遇到要求削弱假设或改造模型的旧题，先报告撤去解释者所补条件后的结果，再将修补写进独立小节。

[全部体系与选读单元](LIBRARY.md) · [AI 任务队列与登记](research/README.md) · [按主题对读](LIBRARY.md#routes)

**[近五十年的分析哲学论文](research/analytic50/README.md)**　以 Lean 形式化原推理，检验并定位逻辑错误。只用原文依据，不补前提，不做修复。[Nencha 第 5 节](studies/analytic-nencha-criteria.md)的字面小结有反例，[第 3 节](studies/analytic-nencha.md)的分类成立。

[亚里士多德研究内容与进度](research/aristotle.md)汇总“亚里士多德”和“逍遥学派与希腊自然研究”两个目录中的本人署名条目，逐题列出段落、待检验的一步或已有判定。

休谟以[全集](research/hume-corpus.md)为目标。首轮 12 题已有 Lean 检验。[逐题研究内容](research/hume.md)列出后续选题、已有判定及复核状态。书信、散篇和异本见[补遗](research/hume-supplements.md)。从[《摘要》A 11–16](https://davidhume.org/texts/a#15)查起，排除几种证明，能否推出只有习惯让人预期未来？用 `python scripts/phi.py next --group hume --stage source` 取得当前待校读题。

笛卡尔先读[八项复查](research/descartes-reassessment.md)和[原典审查](research/descartes-corpus.md)。三份独立 AI 审读已列异议与修订。用 `python scripts/phi.py next --author 笛卡尔 --stage formal --first-read` 从原文开始。D03C 优先查公理 IV 的卓越包含能否推出对自身所缺完善的知觉，再对照[六篇逐段表](research/meditations.md)。

运行 `python scripts/phi.py next --stage source` 可取一条带版本、定位与检验情境的新题。用 `python scripts/phi.py next --recheck` 回查已有笔记中尚缺明确判定的原推断，用 `python scripts/phi.py next --stage formal` 复核已有证明。下面的链接包含本地成果，GitHub 上讨论的开闭状态单独维护。

| 编号 | 本地研究 | 可以继续检验 |
| --- | --- | --- |
| [K01](studies/kant-promise.md) | AA IV 422 中知道准则仍可能误认借款人的处境 | 403 提到的轻率相信并回敬，能独立推出承诺制度无法维持吗？ |
| [hume-preservation](studies/hume-preservation.md) | N 1.7 的保存能力不能保证以后仍据此信服 | 第 8 段的浅显与深奥是否穷尽所有传播方式？ |
| [hume-exceptions](studies/hume-exceptions.md) | N 0.1 与 1.4 可以同时为真，尚缺范围内的无宗教见证 | 原初本能普遍是否意味着处处都有实际信仰？ |
| [hume-mixture](studies/hume-mixture.md) | P 1.12 的合计读数可来自交替或共存，读者所加的测量限制另列 | 第 10 段如何保证上一次情感尚未消退？ |
| [hume-beforebirth](studies/hume-beforebirth.md) | IS 6 的同一灵魂可以只在出生时中断心理联系 | 若“关乎”指当下的利害，两个时间方向还对称吗？ |
| [hume-chiefs](studies/hume-chiefs.md) | H 1.3 中各派持械而不能合力时，首领仍能逐一压服 | 原文是否另有协调反抗的制度条件？ |
| [hume-identity](studies/hume-identity.md) | T 1.4.6.20 可以承认发生过遗忘的经历，记忆两端未确定中间的具体事件 | 附录第 20–21 段质疑的联系，能否与第 19 段的因果系统区分？ |
| [hume-motivation](studies/hume-motivation.md) | T 2.3.3.2–4 明列反向冲动条件。纠正手段判断可以让人停手 | 第 8 段以后，如何独立识别平静的欲求？ |
| [hume-ought](studies/hume-ought.md) | T 3.1.1.27 的观察不能独自排除比较标准。循注 67 回查理性的能力与职权 | T 2.3.3.4 的职分一词是否已经包含可履行的要求？ |
| [hume-justice](studies/hume-justice.md) | M 3.3 外物充分丰裕时，守诺仍可能有利于合奏 | 第 2 段的外在便利是否包括别人如约参与的保证？ |
| [hume-dialogues](studies/hume-dialogues.md) | D 2.5、2.17–18，固定工坊经验仍不能确定世界整体的类比支持方向 | 第十二部分斐洛最后承认的相似性有多强？ |
| [hume-duty-circle](studies/hume-duty-circle.md) | T 3.1.1.25 中，一般能力、义务适用和实际辨认可按无环次序成立 | 休谟所引答辩须先断定此事有错，才能确认主体具备辨别能力吗？ |
| [hume-induction](studies/hume-induction.md) | E 4.19 用已预设齐一性的经验论证证明同一原则，确实形成循环 | 仅预设局部稳定时，哪条依据会回到普遍齐一性？ |
| [hume-repetition](studies/hume-repetition.md) | E 4.20 中规则不变，同值的新证据仍可改变预测的把握 | 第 21 段是否把问题限于没有任何关于产生机制的知识？ |
| [hume-causation](studies/hume-causation.md) | T 1.3.14.33 的两次排中未排除有规律但初见者尚无预期 | T 2.3.1.4 的“观察”是否把心灵限定为经验充分者？ |
| [hume-common-quality](studies/hume-common-quality.md) | T 1.3.15.7 的同果同因不能保证已发现的共同点能说明结果 | 第 11 段的逐项实验要求是否说明第五条只是一项查找规则？ |
| [hume-dependence](studies/hume-dependence.md) | E 7.29 的正向反例在相同背景下仍成立。同类原因不可少也未排除同类替代 | “前一个对象”指一次发生、整个原因种类，还是完整条件组？ |
| [hume-impressions](studies/hume-impressions.md) | 缺色例限制了全称断言，休谟自己承认例外 | T 1.1.1.8 以何种依据排除共同来源？ |
| [M03](studies/mozi-feigong.md) | 严格递增只给出下界，确数还需每步至多增一 | “若以此说往”是否已包含逐人分开计罪的约定？ |
| [M04](studies/mozi-feiming-order.md) | 汤与文王两例同时成立，仍可有第三次义人在位而未治 | 赏罚段有没有给出适用于每次在位的充分条件？ |
| [M05](studies/mozi-jianai.md) | 《兼爱上》若每次行窃都起于不相爱，兼爱足以排除盗窃 | “皆”是总括每次乱事，还是所列的几类乱事？ |
| [M06](studies/mozi-jianai-hatred.md) | 从乱事必有不相爱，到交相恶必乱，仍须排除彼此厌恶却克制的情境 | 《兼爱上》是否把内心相恶本身就算作不慈不孝？ |
| [M07](studies/mozi-jianai-battle.md) | 《兼爱中》不惮进攻和实际进攻有别。即使进攻，若只攻城，仍未必野战 | “不惮”是否已经叙述出兵？“野战”在这里是否泛指攻国？ |
| [M08](studies/mozi-jianai-ease.md) | 《兼爱中》即使人人能做更难的事，且互助确有回报，行兼仍可能人人费力 | “何难”是在问是否费力、是否愿意，还是只问能不能做？[全部墨家待办](research/mozi.md) |
| [M09](studies/mozi-jianai-parents.md) | 《兼爱下》只救对方本人，也可能得到惠及自己双亲的回报 | “报”是否限定为双方双亲之间同类照料的回报？ |
| [M10](studies/mozi-daqu.md) | 《大取》断指存腕比失腕多保住东西，比未遇险仍少一指。两种判断相容 | 若两项损失互不包含，原文还有什么比较依据？ |
| [M11](studies/mozi-daqu-necessity.md) | 《大取》若同一次选择既取大利又取小害，后段两条通则对是否不得已给出相反判断 | “非”否定每一次还是否定一概如此？后段取大是否限于新得？ |
| [M12](studies/mozi-jing-shang.md) | 《经上》没有非白马不能保证有白马。已知没有反例且可判色时，有正例恰好要求圈中有马 | 空圈里能否说马尽白？否定整句时仍需有马吗？[独立校读单](research/mozi-review/M12.md) |
| [M13](studies/mozi-jing-xia.md) | 《经下》按活动比较，先伤后见足以排除三者必同。只凭“不必同”还不能指定哪两项不同 | “见之”看到的是伤情还是致伤经过？“同”比较活动还是所指？[独立校读单](research/mozi-review/M13.md) |
| [M01](studies/mozi-m01.md) | 否定的必要条件成立，查几匹是读者另问 | 相邻的爱人和乘马两例，能否交换两处肯定句的量词范围？ |
| [S01](studies/spinoza-s01.md) | 已有 H1′ 和区分模型 | 再限于 y 为实体，能否继续放宽条件？ |
| [S05](studies/spinoza-s05.md) | 整数链上已比较三种内容划分 | 改用两条互不相连的链，能否兼顾涉及的传递性与 I.3 的非空前件？ |
| [S07](studies/argument-audit.md) | I.25 正证明引的方向与该步所需方向不同 | I.25 附释借助 I.16 的说明是否给出独立证据？ |
| [S08](studies/spinoza-effect-gap.md) | 保留 Joint 的 I.1–35 仍有无结果者，对照 [S06](studies/spinoza-s06.md) 的加强模型 | I.16 证明中由定义推出的性质可否算作 I.36 的结果？ |
| [S09](studies/spinoza-idea-order.md) | II.7 明引给出前向对应，逆向有三对象反例 | 附释中同一物的两种表达能否独立排除额外依赖？ |
| [N01](studies/names-white-horse.md) | 《白马论》与《小取》共用两匹马 | 只允许成群牵马，能否判定外延相同？ |
| [A14](library/classical.md#peripatetic-generation) | 《论生成与消灭》I.4，待查铜改变形状和水气相互转化的区别 | 319b6–320a7 用什么独立依据认定同一可感主体没有留存？共同的透明性质能说明什么？ |
| [A13](studies/peripatetic-heavens.md) | 《论天》I.2，若同义同范围，火向上的运动会同时以向下和圆行为相反者 | 269a9–18 的条件是否只限实际运动？与 269a32–b2、270a1–3 的“违背本性”是否同义？ |
| [A12](studies/peripatetic-physics.md) | 《物理学》II.3，四类原因各有实例还不够。铜和造像技艺明指同一尊像 | 195a8–14 的领航者在场与缺席是否算同一个原因？ |
| [A11](studies/aristotle-ethics.md) | 《尼各马可伦理学》II.6，三类训练都选对，仍不能据此保证别的行家也选对 | 1106b5–7 描述行家的实际选择、通常表现，还是成功施艺的标准？对照 VI.5 有意出错的情形。 |
| [A10B](studies/aristotle-choice-taste.md) | 《形而上学》IV.4，避井、寻水、见人仍不保证实际判过某物甜 | 1008b18–23 的“必须”逐项要求两组判断，还是用甜味举例说明人至少有所区分？ |
| [A10](studies/aristotle-metaphysics.md) | 《形而上学》IV.3，若意见指人所持的状态，两项明文条件排除兼信 | 《解释篇》14 对相反意见的讨论能否支持这种读法？1005b26–31 对状态的排斥是否另有根据？ |
| [A09](studies/aristotle-refutations.md) | 《辨谬篇》5，作者已反驳由地湿断定下雨。两条前提均可为真且公认 | 第 2 章的前提要求和第 11 章对推理外观的要求是否限于同一种对话？ |
| [A08](studies/aristotle-topics.md) | 《论题篇》I.1，若有一条实际在用的浅表前提，分类和排除条件足以推出存在例外 | 100b26–101a1 的表象指公认程度还是可接受性？哪一条前提能独立显示这种情形？ |
| [A07](studies/aristotle-posterior.md) | 《后分析篇》I.13，行星例的两次推理都有效。交换中项无法提供起点或判定原因 | 原文对归纳或感知的说明具体覆盖哪个前提？ |
| [A06B](studies/aristotle-cause-extent.md) | II.17，若仅凭单向解释要求结果比原因更广，三对象反例成立 | 99a32 的“更广”是否兼指 A 与 B？99a37 以后另一类的互斥原因是否已给定？ |
| [A06](studies/aristotle-explanation-denial.md) | I.13，“无此因则无此果”需要反向的事实关系。解释规则仍待判定 | 墙例所用规则能否代入已经否定的项，并在解释关系中消去双重否定？ |
| [A05](studies/aristotle-wall.md) | 墙不呼吸的推断成立。排除严格原因要求不呼吸的动物在所查范围内 | 78b21–23 的全称范围与 II.16 树木落叶例的范围要求是否一致？ |
| [A04](studies/aristotle-virtue-aim.md) | 《尼各马可伦理学》II.6，两项程度比较没有限定德性的目标 | “更精确”是否已经限定同一种目标？查 1106b16 起的另一组理由 |
| [A03](studies/aristotle-prior.md) | 《前分析篇》I.2 的空类反例违反《解释篇》7 的反对关系，初判已撤回 | 17b16–26 的对当规则是否适用于这里的全部词项？ |
| [A02](studies/aristotle-interpretation.md) | 《解释篇》作者已反驳把必然性分给海战与无战的推断 | 另查第 9 章的宿命论证，分清谁从预言为真推到必然发生 |
| [A01](studies/aristotle-categories.md) | 《范畴篇》两种关系能否共用主体是读者追问 | 若认为作者从两个存在句推出同一主体，须先找到实际过渡 |
| [D01A](studies/descartes-waking-signs.md) | 《第一沉思》§5 从过去受骗能推出从无一次能确认清醒吗？ | 对照《第六沉思》§24，记忆连续和自以为记忆连续是否相同？ |
| [D02](studies/descartes-meditations-2.md) | 《第二沉思》§3 的“我存在”为什么在当次成立？ | 本人无意间发声也叫“由我说出”吗？发声者当下存在和理解这句话各需什么依据？ |
| [D03](studies/descartes-adequacy.md) | 《第三沉思》§§13–16，能解释思想活动的原因，是否也足以解释观念的内容？ | §§19–20 中关于冷的错误观念何以能“来自无”？查 §14 的正面规定与心灵欠缺之别。 |
| [D03A](studies/descartes-conservation.md) | 《第三沉思》§§33–34，此刻的保存关系为何必须有终点？ | 即使追问有终点，是否第一步就能停下？见 [D03B](studies/descartes-keeper.md) |
| [D03B](studies/descartes-keeper.md) | 《第一组答辩》AT VII 111，乙能保存甲，自己仍可能要靠丙保存 | 《第三沉思》§31 能否与谈话记录 AT V 156 合起来排除有限的直接保存者？ |
| [D03C](studies/descartes-perfections.md) | 《第二组答辩》命题三，维持甲与给乙增添属性之间的比较 | 按公理 IV，原因以卓越方式包含结果的实在性，就须有与我相同的认识吗？ |
| [D04](studies/descartes-judgment.md) | 《第四沉思》§12，碰巧猜对与判断得当 | §16 的习惯能否保证每次需要时都记得暂缓？ |
| [D05](studies/descartes-essence.md) | 《第五沉思》§§7–11，必然存在与本性 | 答辩如何给出不依赖实际存在的可能性依据？ |
| [D05A](studies/descartes-attention.md) | 《第五沉思》§§13–16，当前明见与日后回忆 | 把第三篇的理由逐项放入一次审视，哪些必须依靠已保真的记忆？ |
| [D06](studies/descartes-separation.md) | 《第六沉思》§9，理解分离与神能实现 | 第四组答辩中对完整事物的要求如何排除仅按方面抽象的例子？ |
| [D06A](studies/descartes-continuity.md) | 《第六沉思》§24，凭经历连续判醒 | 未判定清醒之前，怎样确认记忆中的连接真实？ |
| [D06B](studies/descartes-parts.md) | 《第六沉思》§19，同一主体与心灵不可分 | 对读《提要》§2，“整全”是否已指直接确知绝对单纯？ |
| [D02A](studies/descartes-wax.md) | 蜡的图像与变化规则 | 理解生成规则必定要求理智吗？ |
| [D03D](studies/descartes-power.md) | 自我保存与反省 | 反省是不是一次运用能力的尝试？ |
| [D06C](studies/descartes-sensation.md) | 不随意与产生感觉的能力 | 概念中有理智和发生前须有理解是否同义？ |
| [D07](studies/descartes-method.md) · [D07A](studies/descartes-speech.md) | 《谈谈方法》分解与复查、表意能力 | 理性作为种差已排除任何程度模型吗？ |
| [D08](studies/descartes-principles.md) · [D08A](studies/descartes-impact.md) · [D08B](studies/descartes-mechanism.md) | 《哲学原理》痛感、两球和钟表 | 法文增释把两种作用的对称当作什么地位的前提？ |
| [D09](studies/descartes-passions.md) · [D09A](studies/descartes-training.md) | 《论灵魂的激情》闭眼与训练 | 全部支配是否要求在不同场合都能调用一套已有能力？ |
| [D10](studies/descartes-replies.md) | 《第七组反驳与答辩》暂时弃置意见 | 重新接纳时的检查何以可靠？ |
| [ZL02](studies/madhyamaka-motion.md) | 《中论》第二品第 5、6 偈，从两种去到两个去者，两步能否分别成立？ | 4a21 的“一人有二去”是已排除的前提，还是待说明的过失？ |
| [D01](studies/descartes-meditations-1.md) | 读者追问。梦醒难分时，哪些判断还有保证？ | 若眼前的题目看起来都是二加三，实际写下的数却不同，“我答对了这道题”还有保证吗？ |

每项只处理一处原文或一个推理步骤。下面给出首批任务的完整问题，点击编号查看当前进度。开始前请看[开放任务](https://github.com/rravvenu-bot/Lean-PHI/issues?q=is%3Aissue%20is%3Aopen)和[在审的改动](https://github.com/rravvenu-bot/Lean-PHI/pulls)，避免重复。已关闭的题可检验尚未检查的原文步骤。

| 我想做什么 | 从这里开始 | 交付什么 |
| --- | --- | --- |
| 读中文，分辨否定范围 | [M01 · 两匹马](https://github.com/rravvenu-bot/Lean-PHI/issues/1) | 两种读法和一个能区别它们的情境 |
| 复查已完成的反例 | [M02 · 第三个人](https://github.com/rravvenu-bot/Lean-PHI/issues/2) | 一条条件证明与一个三人模型 |
| 找出证明真正需要的条件 | [S01 · 削弱假设](https://github.com/rravvenu-bot/Lean-PHI/issues/3) | 一条更弱的规则和区分强弱的模型 |
| 复核命题二的读法 | [S02 · 追踪引证](https://github.com/rravvenu-bot/Lean-PHI/issues/4) | 已有原文依赖表和两种候选读法 |
| 复查因果回溯 | [S03 · 追溯与无环](#s03) | 已有一般定理和两种无环模型 |
| 复核一种更强的读法 | [S05 · 共同内容与整数链](#s05) | 已在整数链上同时检验 I.3、I.28 和 I.36 的因果要求 |
| 读拉丁文或对照译本 | [S04 · 神存在的另证](#s04) | 区分 I.11 的三条证明路径 |

## M07　《兼爱中》的“必”能支持上篇哪一步

看[两种反模型](studies/mozi-jianai-battle.md)和[Lean 检验](LeanPhi/Mozi/JianaiBattle.lean)。先核对首段“不惮”的语气，再对照后文并提的攻城和野战。若否定其中一个反例，请指出另一个反例还保留了哪些条件。回查 M06 时分开是否攻国和是否野战。

## M05、M06　《兼爱上》两个方向的检验

1. [M05 的盗例与乱源总括](studies/mozi-jianai.md) · [源码](LeanPhi/Mozi/Jianai.lean)。在兼爱假设中，原段关于盗者的判断和关于乱源的判断，各自还保留多大的范围？
2. [M06 的相恶与克制](studies/mozi-jianai-hatred.md) · [源码](LeanPhi/Mozi/JianaiOrder.lean)。并读上篇的诸侯例和中篇的必然判断，说明哪条原文足以排除克制的一行。

## M03、M04　从原句复核两个数量推断

1. [M03 的原段和数值反例](studies/mozi-feigong.md) · [源码](LeanPhi/Mozi/Feigong.lean)。核对轻重、项数和确数三者在原句中的关系。若采逐人计罪的约定，说明其原文依据。
2. [M04 的两例和全称结论](studies/mozi-feiming-order.md) · [源码](LeanPhi/Mozi/Feiming.lean)。核对“必”的强度和“吾用此知之”所指的证据。若能从前后文排除第三种情境，指出所需句子。

## M01　“不乘马”需要检查几匹马？（已机验，待独立复核）

[两种否定与检查范围](studies/mozi-m01.md) · [Lean 证明和反模型](LeanPhi/Mozi/Riding.lean)

读[《小取》](https://zh.wikisource.org/zh-hans/墨子/小取)“一周而一不周”段中关于乘马和不乘马的句子。固定一名骑手，在所考察的时间内只骑两匹马中的一匹。分别判断“没有骑任何一匹”和“有一匹没骑”。哪一种更接近这段话？附原文位置、两种判断和理由。参照[白马例](studies/mozi-xiaoqu.md)，可直接写一条任务评论，无需代码。

## M02　爱一个未被点名的人会怎样？（已完成）

[三条定理](LeanPhi/Mozi/Coverage.lean) · [原文对照与反例](studies/mozi-xiaoqu.md)

阅读[《小取》“是而然”段](https://zh.wikisource.org/zh-hans/墨子/小取)和 [Reading](LeanPhi/Mozi/Xiaoqu.lean)。保持 P1–P4 不变，检验 `(∃ x, Love x) → ∀ x, Love x`。先在“每个人都是获或臧”条件下证明，再让论域有第三个人，尝试构造满足 P1–P4 却反驳推断的实例。请明确哪里用了覆盖条件。建议文件为 `LeanPhi/Mozi/Coverage.lean`。

## S01　能把 H1 用在更少的对象上吗？

核对[拉丁文 D3、D5 和 P1](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)，参照[案例](studies/spinoza-e1p1.md)与[源码](LeanPhi/Spinoza/E1P1.lean)。将 H1 限制为 x 与 y 不同且 x 在 y 中的情形。证明原规则蕴含新规则，重做概念优先的推导，说明 H2 的作用。找一个新规则成立而旧规则失效的模型，且实际存在实体和它的样态。建议文件为 `LeanPhi/Spinoza/RestrictedThrough.lean`。

## S02　命题二明引了哪些依据？（已完成）

[依赖表和两种候选读法](studies/spinoza-e1p02-08.md) · [两个反模型](LeanPhi/Spinoza/E1Tests.lean)

从[《伦理学》第一部 PROPOSITIO II 及证明](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)开始。抄录必要的拉丁语短语，自译并核对引证。把明引的定义、命题和解释者认为需要的条件分列。为“属性不同”和“没有共同之处”比较候选读法，给出一个能检验差别的情境。说明哪些概念可以沿用[命题一](studies/spinoza-e1p1.md)。无需写代码。

<a id="s03"></a>

## S03　回溯无尽是否需要无穷多个不同原因？（已完成）

[结果与假设](studies/spinoza-joint.md#s03) · [一般定理与自然数模型](LeanPhi/Spinoza/Joint/Regress.lean) · [整数链](studies/spinoza-two-sided.md)

[I.28](studies/spinoza-e1p27-36.md) 的 `twoCycle` 可以无限次重复同一对对象。请定义沿有限因果路径的无环性，证明在这个补充条件下对任何 n 都能找到 n 个互不相同的先行原因，再用自然数域给出可满足实例。须区分任意长的有限路径与一条选定的无限序列。

<a id="s04"></a>

## S04　I.11 的两段另证还用了什么？（已机验，待独立复核）

对照[拉丁文 PROPOSITIO XI](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)、[首证重构](studies/spinoza-e1p09-16.md)和[两段另证的检验](studies/spinoza-s04.md)。第一段对不存在的理由另有要求。第二段按 D2 读“有限”时有一个仅在自身种类中无限的反例。下一步核对 I.11 附释的能力比较能否独立排除这个实体，或核查第一段如何借 I.2 排除外部阻碍。

<a id="s05"></a>

## S05　把 I.36 加强后，如何保留 I.3 的共同内容要求？（已机验，待独立复核）

[三种读法与反例](studies/spinoza-s05.md) · [Lean 证明](LeanPhi/Spinoza/Joint/ChainContent.lean)

复用[整数链](LeanPhi/Spinoza/Joint/TwoSided.lean)和 [I.3 的两种内容划分](studies/spinoza-joint-early.md)。每个有限者都应有不同于它的直接结果，回溯无环。为所有整数给出概念内容，检查 A4、A5 和 I.3，展示一对确实没有共同内容的对象。另给一项更窄的读法，使 0 到 −1 的新增因果边成为反例。对照[原文](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo)说明哪些要求是解释者补入的。保留原有共同模型，注明尚未覆盖的命题。

## 我有自己的题目

从[研究计划](ROADMAP.md)里挑一段，或用[新问题表单](https://github.com/rravvenu-bot/Lean-PHI/issues/new/choose)提出另一部原典。最小贡献是一处可定位的文本、一条清楚的推论和一个能区分读法的问题。

[返回首页复制提示词](README.md) · [交付方式](CONTRIBUTING.md)
