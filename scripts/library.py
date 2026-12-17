"""Offline, deterministic catalogue, evidence checks and reader views."""
from __future__ import annotations

import json
import re
from pathlib import Path
from urllib.parse import urlsplit
import hume
import mozi
from method import (ACTIONS, FIRST_READ, INSTRUCTIONS, PAPER_ACTIONS, PAPER_INSTRUCTIONS, QUESTION, VERDICTS,
                    argument_text, recheck_reason, review_text)

ROOT = Path(__file__).resolve().parents[1]
ORDER = "spinoza mozi names descartes aristotle kant hume madhyamaka daoism hegel marx".split()
STAGES = {"source": "待校读", "text": "待形式化", "formal": "待独立复核", "reviewed": "已复核"}
ROLES = ("核心", "延伸", "对读")
ACCESS = {"text": "原文、译本或选集", "record": "出版或馆藏记录", "search": "书目检索"}
REPO = "https://github.com/rravvenu-bot/Lean-PHI"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_json(path):
    def unique(pairs):
        d = {}
        for key, val in pairs:
            require(key not in d, f"{path} 重复键 {key}")
            d[key] = val
        return d
    return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=unique)


def strings(items, label):
    require(isinstance(items, list) and items and
            all(isinstance(s, str) and s.strip() for s in items), f"{label} 需要非空字符串列表")
    require(len(set(items)) == len(items), f"{label} 列表有重复项")


def evidence(root, rel, prefix, suffix):
    require(isinstance(rel, str) and re.fullmatch(prefix + r"/[\w/-]+\." + suffix, rel),
            f"非法成果路径 {rel}")
    path = (root / rel).resolve()
    require(path.is_relative_to(root.resolve()) and path.is_file(), f"缺失成果文件 {rel}")
    content = path.read_text(encoding="utf-8")
    require(content.strip(), f"{rel} 是空文件")
    return content


def check_unit(root, group, w):
    keys = "id title author edition url role location question test stage".split()
    require(isinstance(w, dict) and all(isinstance(w.get(k), str) and w[k].strip() for k in keys),
            f"{group} 单元字段缺失或为空")
    uid = w["id"]
    allowed = set(keys + "terms case issue study proofs review book summary access argument verdict paper".split())
    if "paper" in w:
        require(type(w["paper"]) is bool, f"{uid} paper 必须是布尔值")
    if group == "mozi":
        allowed.add("chapter")
    require(set(w) <= allowed, f"{uid} 未知字段 {set(w) - allowed}")
    require(w.get("access", "text") in ACCESS, f"{uid} 入口类型无效")
    for field in ("book", "summary"):
        if field in w:
            require(isinstance(w[field], str) and w[field].strip(), f"{uid} 缺少 {field}")
    require("summary" not in w or "study" in w, f"{uid} 结论需要研读笔记")
    if "argument" in w:
        arg = w["argument"]
        require(isinstance(arg, dict) and set(arg) == {"premises", "conclusion"}
                and isinstance(arg["conclusion"], str) and arg["conclusion"].strip(),
                f"{uid} 原文推断需要前提和结论")
        strings(arg["premises"], f"{uid} 原文前提")
    if "verdict" in w:
        require(w["verdict"] in VERDICTS and "summary" in w, f"{uid} 判定需要有效类别和笔记摘要")
    require(re.fullmatch(group + r"-[a-z0-9]+(?:-[a-z0-9]+)*", uid), f"{uid} 编号格式错误")
    url = urlsplit(w["url"])
    require(url.scheme == "https" and url.hostname and not re.search(r'[\s<>"|]', w["url"]),
            f"{uid} 原文地址无效")
    strings(w.get("terms"), uid)
    require(w["role"] in ROLES and w["stage"] in STAGES, f"{uid} 类型或阶段无效")
    if "issue" in w:
        require(type(w["issue"]) is int and w["issue"] > 0, f"{uid} Issue 编号无效")
    if "case" in w:
        require(isinstance(w["case"], str) and re.fullmatch(r"[A-Z][A-Z0-9-]*", w["case"]),
                f"{uid} 案例编号无效")
    for key, stages in [("study", ("text", "formal", "reviewed")),
                        ("proofs", ("formal", "reviewed")), ("review", ("reviewed",))]:
        require((key in w) == (w["stage"] in stages), f"{uid} 的 {key} 与阶段不符")
    if "study" in w:
        evidence(root, w["study"], "studies", "md")
    if "review" in w:
        evidence(root, w["review"], "reviews", "md")
    if "proofs" in w:
        require(isinstance(w["proofs"], dict) and w["proofs"], f"{uid} 需列出定理")
        for path, names in w["proofs"].items():
            src = evidence(root, path, "LeanPhi", "lean")
            strings(names, uid)
            for name in names:
                require(re.fullmatch(r"[\w']+(?:\.[\w']+)*", name), f"{uid} 定理名无效")
                # A declaration inside namespace Test is printed as Test.<name>.
                # The compiled environment checks the exact name and module in verify.
                short = re.escape(name.rsplit(".", 1)[-1])
                full = re.escape(name)
                require(re.search(rf"^theorem\s+(?:{short}|{full})(?=\s|:)", src, re.M)
                        and re.search(rf"^#print\s+axioms\s+{full}\s*$", src, re.M),
                        f"{uid} 缺定理或 #print axioms：{path} / {name}")


def load(root=ROOT):
    paths = {p.stem: p for p in (root / "catalog").glob("*.json")}
    require(set(ORDER) <= paths.keys(), f"缺少体系 {set(ORDER) - paths.keys()}")
    groups, units, cases = [], {}, set()
    for gid in ORDER + sorted(paths.keys() - set(ORDER)):
        group = read_json(paths[gid])
        require(re.fullmatch("[a-z][a-z0-9-]*", gid) and group["id"] == gid, f"体系编号错误 {gid}")
        if gid in ORDER or "difficulty" in group or "potential" in group:
            for field in ("difficulty", "potential"):
                n = group.get(field)
                require(type(n) is int and 1 <= n <= 5, f"{gid} 星级无效")
        for field in ("name", "focus"):
            require(isinstance(group[field], str) and group[field].strip(), f"{gid} 缺少 {field}")
        require(isinstance(group["works"], list) and group["works"], f"{gid} 缺少单元")
        for w in group["works"]:
            check_unit(root, gid, w)
            require(w["id"] not in units, f"重复单元 {w['id']}")
            units[w["id"]] = w
            if "case" in w:
                require(w["case"] not in cases, f"重复案例 {w['case']}")
                cases.add(w["case"])
        groups.append(group)
    routes = read_json(root / "research/routes.json")
    require(isinstance(routes, list) and routes, "缺少对读路线")
    for route in routes:
        strings(route["units"], route["name"])
        require(route["name"].strip() and route["test"].strip() and len(route["units"]) >= 2,
                "缺少对读说明或单元")
        require(set(route["units"]) <= units.keys(), f"对读引用缺失 {set(route['units']) - units.keys()}")
    return groups, units, routes


def read_findings(units, root=ROOT):
    """One record per textual step. Only explicitly cited witnesses are counted."""
    rows = read_json(root / "research/findings.json")
    require(isinstance(rows, list), "推理检验记录须为列表")
    ids, steps, models, premises = set(), set(), set(), set()
    fields = {"id", "unit", "location", "step", "scope"}
    for row in rows:
        require(isinstance(row, dict) and set(row) <= fields | {"gap", "counterexamples", "implicit"}
                and all(isinstance(row.get(k), str) and row[k].strip() for k in fields),
                "推理检验需要编号、单元、原文位置、推理步骤和限定范围")
        key, uid = row["id"], row["unit"]
        require(re.fullmatch(r"[a-z][a-z0-9-]*", key) and key not in ids, f"推理检验编号无效或重复 {key}")
        ids.add(key)
        unit = units.get(uid)
        require(unit and "study" in unit, f"{key} 缺少对应的研读笔记 {uid}")
        require(unit.get("verdict") in ("不能推出", "前提冲突", "作者自举反例"),
                f"{key} 单元判定不支持计入发现，请按推理步骤分开记录")
        require(unit.get("verdict") != "作者自举反例" or "gap" not in row,
                f"{key} 作者自举反例不能直接计为论证缺口")
        step = (uid, row["location"].strip(), row["step"].strip())
        require(step not in steps, f"{key} 重复登记同一步")
        steps.add(step)
        require("gap" in row or "counterexamples" in row, f"{key} 缺少缺口说明或机验反例")
        if "gap" in row:
            require(isinstance(row["gap"], str) and row["gap"].strip(), f"{key} 缺口说明为空")
        for field in ("counterexamples", "implicit"):
            if field in row:
                strings(row[field], f"{key} {field}")
        for ref in row.get("counterexamples", []):
            path, _, name = ref.partition("#")
            require(name in unit.get("proofs", {}).get(path, []), f"{key} 反例未登记为该单元的机验证据 {ref}")
            require(ref not in models, f"{key} 重复计入反例 {ref}")
            models.add(ref)
        for premise in row.get("implicit", []):
            require("gap" in row and premise.strip() not in premises, f"{key} 隐含前提重复或缺少对应缺口")
            premises.add(premise.strip())
    return rows


def counts(rows):
    return {"可定位的论证缺口": sum("gap" in r for r in rows),
            "机验反例": sum(len(r.get("counterexamples", [])) for r in rows),
            "未经证明的隐含前提": sum(len(r.get("implicit", [])) for r in rows)}


def sections_for(groups, root):
    sections = read_json(root / "research/sections.json")
    seen = set()
    assigned = set()
    for section in sections:
        sid = section["id"]
        require(re.fullmatch(r"[a-z][a-z0-9-]*", sid) and sid not in seen, f"分区编号无效或重复 {sid}")
        seen.add(sid)
        require(section["name"].strip(), f"{sid} 缺分区名称")
        strings(section["groups"], sid)
        for gid in section["groups"]:
            require(gid not in assigned, f"体系重复分区 {gid}")
            assigned.add(gid)
    missing = assigned ^ {g["id"] for g in groups}
    require(not missing, f"分区与书目不符 {sorted(missing)}")
    return sections


def group_detail(g, base, back):
    lines = [f'<a id="{g["id"]}"></a>', "", f"## {g['name']}", "", g["focus"], "",
             f"[书目数据]({base}catalog/{g['id']}.json) · [回到总览]({back})", ""]
    if g["id"] == "mozi":
        lines += [f"[《墨子》研究内容、待办与全书篇目]({base}research/mozi.md)", ""]
    if "difficulty" in g:
        lines += [f"形式化难度 {'★'*g['difficulty']} · 研究潜力 {'★'*g['potential']}", ""]
    for w in g["works"]:
        issue = f" · [#{w['issue']}]({REPO}/issues/{w['issue']})" if "issue" in w else ""
        case = w.get("case", "")
        lines += [f'<a id="{w["id"]}"></a>', "",
                  f"### {case} 《{w['title']}》".replace("###  ", "### "), "",
                  f"`{w['id']}` · {w['role']} · **{STAGES[w['stage']]}**{issue}", "",
                  f"{w['author']} · [{w['edition']}](<{w['url']}>) · {w['location']}", ""]
        if "argument" in w:
            arg = w["argument"]
            lines += ["**待核原文推断（节述）**", ""]
            lines += [f"- P{i}　{p}" for i, p in enumerate(arg["premises"], 1)]
            lines += [f"- C　{arg['conclusion']}", ""]
        lines += [f"**{w['question']}**", "", w["test"], "", "关键词　" + "、".join(w["terms"]), ""]
        if "study" in w:
            if "summary" in w:
                label = w.get("verdict", "已有检验")
                lines += [f"**{label}**　" + w["summary"], ""]
            links = [f"[研读笔记]({base}{w['study']})"]
            for file, names in w.get("proofs", {}).items():
                links.append(f"[{' / '.join(names)}]({base}{file})")
            if "review" in w:
                links.append(f"[复核记录]({base}{w['review']})")
            lines += [" · ".join(links), ""]
    return lines


def finding_lines(rows, units, links):
    lines = [f"> **{QUESTION}**", "", '<a id="findings"></a>', "", "## 原典推理检验", "",
             " · ".join(f"**{label}** {n}" for label, n in counts(rows).items()), "",
             "仅计[逐项登记](research/findings.json)的发现，旧案例尚未全部回查。三项可重叠，"
             "作者自己提出的反例也可单列。机验覆盖形式推断，原文归因仍需复核。"
             "[统计口径](research/README.md#如何评价研究进度)", ""]
    for r in rows:
        unit = units[r["unit"]]
        lines += [f'### {unit["author"]}《{unit["title"]}》 · {r["location"]}', "",
                  f'{r["step"]}　[原文](<{unit["url"]}>) · [笔记]({unit["study"]}) · '
                  f'[单元]({links[r["unit"]]})（{STAGES[unit["stage"]]}）', ""]
        if "gap" in r:
            lines += ["- 论证缺口　" + r["gap"]]
        for ref in r.get("counterexamples", []):
            path, name = ref.split("#")
            lines += [f"- 机验反例　[{name}]({path})"]
        lines += ["- 未经证明的隐含前提　" + p for p in r.get("implicit", [])]
        lines += ["- 范围　" + r["scope"], ""]
    return lines + ["## 书目与研究阶段", ""]


def by_author(groups, author):
    """Filter by the entire catalogue attribution, across research groups."""
    selected = []
    for group in groups:
        works = [w for w in group["works"] if w.get("author") == author]
        if works:
            selected.append(dict(group, works=works))
    require(selected, f"未找到署名为 {author} 的单元")
    return selected


def stage_counts(works):
    return {key: sum(w["stage"] == key for w in works) for key in STAGES}


def author_page(author, groups, unit_links, rows):
    """Keep the reading list and the stage totals tied to the same catalogue entries."""
    selected = by_author(groups, author)
    works = [w for g in selected for w in g["works"]]
    ids = {w["id"] for w in works}
    findings = counts([row for row in rows if row["unit"] in ids])
    totals = stage_counts(works)
    lines = [f"# {author}研究内容与进度", "",
             " · ".join(f"**{label}** {n}" for label, n in findings.items()), "",
             "三项按[证据登记](../LIBRARY.md#findings)分别统计，可能涉及同一步推理，不可相加。"
             "[统计口径](README.md#如何评价研究进度)", "",
             f"全库按作者栏“{author}”精确匹配，共 **{len(works)} 个选读单元**。"
             "同一著作可有多个问题。统计仅覆盖已登记的选题，排除学派署名和转述他人论证的条目。", "",
             " · ".join(f"**{STAGES[k]}** {n}" for k, n in totals.items()), "",
             "待校读列的是问题和检验建议，不能据此断定作者用了这一步。Lean 核查所列前提下的推导，"
             "独立复核还要检查原文归属与假设。", ""]
    if author == "笛卡尔":
        lines += ["先读[五项著作的系统性逻辑审查](descartes-corpus.md)和"
                  "[《第一哲学沉思集》六篇逐段表](meditations.md)。"
                  "[八项独立 AI 审读与发表判断](descartes-reassessment.md)分列保留和撤下的归因。", ""]
    if author == "休谟":
        lines += ["研究以[休谟全集](hume-corpus.md)为目标。首轮 12 题是选读，"
                  "按篇章另查连续初筛和未列题的原文。书信、手稿与异本见[补遗](hume-supplements.md)。", ""]
    for studied, heading in [(False, "待校读的原文与问题"), (True, "已有研究的内容与判定")]:
        lines += [f"## {heading}", ""]
        if not studied and totals["source"] == 0:
            lines += ["当前目录的选题均已有研读笔记。独立复核进度另列，"
                      "后续问题见[任务表](../TASKS.md)。", ""]
        for g in selected:
            items = [w for w in g["works"] if ("study" in w) == studied]
            if not items:
                continue
            items.sort(key=lambda w: (not studied and "argument" not in w, w.get("case", "~")))
            lines += [f"### {g['name']}（{len(items)} 项）", ""]
            for w in items:
                target = unit_links[w["id"]]
                path = "../" + ("LIBRARY.md" if target.startswith("#") else "") + target
                label = (w["case"] + " ") if "case" in w else ""
                lines += [f"#### [{label}《{w['title']}》]({path})", "",
                          f"[{w['location']}](<{w['url']}>) · {STAGES[w['stage']]}", "",
                          "**" + w["question"] + "**", ""]
                if studied:
                    if "argument" in w:
                        argument = w["argument"]
                        lines += [f"- P{i}　{p}" for i, p in enumerate(argument["premises"], 1)]
                        lines += [f"- C　{argument['conclusion']}", ""]
                    lines += [f"**{w.get('verdict', '待核判定')}**　{w.get('summary', '')}"
                              f" [研究笔记](../{w['study']})", ""]
                else:
                    lines += ["检验建议　" + w["test"], ""]
    lines += ["由 `python scripts/phi.py build` 从书目和发现登记生成。"
              f"用 `python scripts/phi.py progress --author {author} --audit` 复查内容与证据。", ""]
    return lines


def markdown(groups, units, routes, sections, rows):
    # Keep the first hundred unit anchors stable and split the expanded catalogue
    # into browsable chapters below GitHub's Markdown rendering limits.
    pages = {}
    targets = {gid: "" if gid in ORDER else f"library/{section['id']}.md"
               for section in sections for gid in section["groups"]}
    unit_links = {w["id"]: targets[g["id"]] + "#" + w["id"] for g in groups for w in g["works"]}
    authors = {"aristotle": "亚里士多德", "hume": "休谟", "descartes": "笛卡尔"}
    for slug, author in authors.items():
        pages[f"research/{slug}.md"] = author_page(author, groups, unit_links, rows)
    author_links = " · ".join(f"[{author}研究内容](research/{slug}.md)" for slug, author in authors.items())
    by_id = {g["id"]: g for g in groups}
    counts = {k: sum(w.get("access", "text") == k for w in units.values()) for k in ACCESS}
    lines = ["# 哲学原典研究总览", "",
             "[首页](README.md) · [AI 研究指南](research/README.md) · [跨体系对读](#routes) · "
             f"{author_links} · [离线检索页](site/index.html)（下载后用浏览器打开）", "",
             *finding_lines(rows, units, unit_links),
             f"收录 **{len(sections)} 个分区、{len(groups)} 个哲学体系与专题、{len(units)} 个选读单元**。"
             "每项追踪一个问题，同一部书可有多条记录。分区方便查找，传统之间可以交叉。", "",
             " · ".join(f"**{v}** {sum(w['stage'] == k for w in units.values())}"
                        for k, v in STAGES.items()), "",
             " · ".join(f"**{label}** {counts[k]}" for k, label in ACCESS.items()), "",
             "待校读项只列研究目标，版本、译名和篇章需在研读时复核。书目检索和出版记录用于寻书，"
             "全文可能需要另行获取。星级仅沿用首批选题表。"
             f"有 Lean 证据的单元仍需核对解释。[构建记录]({REPO}/actions/workflows/lean.yml)", "",
             "## 按分区查找", "", "| 分区 | 体系与专题 | 单元 |", "| --- | ---: | ---: |"]
    for section in sections:
        gids = section["groups"]
        total = sum(len(by_id[gid]["works"]) for gid in gids)
        lines.append(f"| [{section['name']}](#area-{section['id']}) | {len(gids)} | {total} |")
    for section in sections:
        lines += ["", f'<a id="area-{section["id"]}"></a>', "", f"## {section['name']}", "",
                  "| 体系与专题 | 原典与对读篇目 | 单元 | 有 Lean 证据 |",
                  "| --- | --- | ---: | ---: |"]
        back = f"../LIBRARY.md#area-{section['id']}"
        chapter = [f"# {section['name']}", "", f"[回到本区书目]({back}) · [全部分区](../LIBRARY.md) · "
                   "[校读指南](../research/README.md)", "",
                   "点击体系名查找选读目标。书目记录与检索页仅供寻书，原文及版本待核。", "",
                   " · ".join(f"[{by_id[gid]['name']}]({'../LIBRARY.md' if gid in ORDER else ''}#{gid})"
                              for gid in section["groups"]), ""]
        for gid in section["groups"]:
            g = by_id[gid]
            works = g["works"]
            books = {}
            for w in works:
                title = w["title"].split("·")[0] if gid in ORDER else w["title"]
                book = w.get("book", title)
                books.setdefault(book, w["id"])
            links = "、".join(f"[《{book}》]({unit_links[ref]})" for book, ref in books.items())
            lines.append(f"| [{g['name']}]({targets[gid]}#{gid}) | {links} | {len(works)} "
                         f"| {sum('proofs' in w for w in works)} |")
            if targets[gid]:
                chapter.extend(group_detail(g, "../", back))
        if any(targets[gid] for gid in section["groups"]):
            pages[f"library/{section['id']}.md"] = chapter
    lines += ["", '<a id="routes"></a>', "", "## 跨体系对读", "",
              "这些路线提供共同的检验情境。先各自重构，再讨论概念能否对齐。", ""]
    for route in routes:
        links = " → ".join(f"[{units[i]['title']}]({unit_links[i]})" for i in route["units"])
        lines += [f"### {route['name']}", "", links, "", route["test"], ""]
    lines += ["## 首批体系的选读详情", "",
              "首批体系保留原有页内链接。其他体系的详情按分区分册，点击上表中的书名即可跳到选读位置。", ""]
    for gid in ORDER:
        lines.extend(group_detail(by_id[gid], "", "#哲学原典研究总览"))
    lines += ["---", "", "请修改[书目](catalog)、[分区](research/sections.json)或[对读路线](research/routes.json)，"
              "再运行 `python scripts/phi.py build` 更新本页。", ""]
    pages["LIBRARY.md"] = lines
    return {path: "\n".join(body) for path, body in pages.items()}


def views(data, root=ROOT, rows=None):
    groups, units, routes = data
    if rows is None:
        rows = read_findings(units, root)
    sections = sections_for(groups, root)
    payload = {"groups": groups, "routes": routes, "stages": STAGES, "repo": REPO,
               "firstRead": FIRST_READ,
               "instructions": INSTRUCTIONS, "actions": ACTIONS, "question": QUESTION,
               "paperInstructions": PAPER_INSTRUCTIONS, "paperActions": PAPER_ACTIONS,
               "findings": rows, "counts": counts(rows), "verdicts": VERDICTS,
               "arguments": {u: argument_text(w) for u, w in units.items() if "argument" in w},
               "checks": {u: review_text(w, rows) for u, w in units.items() if "study" in w},
               "rechecks": {u: reason for u, w in units.items() if (reason := recheck_reason(w))},
               "locate": argument_text({}),
               "sections": sections, "access": ACCESS}
    template = (root / "templates/library.html").read_text(encoding="utf-8")
    require(template.count("<!--CATALOG-->") == 1, "模板需要唯一的数据位置")
    encoded = json.dumps(payload, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
    chapters = read_json(root / "research/mozi-chapters.json")
    topics = next(g["works"] for g in groups if g["id"] == "mozi")
    corpus = read_json(root / "research/hume-corpus.json")
    hume_counts = counts([r for r in rows if units[r["unit"]]["author"] == "休谟"])
    return {**markdown(groups, units, routes, sections, rows),
            "research/hume-corpus.md": hume.markdown(
                hume.overview(units.values(), corpus), corpus, hume_counts, STAGES),
            "research/mozi.md": mozi.markdown(mozi.overview(topics, chapters), chapters, STAGES),
            "site/index.html": template.replace("<!--CATALOG-->", encoded)}
