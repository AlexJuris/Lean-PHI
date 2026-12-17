"""Index reading locations separately from questions and paragraph surveys."""
from __future__ import annotations

import re
from urllib.parse import urlsplit

BASE = "https://davidhume.org/texts/"


def _require(condition, message):
    if not condition:
        raise ValueError(f"休谟全集目录 · {message}")


def _path(key):
    return isinstance(key, str) and re.fullmatch(r"[a-z0-9]+(?:/[a-z0-9]+)*", key)


def _check_survey(key, entry):
    """A survey must run from paragraph 1 through the recorded last paragraph."""
    _require(isinstance(entry, dict) and set(entry) == {"last", "ranges"}
             and type(entry["last"]) is int and entry["last"] > 0
             and isinstance(entry["ranges"], list), f"{key} 初筛记录不完整")
    start = 1
    for row in entry["ranges"]:
        _require(isinstance(row, list) and len(row) == 3
                 and type(row[0]) is type(row[1]) is int
                 and row[0] == start <= row[1]
                 and isinstance(row[2], str) and row[2].strip(), f"{key} 初筛须连续覆盖第 {start} 段")
        start = row[1] + 1
    _require(start == entry["last"] + 1, f"{key} 初筛未与末段对齐")


def overview(works, index):
    parts, aliases, surveys = index["parts"], index["aliases"], index["surveys"]
    entries = {}
    groups = []
    for part in parts:
        _require(part["items"] and part["name"], "篇组为空")
        items = []
        for key, title in part["items"].items():
            _require(_path(key) and key not in entries and key not in aliases
                     and isinstance(title, str) and title.strip(), f"重复或无效的篇章 {key}")
            row = dict(key=key, title=title, questions=[], surveyed=key in surveys)
            entries[key] = row
            items.append(row)
        groups.append(dict(name=part["name"], items=items))
    for alias, key in aliases.items():
        _require(_path(alias) and key in entries, f"重收入口 {alias} 找不到原篇 {key}")
    for key, entry in surveys.items():
        _require(key in entries, f"初筛篇章不存在 {key}")
        _check_survey(key, entry)
    for work in works:
        if work["author"] != "休谟":
            continue
        url = urlsplit(work["url"])
        key = url.path.removeprefix("/texts/").rstrip("/")
        key = aliases.get(key, key)
        _require(work["url"].startswith(BASE) and key in entries,
                 f"{work['id']} 的主定位未入目录 {work['url']}")
        entries[key]["questions"].append({k: work[k] for k in ("id", "stage", "title")})

    for item in entries.values():
        if any(w["stage"] != "source" for w in item["questions"]):
            item["status"] = "with_study"
        elif item["questions"]:
            item["status"] = "queued_only"
        else:
            item["status"] = "unassigned"
    total = len(entries)
    counts = {k: sum(x["status"] == k for x in entries.values())
              for k in ("with_study", "queued_only", "unassigned")}
    return dict(total=total, **counts, without_study=total - counts["with_study"],
                surveyed=len(surveys), unsurveyed=total - len(surveys),
                aliases=len(aliases), groups=groups)


def summary(info):
    return (f"休谟全集 · 首批目录 {info['total']} 处，已有专题笔记 {info['with_study']} 处，"
            f"尚无笔记 {info['without_study']} 处（仅列题 {info['queued_only']}，"
            f"未列题 {info['unassigned']}）。连续初筛 {info['surveyed']} 处，"
            f"尚未初筛 {info['unsurveyed']} 处。书信、散篇和异本另核，全集总数待定。")


def markdown(info, index, findings, stages):
    lines = ["# 休谟全集研究目录", "",
             " · ".join(f"**{k}** {n}" for k, n in findings.items()), "",
             "[逐题前提与判定](hume.md) · [范围与补遗](hume-supplements.md) · "
             "[研究方法](README.md#休谟全集) · [原典目录](https://davidhume.org/)", "",
             summary(info), "",
             "按主定位去重。每处可以是一节、一章、一篇短文、一个附录或一则卷首说明。"
             "专题笔记只覆盖所列问题。连续初筛另查首段至末段的阅读记录，二者可能重合。"
             "两项都不能单独证明全篇研究完成。", "",
             f"已合并 {info['aliases']} 个重收入口，保留[目录数据](hume-corpus.json)中的对应关系。"
             "文献版本见[底本说明](https://davidhume.org/notes/copytexts)。", "",
             "| 范围 | 定位数 | 有笔记 | 仅列题 | 未列题 | 连续初筛 |",
             "| --- | ---: | ---: | ---: | ---: | ---: |"]
    for group in info["groups"]:
        items = group["items"]
        totals = [sum(x["status"] == k for x in items)
                  for k in ("with_study", "queued_only", "unassigned")]
        lines.append(f"| {group['name']} | {len(items)} | " + " | ".join(map(str, totals))
                     + f" | {sum(x['surveyed'] for x in items)} |")
    lines += ["", "## 连续初筛记录", "",
              "按网站段号顺读。以下是文本分析，未单独机验。标出的疑点还须逐一核对，"
              "只有[证据表](../LIBRARY.md#findings)登记的检验才进入上方三项计数。", ""]
    for key, scan in index["surveys"].items():
        lines += [f"### [{key}]({BASE}{key})", ""]
        for first, last, note in scan["ranges"]:
            span = str(first) if first == last else f"{first}–{last}"
            lines.append(f"- [第 {span} 段]({BASE}{key}#{first})　{note}")
        lines.append("")
    lines += ["## 全部定位与研究内容", "",
              "标题链接原文。专题链接列出问题及阶段，前提、结论、反例与修补见[逐题页](hume.md)。"
              "交叉引用不自动给另一篇登记专题。", ""]
    for group in info["groups"]:
        lines += [f"### {group['name']}", "",
                  "| 原文定位 | 研究内容 | 连续初筛 |", "| --- | --- | --- |"]
        for item in group["items"]:
            key = item["key"]
            topics = "、".join(f"[{w['title']}](../LIBRARY.md#{w['id']})（{stages[w['stage']]}）"
                              for w in item["questions"])
            checked = "有记录" if item["surveyed"] else "待筛"
            lines.append(f"| [{key} · {item['title']}]({BASE}{key}) | {topics or '未列题'} | {checked} |")
        lines.append("")
    return "\n".join(lines)
