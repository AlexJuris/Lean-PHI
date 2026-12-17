"""Regression checks for the original-inference instructions and progress ledger."""
import json
from pathlib import Path
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import library
import method
import phi
import worker


class LogicProgress(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        (self.root / "research").mkdir()
        self.ledger = self.root / "research/findings.json"
        unit = dict(id="source-step", study="studies/example.md", url="https://example.org",
                    stage="formal", verdict="不能推出",
                    proofs={"LeanPhi/Example.lean": ["witness", "other", "helper"]})
        self.data = ([dict(id="source", works=[unit]), dict(id="other", works=[])],
                     {unit["id"]: unit}, [])
        self.row = dict(id="step-1", unit=unit["id"], location="§1", step="P → C",
                        scope="一次推断", gap="前提不能排除反例", implicit=["H"],
                        counterexamples=["LeanPhi/Example.lean#witness", "LeanPhi/Example.lean#other"])

    def report(self, rows, group=None):
        self.ledger.write_text(json.dumps(rows), encoding="utf-8")
        return phi.progress(self.data, group, self.root)

    def test_one_step_two_models_no_count_for_helper_theorems(self):
        r = self.report([self.row], "source")
        self.assertEqual(r["counts"], {"可定位的论证缺口": 1, "机验反例": 2, "未经证明的隐含前提": 1})
        self.assertEqual(r["findings"][0]["study"], "studies/example.md")
        self.assertEqual(sum(self.report([self.row], "other")["counts"].values()), 0)
        with self.assertRaises(ValueError):
            self.report([], "unknown")

    def test_author_exception_has_no_gap(self):
        self.data[1]["source-step"]["verdict"] = "作者自举反例"
        row = dict(self.row, counterexamples=["LeanPhi/Example.lean#witness"])
        del row["implicit"], row["gap"]
        self.assertEqual(list(self.report([row])["counts"].values()), [0, 1, 0])
        with self.assertRaises(ValueError):
            self.report([self.row])

    def test_rejects_unverified_and_duplicate_entries(self):
        for updates in [dict(location=""), dict(counterexamples=["LeanPhi/Example.lean#missing"]),
                        dict(counterexamples=["LeanPhi/Other.lean#witness"]), dict(unit="missing")]:
            with self.subTest(updates=updates), self.assertRaises(ValueError):
                self.report([dict(self.row, **updates)])
        for second in [dict(self.row, id="same-step"),
                       dict(self.row, id="same-model", step="Q → C", implicit=["J"]),
                       dict(self.row, id="same-premise", step="Q → C",
                            counterexamples=["LeanPhi/Example.lean#helper"])]:
            with self.subTest(second=second["id"]), self.assertRaises(ValueError):
                self.report([self.row, second])

    def test_repair_is_optional_and_separate(self):
        w = dict(id="example", stage="source", question="P → C?", url="https://example.org")
        reply = {k: "文本分析" for k in worker.FIELDS}
        reply.update(status="draft", lean="", repair="")
        folder = self.root / "draft"
        worker.collect(w, "", folder, lambda _: reply)
        self.assertNotIn(worker.FIELDS["repair"], (folder / "draft.md").read_text(encoding="utf-8"))

    def test_same_five_steps_in_docs_cli_and_html(self):
        data = library.load()
        views = library.views(data)
        reader = json.loads(views["site/index.html"].split('id="data">')[1].split("</script>")[0])
        self.assertEqual(reader["instructions"], method.INSTRUCTIONS)
        self.assertEqual(reader["counts"], phi.progress(data)["counts"])
        unit = worker.queue(data[0])[0]
        self.assertIn(method.INSTRUCTIONS, worker.brief(unit))
        self.assertIn(method.INSTRUCTIONS, worker.draft_prompt(unit))
        for filename in ["AGENTS.md", "README.md", "research/README.md"]:
            doc = (ROOT / filename).read_text(encoding="utf-8")
            self.assertIn(method.QUESTION, doc)
            for number, step in enumerate(method.STEPS, 1):
                self.assertIn(f"{number}. {step}", doc)


if __name__ == "__main__":
    unittest.main()
