"""Test attribution, withdrawn findings, and evidence in follow-up tasks."""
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


class Attribution(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        (self.root / "research").mkdir()
        self.ledger = self.root / "research/findings.json"
        item = dict(id="g-target", case="T1", title="甲", stage="formal", verdict="不能推出",
                    summary="只限甲段", study="studies/test.md", url="https://example.org",
                    proofs={"LeanPhi/Test.lean": ["witness"]})
        other = dict(item, id="g-other", case="T2", verdict="作者已反驳", summary="乙段否定该步")
        unopened = dict(id="g-source", stage="source")
        outside = dict(item, id="h-outside", case="T3", verdict="读者追问")
        groups = [dict(id="g", works=[item, other, unopened]), dict(id="h", works=[outside])]
        self.data = groups, {w["id"]: w for g in groups for w in g["works"]}, []
        self.row = dict(id="target-1", unit=item["id"], step="P → C", location="甲段",
                        gap="没有排除例外", scope="量词取全称", counterexamples=["LeanPhi/Test.lean#witness"])
        self.ledger.write_text(json.dumps([self.row]), encoding="utf-8")

    def test_proof_is_not_enough_to_count_a_rejected_or_added_inference(self):
        self.data[1]["g-target"].pop("verdict")
        with self.assertRaisesRegex(ValueError, "判定"):
            phi.progress(self.data, root=self.root)
        for verdict in ("作者已反驳", "读者追问", "尚未判定", "可推出"):
            self.data[1]["g-target"]["verdict"] = verdict
            with self.subTest(verdict=verdict), self.assertRaisesRegex(ValueError, "判定"):
                phi.progress(self.data, root=self.root)

    def test_audit_distinguishes_no_finding_from_no_study(self):
        report = phi.progress(self.data, "g", self.root, audit=True)
        self.assertEqual([w["case"] for w in report["studies"]], ["T1", "T2"])
        target, other = report["studies"]
        self.assertEqual(target["counts"], report["counts"])
        self.assertEqual(target["findings"], ["target-1"])
        self.assertEqual(other["verdict"], "作者已反驳")
        self.assertEqual(other["counts"], library.counts([]))
        self.assertNotIn("studies", phi.progress(self.data, "g", self.root))
        self.ledger.write_text("[]", encoding="utf-8")
        self.data[1]["g-target"]["verdict"] = "可推出"
        withdrawn = phi.progress(self.data, "g", self.root, audit=True)
        self.assertEqual(withdrawn["counts"], library.counts([]))
        self.assertEqual(withdrawn["studies"][0]["findings"], [])
        self.assertEqual(withdrawn["studies"][0]["verdict"], "可推出")

    def test_witness_already_counted_elsewhere_is_linked_only(self):
        report = phi.progress(self.data, "h", self.root, audit=True)
        study = report["studies"][0]
        self.assertEqual(report["counts"], library.counts([]))
        self.assertEqual(study["findings"], [])
        self.assertEqual(study["shared"], [
            {"id": "target-1", "unit": "g-target", "ref": "LeanPhi/Test.lean#witness"}])
        self.assertEqual(phi.progress(self.data, root=self.root)["counts"], library.counts([self.row]))

    def test_review_includes_scope_without_leaking_other_cases(self):
        w = self.data[1]["g-target"]
        rows = [self.row, dict(self.row, id="other-step", unit="h-outside", scope="不相关的限定",
                               counterexamples=["LeanPhi/Test.lean#different"])]
        prompt = method.review_text(w, rows)
        for text in ("target-1", "甲段", "量词取全称", "LeanPhi/Test.lean#witness", "没有排除例外"):
            self.assertIn(text, prompt)
        self.assertNotIn("不相关的限定", prompt)
        other = dict(self.data[1]["g-other"], proofs={})
        self.assertNotIn("target-1", method.review_text(other, rows))

    def test_offline_and_cli_use_the_same_review_material(self):
        data = library.load()
        rows = library.read_findings(data[1])
        html = library.views(data, rows=rows)["site/index.html"]
        page = json.loads(html.split('id="data">')[1].split("</script>")[0])
        for uid in {r["unit"] for r in rows} | {"aristotle-interpretation", "aristotle-prior"}:
            w = data[1][uid]
            material = method.review_text(w, rows)
            with self.subTest(unit=uid):
                self.assertTrue(material)
                self.assertEqual(material, page["checks"][uid])
                self.assertNotIn(material, method.first_read(w)["prompt"])
                if w["stage"] in method.ACTIONS:
                    self.assertIn(material, worker.brief(w))


if __name__ == "__main__":
    unittest.main()
