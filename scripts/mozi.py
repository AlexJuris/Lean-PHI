"""Chapter coverage and question-level progress for the received Mozi."""
from __future__ import annotations


def overview(works, sections):
    """Count primary study subjects once, even when several questions share a chapter."""
    if not isinstance(sections, dict) or any(
            not name.strip() or not isinstance(items, list) or not items
            or any(not isinstance(c, str) or not c.strip() for c in items)
            for name, items in sections.items()):
        raise ValueError("《墨子》篇目分组须列出非空篇名")
    names = [c for items in sections.values() for c in items]
    if len(names) != 53 or len(set(names)) != len(names):
        raise ValueError("《墨子》篇目表应有 53 个不同的现存篇名")
    by_chapter = {c: [] for c in names}
    topics = []
    fields = ("id", "chapter", "case", "stage", "location", "url", "question",
              "argument", "test", "verdict", "summary", "study")
    for w in works:
        c = w.get("chapter")
        if not isinstance(c, str) or c not in by_chapter:
            raise ValueError(f"{w['id']} 缺少或误填《墨子》主篇名 {c}")
        by_chapter[c].append(w)
        topics.append({k: w[k] for k in fields if k in w})
    states = {}
    for c, entries in by_chapter.items():
        if any("study" in w for w in entries):
            states[c] = "studied"
        elif entries:
            states[c] = "queued"
        else:
            states[c] = "unassigned"
    counts = {s: sum(w["stage"] == s for w in topics)
              for s in ("source", "text", "formal", "reviewed")}
    return {
        "chapters": {key: [c for c in names if states[c] == key]
                     for key in ("studied", "queued", "unassigned")},
        "stages": counts,
        "topics": topics,
    }


def summary(info):
    c, stages = info["chapters"], info["stages"]
    done, queued, rest = (len(c[key]) for key in ("studied", "queued", "unassigned"))
    return [
        f"现存 {done + queued + rest} 篇中，{done} 篇已有局部研究，{queued + rest} 篇尚无专题笔记。"
        f"其中 {queued} 篇已列题，{rest} 篇尚未列题。",
        f"目录共 {len(info['topics'])} 题，{stages['source']} 题待校读，"
        f"{stages['text']} 题已有笔记待形式化，{stages['formal'] + stages['reviewed']} 题已机验"
        f"（{stages['formal']} 题待独立复核，{stages['reviewed']} 题已复核）。",
    ]


def markdown(info, sections, stages):
    """Build the same coverage summary and tasks shown by progress --group mozi."""
    chapters, tasks = summary(info)
    lines = ["# 《墨子》研究内容与待办", "", chapters, "", tasks, "",
             "一题只查一处推理。同篇多题按篇去重，其他篇章中的旁证不计入覆盖。"
             "已有笔记的篇章仍可有待办。篇数和题数不能相加，待办数量也不代表全书尚有多少推理或错误。", "",
             "[研究目录](../LIBRARY.md#mozi) · [判定标准](README.md) · "
             "[原典目录](https://zh.wikisource.org/zh-hans/墨子)", ""]
    for studied, heading in ((False, "接下来查什么"), (True, "已经查了什么")):
        lines += [f"## {heading}", ""]
        topics = [t for t in info["topics"] if ("study" in t) == studied]
        if not topics:
            lines += ["当前没有这一类题目。", ""]
        if not studied:
            topics.sort(key=lambda t: "argument" not in t)
        for t in topics:
            uid = t["id"]
            label = t.get("case", uid)
            lines += [f"### 《{t['chapter']}》 · [{label}](../LIBRARY.md#{uid})", "",
                      f"[{t['location']}](<{t['url']}>) · {stages[t['stage']]}", "",
                      f"**{t['question']}**", ""]
            if "argument" in t:
                arg = t["argument"]
                lines += ["所列依据　" + "".join(arg["premises"]), "",
                          "检验的结论　" + arg["conclusion"], ""]
            if studied:
                lines += [f"[{t.get('verdict', '查看笔记')}](../{t['study']})　{t.get('summary', '')}".rstrip(), ""]
            else:
                lines += ["检验办法　" + t["test"], ""]
    lines += ["## 现存篇章逐组核对", "",
              "按[《滕州墨子志》篇目分类](https://shandong-chorography.org/database/c46/section/2/article/71/)"
              "列出现存篇章。原有 71 篇，已佚 18 篇不列为待办。", "",
              "| 分组 | 有局部笔记 | 已列题，无笔记 | 尚未列题 |",
              "| --- | --- | --- | --- |"]
    for group, names in sections.items():
        cells = ["、".join(c for c in names if c in info["chapters"][key]) or "—"
                 for key in ("studied", "queued", "unassigned")]
        lines.append(f"| {group}（{len(names)} 篇） | " + " | ".join(cells) + " |")
    lines += ["", "本页由[篇目表](mozi-chapters.json)和[研究单元](../catalog/mozi.json)生成。"
              "登记进度后可用 `python scripts/phi.py progress --group mozi` 查看最新内容。", ""]
    return "\n".join(lines)
