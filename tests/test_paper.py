"""Check the paper brief, candidate format, and the two published steps offline."""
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


class Paper(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = library.load()
        cls.unit = cls.data[1]["analytic-nencha-criteria"]

    def test_paper_brief_and_offline_instructions(self):
        page = library.views(self.data)["site/index.html"]
        reader = json.loads(page.split('id="data">')[1].split("</script>")[0])
        self.assertEqual(reader["paperInstructions"], method.PAPER_INSTRUCTIONS)
        self.assertEqual(reader["paperActions"], method.PAPER_ACTIONS)
        for stage, action in method.PAPER_ACTIONS.items():
            prompt = worker.draft_prompt(dict(self.unit, stage=stage))
            self.assertIn(method.PAPER_INSTRUCTIONS, prompt)
            self.assertIn(action, prompt)
            self.assertNotIn(method.STEPS[-1], prompt)
            self.assertNotIn('"repair"', prompt)
            self.assertNotIn('"implicit"', prompt)

    def test_paper_schema_rejects_extra_material(self):
        fields = worker.draft_fields(self.unit)
        schema = worker.draft_schema(fields)
        self.assertNotIn("repair", schema["properties"])
        self.assertNotIn("implicit", schema["properties"])
        self.assertIn("repair", worker.draft_fields({}))
        reply = dict.fromkeys(fields, "检验")
        reply.update(status="draft", lean="")
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "draft"
            for field in ("repair", "implicit"):
                with self.assertRaises(ValueError):
                    worker.collect(self.unit, "", path, lambda _: {**reply, field: "额外内容"})
            self.assertEqual(worker.collect(self.unit, "", path, lambda _: reply), "draft")

    def test_distinct_steps_and_single_counterexample(self):
        paper = ["analytic-nencha", "analytic-nencha-criteria"]
        for uid in paper:
            unit = self.data[1][uid]
            self.assertIs(unit["paper"], True)
            records = library.read_json(ROOT / "research/steps" / (uid + ".json"))
            self.assertEqual(records[0]["tests"][0]["result"], unit["verdict"])
            for row in records[0]["tests"]:
                if "ref" in row:
                    path, name = row["ref"].split("#")
                    self.assertIn(name, unit["proofs"][path])
        findings = [r for r in library.read_findings(self.data[1]) if r["unit"] in paper]
        self.assertEqual([(r["id"], r.get("implicit", []), r["counterexamples"]) for r in findings],
                         [("nencha-alpha-criterion", [],
                           ["LeanPhi/Nencha/Criteria.lean#criterionCounterexample"])])
