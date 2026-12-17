"""Trace each re-reading to its old case, new Lean declarations and review."""

import json
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPORT = ROOT / "research" / "descartes-reassessment.md"
CASES = {
    "D01A": ("epistemic", "DreamReply", "apparentOverlap", "warrantContrast"),
    "D03A": ("causes", "DependenceReply", "ungrounded", "grounded"),
    "D03B": ("causes", "CreationReply", "intermediary", "byCreation"),
    "D03C": ("causes", "EndowmentReply", "distinctRecipients", "afterTransfer"),
    "D06B": ("epistemic", "DivisionReply", "descriptions", "distinctReferents"),
    "D07A": ("otherbooks", "SpeechReply", "delayedSign", "noCapacity"),
    "D08A": ("otherbooks", "CollisionReply", "symmetricMinima", "division"),
    "D09A": ("otherbooks", "PracticeReply", "pairsNotAll", "generalPreparation"),
}


class ReassessmentTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        data = json.loads((ROOT / "catalog/descartes.json").read_text(encoding="utf-8"))
        cls.units = {unit["case"]: unit for unit in data["works"] if unit.get("case") in CASES}
        cls.report = REPORT.read_text(encoding="utf-8")

    def test_separate_readings_and_evidence(self):
        self.assertEqual(self.units.keys(), CASES.keys())
        for code, (review, module, negative, positive) in CASES.items():
            with self.subTest(case=code):
                unit = self.units[code]
                name = f"LeanPhi/Descartes/{module}.lean"
                source = (ROOT / name).read_text(encoding="utf-8")
                note = (ROOT / unit["study"]).read_text(encoding="utf-8")
                record = f"reviews/descartes/{review}.md"
                review_text = (ROOT / record).read_text(encoding="utf-8")
                self.assertIn(code, review_text)
                self.assertIn(name, review_text)
                self.assertIn(record, note)
                self.assertIn(name, note)
                self.assertIn(f"descartes-reassessment.md#{code.lower()}", note)
                self.assertIn(name, self.report)
                section = self.report.split(f'<a id="{code.lower()}"></a>')
                self.assertEqual(len(section), 2)
                section = section[1].split('<a id="')[0]
                self.assertIn(unit["study"], section)
                self.assertIn(record, section)
                for theorem in (negative, positive):
                    self.assertIn(theorem, unit["proofs"][name])
                    self.assertIn(theorem, section)
                self.assertNotRegex(source, r"(?m)^\s*import\s+LeanPhi\b")
                self.assertCountEqual(unit["proofs"][name], re.findall(r"^theorem (\w+)", source, re.M))
                self.assertGreater(len(unit["proofs"]), 1)

    def test_one_representative_per_retained_step(self):
        findings = json.loads((ROOT / "research/findings.json").read_text(encoding="utf-8"))
        ids = {w["id"]: code for code, w in self.units.items()}
        rows = [r for r in findings if r["unit"] in ids]
        self.assertCountEqual([ids[r["unit"]] for r in rows], ["D03A", "D03B", "D03C"])
        witnesses = {"D03A": "ungrounded", "D03B": "middleCounterexample",
                     "D03C": "distinctRecipients"}
        for row in rows:
            code = ids[row["unit"]]
            with self.subTest(case=code):
                self.assertTrue(row["gap"])
                self.assertEqual(len(row.get("implicit", [])), int(code != "D03A"))
                [witness] = row["counterexamples"]
                path, name = witness.split("#")
                self.assertEqual(name, witnesses[code])
                self.assertIn(name, self.units[code]["proofs"][path])

    def test_relative_links(self):
        files = [REPORT] + [ROOT / f"reviews/descartes/{review}.md"
                            for review in sorted({entry[0] for entry in CASES.values()})]
        for file in files:
            for link in re.findall(r"\]\(([^)]+)\)", file.read_text(encoding="utf-8")):
                if link.startswith(("<https://", "https://")):
                    continue
                rel, _, anchor = link.partition("#")
                dest = file.parent / rel if rel else file
                with self.subTest(file=file, link=link):
                    self.assertTrue(dest.is_file())
                    if anchor:
                        text = dest.read_text(encoding="utf-8")
                        if re.fullmatch(r"L\d+", anchor):
                            self.assertIn(int(anchor[1:]), range(1, len(text.splitlines()) + 1))
                        else:
                            self.assertIn(f'<a id="{anchor}">', text)
