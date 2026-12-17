"""Lean-PHI: python scripts/phi.py progress | next | run | build | check | advance | verify."""
from __future__ import annotations

import argparse
import json
import subprocess
import sys
from pathlib import Path

import hume
import mozi
from library import (ROOT, STAGES, by_author, check_unit, counts, load, read_findings,
                     read_json, require, stage_counts, views)
from method import first_read, shared_evidence
from worker import ACTIONS, attempt, brief, collect, draft_dir, draft_prompt, queue


def write(path: Path, content: str):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8", newline="\n")


def sync(data, update=False, root=ROOT):
    rows = read_findings(data[1], root)
    for name, text in views(data, root, rows).items():
        path = root / name
        if update:
            write(path, text)
        else:
            require(path.exists() and path.read_bytes() == text.encode(),
                    f"{name} 未同步，请运行 python scripts/phi.py build")
    groups, units, routes = data
    print(" · ".join(f"{label} {n}" for label, n in counts(rows).items()))
    print(f"{len(groups)} 个体系 · {len(units)} 个单元 · {len(routes)} 条对读路线")
    print(" · ".join(f"{label} {sum(w['stage'] == key for w in units.values())}"
                     for key, label in STAGES.items()))


def check_declarations(units, root=ROOT):
    """Look up the actual theorem and its defining module after building LeanPhi."""
    pairs = []
    for unit in units.values():
        for path, names in unit.get("proofs", {}).items():
            module = path.removesuffix(".lean").replace("/", ".")
            pairs.extend(f'("{module}", "{module}.{name}")' for name in names)
    source = """import Lean.Elab.BuiltinEvalCommand
import LeanPhi
open Lean
run_cmd do
  let env ← getEnv
  let targets : List (String × String) := [TARGETS]
  for (m, n) in targets do
    let some idx := env.getModuleIdxFor? n.toName
      | throwError m!"Missing catalogue declaration: {n}"
    unless env.header.moduleNames[idx.toNat]! == m.toName &&
        (env.find? n.toName).any (·.isTheorem) do
      throwError m!"Not a theorem of {m}: {n}"
  logInfo m!"PASS: {targets.length} catalogue theorem references"
""".replace("TARGETS", ",\n    ".join(pairs))
    subprocess.run(["lake", "env", "lean", "--stdin"], input=source.encode(), cwd=root, check=True)


def verify(root=ROOT, units=None):
    for cmd in (["lake", "env", "lean", "--version"], ["lake", "build"],
                ["lake", "env", "lean", "Audit.lean"], ["lake", "env", "leanchecker", "-v", "LeanPhi"]):
        print("+", *cmd, flush=True)
        subprocess.run(cmd, cwd=root, check=True)
    check_declarations(units if units is not None else load(root)[1], root)


def advance(data, uid, study=None, proofs=None, review=None, root=ROOT):
    groups, units, _ = data
    require(uid in units, f"未知单元 {uid}")
    old = units[uid]
    unit = dict(old)
    group = next(g for g in groups if old in g["works"])
    path = root / "catalog" / (group["id"] + ".json")
    original = path.read_bytes()
    require(json.loads(original) == group, "书目已被修改，请重新读取")
    if old["stage"] == "source" and study and not proofs and not review:
        unit.update(stage="text", study=study)
    elif old["stage"] == "text" and proofs and not study and not review:
        mapping = {}
        for item in proofs:
            file, sep, names = item.partition("#")
            require(sep and file not in mapping, "每个模块只填一次 --proof LeanPhi/File.lean#thm1,thm2")
            mapping[file] = names.split(",")
        unit.update(stage="formal", proofs=mapping)
    elif old["stage"] == "formal" and review and not study and not proofs:
        unit.update(stage="reviewed", review=review)
    else:
        raise ValueError(f"{uid} 当前为 {STAGES[old['stage']]}，只允许逐步登记笔记、证明、复核记录")
    check_unit(root, group["id"], unit)
    if "proofs" in unit:
        verify(root, {**units, uid: unit})
    require(path.read_bytes() == original, "验证期间书目发生变化，已停止登记")
    old.update(unit)
    # Render first so invalid input or a missing template cannot partially register an entry.
    outputs = views(data, root)
    write(path, json.dumps(group, ensure_ascii=False, indent=2) + "\n")
    for name, output in outputs.items():
        write(root / name, output)
    print(uid, "→", STAGES[unit["stage"]])


def select_groups(groups, group=None, author=None):
    if group:
        groups = [g for g in groups if g["id"] == group]
        require(groups, f"未知体系 {group}")
    return by_author(groups, author) if author is not None else groups


def dispatch(args, data, root=ROOT):
    groups = select_groups(data[0], args.group, getattr(args, "author", None))
    require(1 <= args.limit <= 20, "每批限 1–20 项")
    recheck = getattr(args, "recheck", False)
    require(not (recheck and args.stage == "source"), "回查限已有研读笔记的单元，请去掉 --stage source")
    candidates = queue(groups, args.group, args.id, args.stage, recheck=recheck)
    if args.id:
        require(candidates, "编号不存在、已复核或与筛选条件不符")
    if args.command == "next":
        picked = [first_read(w) if getattr(args, "first_read", False) else dict(w, prompt=brief(w, root))
                  for w in candidates[:args.limit]]
        if args.json:
            print(json.dumps(picked, ensure_ascii=False, indent=2))
        else:
            print("\n\n".join(w["prompt"] for w in picked) or "没有待处理单元")
        return
    require(not args.retry or args.id, "--retry 需明确指定 --id")
    count = 0
    for w in candidates:
        prompt = draft_prompt(w, root)
        folder, state = attempt(draft_dir(w, prompt, root), args.retry)
        if state:
            if args.id:
                print(state, "，跳过", folder)
            continue
        print(w["id"], STAGES[w["stage"]], folder, flush=True)
        if args.execute:
            print(collect(w, prompt, folder), folder / "draft.md")
        count += 1
        if count == args.limit:
            break
    if not count:
        print("没有新的候选任务")
    elif not args.execute:
        print("仅预览。加 --execute 将调用本机 Codex CLI。")


def progress(data, group=None, root=ROOT, audit=False, author=None):
    groups, units, _ = data
    all_rows = rows = read_findings(units, root)
    if group or author is not None:
        groups = select_groups(groups, group, author)
        units = {w["id"]: w for g in groups for w in g["works"]}
        rows = [r for r in rows if r["unit"] in units]
    result = {"counts": counts(rows), "findings": [
        dict(r, study=units[r["unit"]]["study"], url=units[r["unit"]]["url"],
             stage=units[r["unit"]]["stage"]) for r in rows]}
    if author is not None:
        result.update(author=author, total=len(units), stages=stage_counts(units.values()))
        if audit:
            result["pending"] = [dict(w, group=g["id"]) for g in groups
                                 for w in g["works"] if w["stage"] == "source"]
    if group == "hume" or author == "休谟":
        result["corpus"] = hume.overview(units.values(), read_json(root / "research/hume-corpus.json"))
    if (group or author) and len(groups) == 1 and groups[0]["id"] == "mozi":
        result["research"] = mozi.overview(units.values(), read_json(root / "research/mozi-chapters.json"))
    if audit:
        by_unit = {}
        for row in rows:
            by_unit.setdefault(row["unit"], []).append(row)
        result["studies"] = []
        for uid, w in units.items():
            if "study" not in w:
                continue
            own = by_unit.get(uid, [])
            fields = ("id", "case", "title", "location", "question", "argument",
                      "study", "stage", "verdict", "summary")
            summary = {key: w[key] for key in fields if key in w}
            summary.update(findings=[r["id"] for r in own], counts=counts(own),
                           shared=shared_evidence(w, all_rows))
            result["studies"].append(summary)
    return result


def main():
    ap = argparse.ArgumentParser(description="Lean-PHI 原典研究")
    commands = ap.add_subparsers(dest="command", required=True)
    report = commands.add_parser("progress", help="按原文步骤列出三项指标和证据")
    report.add_argument("--group", help="体系编号，如 hume")
    report.add_argument("--author", help="精确匹配作者署名，跨体系统计。加 --audit 查看待校读问题与已有研究")
    report.add_argument("--audit", action="store_true", help="同时核对全部已有笔记的判定与计数，包括未计入发现的案例")
    report.add_argument("--json", action="store_true")
    for name, help_text in [("build", "生成书目和离线页"), ("check", "离线检查数据与生成物"),
                            ("evidence", "构建后核查目录定理的声明与来源模块"),
                            ("verify", "检查书目并执行 Lean 全部复验")]:
        commands.add_parser(name, help=help_text)
    for name, label in [("next", "输出 AI 任务书"), ("run", "预览或批量生成待复核草稿")]:
        p = commands.add_parser(name, help=label)
        p.add_argument("--id", help="单元编号或案例编号")
        p.add_argument("--group", help="体系编号，如 kant")
        p.add_argument("--author", help="按作者署名精确筛选，如亚里士多德")
        p.add_argument("--stage", choices=list(ACTIONS))
        p.add_argument("--recheck", action="store_true", help="回查有笔记而目录判定缺失或尚未判定的单元")
        p.add_argument("--limit", type=int, default=1)
        if name == "run":
            p.add_argument("--execute", action="store_true", help="调用本机 Codex CLI，仅生成候选稿")
            p.add_argument("--retry", action="store_true", help="为指定单元另开一份候选稿，保留旧稿")
        else:
            p.add_argument("--first-read", action="store_true", help="只给原典定位与初读要求，隐藏旧问题、判定和证明")
            p.add_argument("--json", action="store_true")
    adv = commands.add_parser("advance", help="逐阶段登记已检查的成果")
    adv.add_argument("--id", required=True, help="单元编号")
    action = adv.add_mutually_exclusive_group(required=True)
    action.add_argument("--study")
    action.add_argument("--proof", action="append", help="LeanPhi/File.lean#thm1,thm2，可重复")
    action.add_argument("--review")
    args = ap.parse_args()
    data = load()
    if args.command == "progress":
        result = progress(data, args.group, audit=args.audit, author=args.author)
        if args.json:
            print(json.dumps(result, ensure_ascii=False, indent=2))
        else:
            print(" · ".join(f"{label} {n}" for label, n in result["counts"].items()))
            if "author" in result:
                print(f"{result['author']} · {result['total']} 个选读单元 · " +
                      " · ".join(f"{STAGES[k]} {n}" for k, n in result["stages"].items()))
            if "corpus" in result:
                print(hume.summary(result["corpus"]))
                print("篇章与研究内容见 research/hume-corpus.md 和 research/hume.md")
            if "research" in result:
                info = result["research"]
                print("\n《墨子》研究内容与待办 · research/mozi.md")
                print("\n".join(mozi.summary(info)))
                topics = info["topics"]
                if args.audit:
                    topics = [] if "pending" in result else [t for t in topics if t["stage"] == "source"]
                for topic in sorted(topics, key=lambda w: ("study" in w, "argument" not in w)):
                    label = topic.get("case", topic["id"])
                    stage = STAGES[topic["stage"]]
                    print(f"\n{label} · 《{topic['chapter']}》 · {stage}　{topic['question']}")
                    if "study" in topic:
                        print(topic.get("verdict", "见笔记"), topic.get("summary", topic["study"]))
                    else:
                        print("检验办法　" + topic["test"])
            for r in result["findings"]:
                print(f"\n{r['id']} · {r['location']} · {STAGES[r['stage']]}\n{r['step']}")
                if "gap" in r:
                    print("缺口　" + r["gap"])
                for ref in r.get("counterexamples", []):
                    print("反例　" + ref)
                for premise in r.get("implicit", []):
                    print("隐含前提　" + premise)
                print(f"{r['scope']}\n{r['study']} · {r['url']}")
            if args.audit:
                print("\n逐篇核对（缺口 / 反例 / 隐含前提）。零项表示本单元未单独计数，不能据此判定推断有效。")
                for w in result["studies"]:
                    numbers = " / ".join(map(str, w["counts"].values()))
                    refs = "、".join(w["findings"]) or "本单元未单独计数"
                    print(f"\n{w.get('case', w['id'])} · {w.get('verdict', '目录未列判定')} · {numbers} · {refs}")
                    print(f"《{w['title']}》{w['location']}\n{w['question']}")
                    for link in w["shared"]:
                        print(f"证据 {link['ref']} 已计入 {link['unit']} 的 {link['id']}。")
                    if "summary" in w:
                        print(w["summary"])
                    print(f"{w['study']} · {STAGES[w['stage']]}")
                if result.get("pending"):
                    print("\n待校读的研究内容（问题与检验建议，尚无判定）")
                    for w in result["pending"]:
                        print(f"\n{w.get('case', w['id'])} · 《{w['title']}》{w['location']}")
                        print(f"{w['question']}\n{w['test']}\n{w['url']}")
    elif args.command == "advance":
        advance(data, args.id, args.study, args.proof, args.review)
    elif args.command in ("next", "run"):
        dispatch(args, data)
    elif args.command == "evidence":
        check_declarations(data[1])
    else:
        sync(data, args.command == "build")
        if args.command == "verify":
            verify()


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    try:
        main()
    except (KeyError, ValueError, TypeError, OSError, subprocess.SubprocessError) as exc:
        sys.exit(f"研究工具停止：{exc}")
