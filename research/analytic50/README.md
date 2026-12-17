# 近五十年的分析哲学论文 · 用 Lean 检验作者的推理

**任务只做两件事。** 把论文实际用到的前提、定义和目标写进 Lean，检查推理是否成立并定位逻辑错误。不补前提，不替作者修改理论，不另做修复证明。题录和抽样只用来选文。

## 已完成的两项检验

[Nencha 2026](https://doi.org/10.1093/analys/anaf044) 在第 5 节从避免循环换到避免特设。按刊出文字，保留前文评价仍能否定小结。**可定位的论证缺口 1、机验反例 1、未经证明的隐含前提 0**。是否笔误尚未判定。论文第 3 节的另一处分类成立。

| 原文 | 检验 | 证据 |
| --- | --- | --- |
| [第 5 节小结](../../studies/analytic-nencha-criteria.md) | 四个方案在避免特设上可以并列，前文另两项比较仍然全部成立 | [criterionCounterexample](../../LeanPhi/Nencha/Criteria.lean) |
| [第 3 节的两类反例](../../studies/analytic-nencha.md) | 在必然属性内，给出偏差方向就能分清误收与漏收 | [onNecessary](../../LeanPhi/Nencha/Essence.lean) |

本地登记使用 Lean 4.33.1。两个单元的四条定理均无公理依赖，`lake build`、`lake env lean Audit.lean`、`lake env leanchecker -v LeanPhi` 和目录定理核对均通过。AI 辅助形式化，原文归属与模型解释仍待独立复核。

## 下一篇怎么做

1. 从[近期 100 条](snapshot/recent100.csv)选一篇能取得正文的论文。先查[反事实充分性](https://doi.org/10.1093/analys/anac090)、[函数依赖逻辑](https://doi.org/10.1007/s10992-020-09588-z)或[最佳解释推断](https://doi.org/10.1017/epi.2023.19)。这三条尚未判定。另备[跨年代 178 条](snapshot/historical.csv)，两份清单有 2 个 DOI 重合。
2. 核对版本、原段和相邻段落，区分作者断言、转述和反驳。在目录单元标记 `"paper": true`，按步骤分别给出前提 P1、P2、结论 C 和主张强度。在 `research/steps/` 沿用同一步的稳定编号。
3. 把明说、明引及有文本依据的定义逐项映射到 Lean。先查前提相容和前件实例。若能推出，列出实际依赖。若不能推出，给出同一模型中全部前提为真且 C 为假的见证。若有冲突，标明具体冲突组。检查反模型的每个关键取值是否符合原文。
4. 运行[构建、审计和内核重放](../README.md)。报错或找不到证明只能标为尚未判定。文本分析和候选稿不能替代机验。独立复核另记。

可直接运行 `python scripts/phi.py next --id analytic-nencha-criteria` 调取复核任务。[研究总览](../../LIBRARY.md) · [期刊表](journals.csv) · [分期计数](snapshot/counts.csv) · [查询与时间](snapshot/queries.json)

## 选材范围

2026 年 12 月 17 日采集。取 1976–2025 年五十个完整公历年，单列 2026 年至采集日。英语期刊为主，按选刊目的分 10 种综合刊、8 种分科刊和 2 种开放期刊。分类只服务取样。创刊晚、题录回填、跨学科文章、其他哲学传统与漏收都影响分母。领域边界须逐篇复核。不能据此估算全球分析哲学论文总数，也不能将两库相加。

| 出版时段 | Crossref 期刊 DOI | OpenAlex 文章 | 其中有摘要 | 其中标为开放 | 开放占比 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 1976–2025 | 65,938 | 51,552 | 23,536 | 14,562 | 28.2% |
| 2021–2025，包含在上行内 | 9,189 | 8,012 | 6,028 | 5,865 | 73.2% |
| 2026 年至 12 月 17 日 | 1,983 | 1,727 | 1,307 | 1,314 | 76.1% |

分母取同一时段 OpenAlex 的 `type:article`、主来源 ISSN 与出版日期。有摘要和开放可重叠。**先做近期论文的理由**是近五年的开放比例为 73.2%，前 45 年为 8,697 / 43,540，约 20.0%。这比较的是当前能找到开放入口的比例，不能还原发表当年的开放状况。[OpenAlex 的开放定义](https://help.openalex.org/data/works/open-access/)包括能免费读到、但未标明开放许可的版本。

- 近期逐条取回 9,739 个不同 OpenAlex 记录号。9,737 个有 DOI，其中 9,712 个匹配本次 Crossref 清单，200 个匹配项年份不一致。保留两边记录，查正文时另记网络首发日和卷期年。OpenAlex 可能为不精确的日期[补月或日](https://help.openalex.org/data/works/attributes/)。
- 最近五个完整年份的 5,865 条开放记录中，最佳开放位置标为出版版 4,199 条、接收稿 119 条、投稿版 1,535 条、版本空缺 12 条。许可字段空缺 1,604 条。逐篇核验链接、版本和使用条件后，才记“已取得可分析全文”。本次未批量下载论文。
- [自动主题表](snapshot/topics.csv)覆盖 2021 年以来的 9,739 条记录。319 种非空主主题名称，另有 163 条空缺。计数较多的方向包括认识论、伦理与形而上学的混合类 2,202 条，哲学与理论科学 1,358 条，哲学伦理与理论 1,203 条，生物学哲学与科学解释 895 条，逻辑、推理与知识 397 条。标签由索引分配，不能直接充当研究问题或论证方法。
- 选刊会改变可见内容。仅 *Synthese* 和 *Philosophical Studies* 就占五十年文章池的 27.4%。做年代比较时同时给出按刊等权、按记录加权以及去掉这两刊的结果。另一个可复用的选刊实例是 [Weatherson 对 1980–2019 年 20 刊的词频分析](https://brian.weatherson.org/quarto/blog/word-count/count-graphs.html)，其期刊和纳入范围与这里有别。

### 三项实查影响计数

1. **印刷版与电子版。** 跨 1976 年至采集日，20 个主 ISSN 取回 65,594 条。补查其他 ISSN 并按 DOI 取并集后得到 67,921 条。新增来自 *Synthese* 2,250 条、*Episteme* 52 条和 *Canadian Journal of Philosophy* 25 条。全部 ISSN 的联合查询与本地去重结果一致。
2. **DOI 与作品。** 五十年题录中有 4,599 条与其他记录共享刊名、标准化题名和第一作者姓氏，需人工排重。检查条件为标准化题名至少 12 个字符、姓氏非空。例见 1976 年 *Memory Unchained Again* 的[期刊 DOI](https://doi.org/10.1093/analys/36.2.101)与[另一 DOI](https://doi.org/10.2307/3327102)。保留异号，核对作者、卷期、起页及版本后再并为同一作品。空题名、姓氏缺失或题名较短时本规则会漏检。
3. **文章与其他文类。** 按[出版社目录](https://academic.oup.com/analysis/issue/86/1)逐条核对 *Analysis* 86(1)。[28 条 DOI](snapshot/issue.csv)含 15 篇 Articles、2 条更正、5 篇书评专题、6 篇评论。21 条 Crossref 出版年早于该卷期。近期 OpenAlex 文章池按 DOI 命中 14 篇 Articles，也命中了 5 篇专题和 2 篇评论。未匹配不能推定数据库未收录。单期比例不能外推。回应和评论可另作争论链材料。[Crossref 的期刊登记说明](https://www.crossref.org/documentation/principles-practices/journals)明确包括多种可引文类。

## 在本地取得数据

运行环境为 Python 3.10 以上标准库。以下命令在仓库根目录运行。脚本按本次时间窗获取公开元数据，不提交账号或转存全文。默认缓存放在 Git 忽略的 `.research/analytic50-20261217/`。同一目录跳过已完成的分片。要比较另一次采集，请给四行命令加同一个新的 `--folder` 路径。

```sh
python research/analytic50/collect.py crossref
python research/analytic50/collect.py openalex
python research/analytic50/collect.py recent
python research/analytic50/summarize.py
```

- [Crossref](https://www.crossref.org/documentation/retrieve-metadata/rest-api/tips-for-using-the-crossref-rest-api) 用期刊 ISSN、出版区间、`journal-article` 和游标分页。检查总量、别名、空页和重复 DOI。包括题名、首位作者姓氏、页码、卷期。另有[元数据使用说明](https://www.crossref.org/documentation/retrieve-metadata/)。
- [OpenAlex](https://help.openalex.org/data/works/) 按 `primary_location.source.issn` 筛主刊。分开查询文章数、有摘要数和开放数。近期取明细，逐刊比对计数，保存最佳开放位置、许可与版本。明细仅限本次不足一万条的时间窗，扩大范围须按年份切分并重新核对。快照冻结本次观测，后续接口和索引可变化。
- [PhilPapers 分类](https://philpapers.org/browse/all)用于人工扩展主题，[PhilArchive](https://philarchive.org/)和机构库用于找作者稿。[Unpaywall](https://unpaywall.org/api/v2)可按 DOI 复查版本，调用需按服务要求提供邮箱，本脚本没有调用。可用机构订阅补齐授权范围内的缺文。逐项记录开放状态、许可、版本、稳定链接和定位。公开仓库保留可共享的题录、必要短引、自己的分析与证明。
- `exports/recent.html` 可离线查 9,739 条题录，原文链接需要联网。`exports/recent.csv` 约 3.32 MB，`exports/crossref.csv` 约 12.69 MB，均按十进制。两库有重叠。若按每篇 PDF 1–3 MB 预算，5,865 条近期开放候选对应约 5.9–17.6 GB，实际大小和可取得篇数尚未测量。
- `summary/` 生成与 [snapshot/](snapshot/) 同结构的统计、样本与查询记录。先对照日期、分母和筛选规则，再决定是否更新快照。更换样本不能覆盖校读记录。
