"""Regression checks for separating textual claims, research prompts and findings."""
import json
from pathlib import Path
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import library
import method
import worker


class InferenceQueue(unittest.TestCase):
    def setUp(self):
        self.item = dict(id="test-case", author="甲", title="篇名", role="核心", stage="source",
                         edition="第一版", location="第二段", url="https://example.org",
                         terms=["量词"], question="读者提出的问题", test="读者构造的例子")
        self.argument = dict(premises=["原段前提一", "原段前提二"], conclusion="原段结论")

    def test_priority_and_filter_keep_review_separate(self):
        def item(name, stage, with_step=True):
            row = dict(self.item, id=name, stage=stage)
            if with_step:
                row.update(argument=self.argument, role="延伸")
            return row
        groups = [dict(id="test", works=[
            item("review", "formal"), item("legacy", "text", False), item("open", "source"),
            item("draft", "text"), item("old", "source", False), item("done", "reviewed")])]
        self.assertEqual([w["id"] for w in worker.queue(groups)],
                         ["draft", "open", "legacy", "old", "review"])
        self.assertEqual(worker.queue(groups, uid="old")[0]["id"], "old")
        self.assertEqual(worker.queue(groups, stage="formal")[0]["id"], "review")

    def test_explicit_claim_precedes_the_readers_test(self):
        step = dict(self.item, argument=self.argument)
        library.check_unit(ROOT, "test", step)
        for prompt in (worker.brief(step), worker.draft_prompt(step)):
            fields = ["P1　原段前提一", "P2　原段前提二", "C　原段结论",
                      self.item["question"], self.item["test"]]
            offsets = [prompt.index(field) for field in fields]
            self.assertEqual(offsets, sorted(offsets))
        self.assertIn(method.argument_text({}), worker.brief(self.item))
        self.assertNotIn(self.item["test"], method.argument_text(step))

    def test_malformed_claim_and_unsupported_verdict(self):
        for arg in [None, {}, dict(premises=[], conclusion="结论"),
                    dict(premises=["P", "P"], conclusion="结论"),
                    dict(premises=["P"], conclusion=" "),
                    dict(self.argument, repair="H")]:
            with self.subTest(arg=arg), self.assertRaises(ValueError):
                library.check_unit(ROOT, "test", dict(self.item, argument=arg))
        with self.assertRaises(ValueError):
            library.check_unit(ROOT, "test", dict(self.item, verdict="不能推出"))

    def test_diagnostic_examples_cannot_inflate_the_ledger(self):
        row = dict(id="one", unit="test-case", location="第一段", step="前提到目标",
                   scope="读者例子", gap="误报", counterexamples=["LeanPhi/Test.lean#sample"])
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "research").mkdir()
            (root / "research/findings.json").write_text(json.dumps([row]), encoding="utf8")
            for label in ("读者追问", "可推出", "尚未判定", "作者已反驳"):
                unit = dict(self.item, verdict=label, stage="formal", study="studies/test.md",
                            proofs={"LeanPhi/Test.lean": ["sample"]})
                with self.subTest(label=label), self.assertRaisesRegex(ValueError, "单元判定"):
                    library.read_findings({unit["id"]: unit}, root)

    def test_generated_targets_match_both_interfaces(self):
        data = library.load()
        pages = library.views(data)
        reader = json.loads(pages["site/index.html"].split('id="data">')[1].split("</script>")[0])
        self.assertEqual(reader["verdicts"], list(method.VERDICTS))
        expected = {uid: method.argument_text(w) for uid, w in data[1].items() if "argument" in w}
        self.assertEqual(reader["arguments"], expected)
        self.assertEqual(reader["locate"], method.argument_text({}))
        for uid, text in expected.items():
            self.assertIn(text, worker.brief(data[1][uid]))
        for uid in ("mozi-feigong", "mozi-feiming-order"):
            item = data[1][uid]
            self.assertIn("- C　" + item["argument"]["conclusion"], pages["LIBRARY.md"])


if __name__ == "__main__":
    unittest.main()
