"""Offline, deterministic catalogue, evidence checks and reader views."""
from __future__ import annotations

import json
import re
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
ORDER = "spinoza mozi names descartes aristotle kant hume madhyamaka daoism hegel marx".split()
STAGES = {"source": "待校读", "text": "待形式化", "formal": "待独立复核", "reviewed": "已复核"}
ROLES = ("核心", "延伸", "对读")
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
    allowed = set(keys + "terms case issue study proofs review book summary".split())
    require(set(w) <= allowed, f"{uid} 未知字段 {set(w) - allowed}")
    for field in ("book", "summary"):
        if field in w:
            require(isinstance(w[field], str) and w[field].strip(), f"{uid} 缺少 {field}")
    require("summary" not in w or "study" in w, f"{uid} 结论需要研读笔记")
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
                require(re.fullmatch(r"[\w']+", name), f"{uid} 定理名无效")
                for pattern in [r"^theorem\s+{}(?=\s|:)", r"^#print\s+axioms\s+{}\s*$"]:
                    require(re.search(pattern.format(re.escape(name)), src, re.M),
                            f"{uid} 缺定理或 #print axioms：{path} / {name}")


def load(root=ROOT):
    paths = {p.stem: p for p in (root / "catalog").glob("*.json")}
    require(set(ORDER) <= paths.keys(), f"缺少体系 {set(ORDER) - paths.keys()}")
    groups, units, cases = [], {}, set()
    for gid in ORDER + sorted(paths.keys() - set(ORDER)):
        group = read_json(paths[gid])
        require(re.fullmatch("[a-z][a-z0-9-]*", gid) and group["id"] == gid, f"体系编号错误 {gid}")
        for field in ("difficulty", "potential"):
            n = group[field]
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


def markdown(groups, units, routes):
    lines = ["# 哲学原典研究总览", "",
             "[首页](README.md) · [AI 研究指南](research/README.md) · [跨体系对读](#routes) · "
             "[离线检索页](site/index.html)（下载后用浏览器打开）", "",
             f"收录 **{len(groups)} 个体系、{len(units)} 个选读单元**。每个单元追踪一个问题，"
             "同一部书可有多条记录。星级沿用项目选题表，表示形式化难度与研究潜力的初步判断。", "",
             " · ".join(f"**{v}** {sum(w['stage'] == k for w in units.values())}"
                        for k, v in STAGES.items()), "",
             "进度仅指下列问题。有 Lean 证据的单元仍需核对解释。全库构建结果另见 "
             f"[CI]({REPO}/actions/workflows/lean.yml)。原文列可能链接译本，版本以各条注明为准。", "",
             "| 哲学体系 | 所选原典与对读篇目 | 形式化难度 | 研究潜力 | 单元 | 有 Lean 证据 |",
             "| --- | --- | --- | --- | ---: | ---: |"]
    for g in groups:
        works = g["works"]
        books = {}
        for w in works:
            book = w.get("book", w["title"].split("·")[0])
            books.setdefault(book, w["id"])
        links = "、".join(f"[《{book}》](#{ref})" for book, ref in books.items())
        lines.append(f"| [{g['name']}](#{g['id']}) | {links} | {'★'*g['difficulty']} "
                     f"| {'★'*g['potential']} | {len(works)} | {sum('proofs' in w for w in works)} |")
    lines += ["", '<a id="routes"></a>', "", "## 跨体系对读", "",
              "这些路线提供共同的检验情境。先各自重构，再讨论概念能否对齐。", ""]
    for route in routes:
        links = " → ".join(f"[{units[i]['title']}](#{i})" for i in route["units"])
        lines += [f"### {route['name']}", "", links, "", route["test"], ""]
    for g in groups:
        lines += [f'<a id="{g["id"]}"></a>', "", f"## {g['name']}", "", g["focus"], "",
                  f"[书目数据](catalog/{g['id']}.json) · [回到总览](#哲学原典研究总览)", ""]
        for w in g["works"]:
            issue = f" · [#{w['issue']}]({REPO}/issues/{w['issue']})" if "issue" in w else ""
            case = w.get("case", "")
            lines += [f'<a id="{w["id"]}"></a>', "",
                      f"### {case} 《{w['title']}》".replace("###  ", "### "), "",
                      f"`{w['id']}` · {w['role']} · **{STAGES[w['stage']]}**{issue}", "",
                      f"{w['author']} · [{w['edition']}](<{w['url']}>) · {w['location']}", "",
                      f"**{w['question']}**", "", w["test"], "", "关键词　" + "、".join(w["terms"]), ""]
            if "study" in w:
                if "summary" in w:
                    lines += ["**当前读法下的结果**　" + w["summary"], ""]
                links = [f"[研读笔记]({w['study']})"]
                for file, names in w.get("proofs", {}).items():
                    links.append(f"[{' / '.join(names)}]({file})")
                if "review" in w:
                    links.append(f"[复核记录]({w['review']})")
                lines += [" · ".join(links), ""]
    lines += ["---", "", "请修改 [catalog](catalog) 或 [对读路线](research/routes.json)，"
              "再运行 `python scripts/phi.py build` 更新本页。", ""]
    return "\n".join(lines)


def views(data, root=ROOT):
    groups, units, routes = data
    payload = {"groups": groups, "routes": routes, "stages": STAGES, "repo": REPO}
    template = (root / "templates/library.html").read_text(encoding="utf-8")
    require(template.count("<!--CATALOG-->") == 1, "模板需要唯一的数据位置")
    encoded = json.dumps(payload, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
    return {"LIBRARY.md": markdown(groups, units, routes),
            "site/index.html": template.replace("<!--CATALOG-->", encoded)}
