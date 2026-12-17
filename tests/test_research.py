"""Offline tests. Use a temporary copy for all writes and never call an AI or Lean."""
import io
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import library
import phi
import worker


class Research(unittest.TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        for folder in ("catalog", "research", "templates", "studies", "LeanPhi", "reviews"):
            if (ROOT / folder).exists():
                shutil.copytree(ROOT / folder, self.root / folder)
        # Keep one controlled source task even after the real queue has been cleared.
        source = self.root / "catalog/mozi.json"
        group = library.read_json(source)
        example = dict(group["works"][0], id="mozi-test-only", stage="source")
        for key in ("study", "review", "proofs", "issue", "case", "summary", "verdict", "argument"):
            example.pop(key, None)
        group["works"].append(example)
        phi.write(source, json.dumps(group))
        self.data = library.load(self.root)
        self.groups, self.units, _ = self.data

    def test_roundtrip_and_drift(self):
        with patch("sys.stdout", new=io.StringIO()):
            phi.sync(self.data, True, self.root)
            phi.sync(library.load(self.root), False, self.root)
            phi.write(self.root / "LIBRARY.md", "stale")
            with self.assertRaisesRegex(ValueError, "未同步"):
                phi.sync(self.data, False, self.root)

    def test_reject_stale_routes_and_duplicates(self):
        path = self.root / "catalog/spinoza.json"
        g = self.groups[0]
        g["works"].append(g["works"][0])
        phi.write(path, json.dumps(g))
        with self.assertRaisesRegex(ValueError, "重复单元"):
            library.load(self.root)
        g["works"].pop()
        phi.write(path, json.dumps(g))
        self.data[2][0]["units"].append("missing")
        phi.write(self.root / "research/routes.json", json.dumps(self.data[2]))
        with self.assertRaisesRegex(ValueError, "对读引用缺失"):
            library.load(self.root)

    def test_section_coverage_and_anchors(self):
        pages = library.views(self.data, self.root)
        sections = library.sections_for(self.groups, self.root)
        by_id = {g["id"]: g for g in self.groups}
        for section in sections:
            for gid in section["groups"]:
                dest = "" if gid in library.ORDER else f"library/{section['id']}.md"
                self.assertIn(f"]({dest}#{gid})", pages["LIBRARY.md"])
                detail = pages[dest or "LIBRARY.md"]
                for uid in [gid, *(w["id"] for w in by_id[gid]["works"])]:
                    self.assertEqual(detail.count(f'<a id="{uid}"></a>'), 1, uid)
        for path, body in pages.items():
            if not path.endswith(".md"):
                continue
            for link, anchor in re.findall(r"\]\(([^()#\s:]*?)#([a-z0-9-]+)\)", body):
                target = ((self.root / path).parent / link).resolve() if link else self.root / path
                self.assertIn(f'<a id="{anchor}">', pages[target.relative_to(self.root).as_posix()])

    def test_missing_and_duplicate_sections(self):
        path = self.root / "research/sections.json"
        sections = library.read_json(path)
        group = sections[0]["groups"].pop()
        phi.write(path, json.dumps(sections))
        with self.assertRaisesRegex(ValueError, "分区与书目不符"):
            library.views(self.data, self.root)
        sections[0]["groups"].append(group)
        sections[1]["groups"].append(group)
        phi.write(path, json.dumps(sections))
        with self.assertRaisesRegex(ValueError, "重复分区"):
            library.views(self.data, self.root)

    def test_bibliographic_targets_require_text(self):
        w = self.units["mozi-test-only"]
        for access in ("record", "search"):
            entry = dict(w, access=access)
            library.check_unit(self.root, "mozi", entry)
            self.assertIn("书目入口不能作为原文证据", worker.brief(entry, self.root))
        with self.assertRaisesRegex(ValueError, "入口类型"):
            library.check_unit(self.root, "mozi", dict(w, access="invalid"))

    def test_missing_proof_and_unsafe_paths(self):
        unit = dict(self.units["spinoza-ethics"])
        for extra in [dict(study="studies/../AGENTS.md"), dict(proofs={}),
                      dict(proofs={"LeanPhi/Spinoza/RestrictedThrough.lean": ["madeUp"]}),
                      dict(stage="reviewed"), dict(stage="source"), dict(url="javascript:void(0)")]:
            with self.subTest(extra=extra), self.assertRaises(ValueError):
                library.check_unit(self.root, "spinoza", dict(unit, **extra))

    def test_offline_html_data_cannot_end_script(self):
        untrusted = "</script><script>alert(1)</script>"
        self.groups[0]["focus"] = untrusted
        html = library.views(self.data, self.root)["site/index.html"]
        self.assertNotIn(untrusted, html)
        body = html.split('id="data">')[1].split("</script>")[0]
        self.assertEqual(json.loads(body)["groups"][0]["focus"], untrusted)

    def test_filter_and_brief(self):
        self.units["names-white-horse"]["stage"] = "formal"
        picked = worker.queue(self.groups, gid="names", uid="N01")
        self.assertEqual([w["id"] for w in picked], ["names-white-horse"])
        prompt = worker.brief(picked[0], self.root)
        for token in ("allStocksIff", picked[0]["url"]):
            self.assertIn(token, prompt)
        self.assertFalse(worker.queue(self.groups, gid="mozi", uid="N01"))
        picked[0]["stage"] = "reviewed"
        self.assertFalse(worker.queue(self.groups, uid="N01"))

    def test_proof_scope_and_dependency_change_the_prompt(self):
        w = dict(self.units["spinoza-ethics"], stage="formal")
        before = worker.draft_prompt(w, self.root)
        self.assertIn("structure Reading", before)
        w["proofs"] = {"LeanPhi/Spinoza/RestrictedThrough.lean": ["separation"]}
        after = worker.draft_prompt(w, self.root)
        self.assertNotEqual(worker.draft_dir(w, before), worker.draft_dir(w, after))
        self.assertIn("里的 separation", after)

    def test_three_stages_and_failure_before_registration(self):
        unit = self.units["mozi-test-only"]
        uid = unit["id"]
        phi.write(self.root / "studies/new.md", "示例文本")
        phi.write(self.root / "LeanPhi/Example.lean", "theorem ok : True := trivial\n#print axioms ok\n")
        phi.write(self.root / "reviews/new.md", "示例记录")
        proofs = ["LeanPhi/Example.lean#ok"]
        with self.assertRaises(ValueError):
            phi.advance(self.data, uid, proofs=proofs, root=self.root)
        with patch("sys.stdout", new=io.StringIO()):
            phi.advance(self.data, uid, study="studies/new.md", root=self.root)
            with patch("phi.verify", side_effect=subprocess.CalledProcessError(1, "lake")):
                with self.assertRaises(subprocess.CalledProcessError):
                    phi.advance(self.data, uid, proofs=proofs, root=self.root)
            self.assertEqual(library.load(self.root)[1][uid]["stage"], "text")
            with patch("phi.verify") as check:
                phi.advance(self.data, uid, proofs=proofs, root=self.root)
                phi.advance(self.data, uid, review="reviews/new.md", root=self.root)
                self.assertEqual(check.call_count, 2)
            self.assertEqual(library.load(self.root)[1][uid]["stage"], "reviewed")
            phi.sync(library.load(self.root), False, self.root)

    def test_lean_fail_fast(self):
        with patch("sys.stdout", new=io.StringIO()), patch("phi.subprocess.run") as run:
            run.side_effect = [None, subprocess.CalledProcessError(1, "build")]
            with self.assertRaises(subprocess.CalledProcessError):
                phi.verify(self.root)
            self.assertEqual(run.call_count, 2)

    def test_no_model_in_preview_and_resume(self):
        w = worker.queue(self.groups, stage="source")[0]
        args = SimpleNamespace(command="run", group=None, stage="source", id=w["id"], limit=1,
                               execute=False, retry=False)
        prompt = worker.draft_prompt(w, self.root)
        folder = worker.draft_dir(w, prompt, self.root)
        with patch("sys.stdout", new=io.StringIO()), patch("phi.collect") as model:
            phi.dispatch(args, self.data, self.root)
            model.assert_not_called()
            self.assertFalse(folder.exists())
            with self.assertRaises(ValueError):
                worker.collect(w, prompt, folder, lambda p: {})
            self.assertFalse(folder.exists())
            result = {k: "" for k in worker.FIELDS}
            result.update(status="blocked", limits="无法核对")
            worker.collect(w, prompt, folder, lambda p: result)
            args.execute = True
            phi.dispatch(args, self.data, self.root)
            model.assert_not_called()
            self.assertIn("受阻", (folder / "draft.md").read_text(encoding="utf-8"))
            self.assertEqual(worker.attempt(folder)[1], "受阻")
            args.retry = True
            phi.dispatch(args, self.data, self.root)
            model.assert_called_once()
            self.assertNotEqual(model.call_args.args[2], folder)
            self.assertEqual(library.load(self.root)[1][w["id"]]["stage"], "source")
            self.assertNotEqual(folder, worker.draft_dir(w, prompt+" v2", self.root))


if __name__ == "__main__":
    unittest.main()
