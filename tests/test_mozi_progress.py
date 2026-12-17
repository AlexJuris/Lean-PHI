"""Check Mozi coverage without treating question counts as chapter counts."""
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import library
import mozi
import phi


class MoziProgress(unittest.TestCase):
    def setUp(self):
        self.sections = library.read_json(ROOT / "research/mozi-chapters.json")

    def test_chapters_and_questions_are_independent(self):
        works = [
            dict(id="a", chapter="小取", stage="formal", study="a.md"),
            dict(id="b", chapter="小取", stage="reviewed", study="b.md"),
            dict(id="c", chapter="小取", stage="source"),
            dict(id="d", chapter="经上", stage="source"),
            dict(id="e", chapter="经下", stage="text", study="e.md"),
        ]
        report = mozi.overview(works, self.sections)
        self.assertCountEqual(report["chapters"]["studied"], ["小取", "经下"])
        self.assertEqual(report["chapters"]["queued"], ["经上"])
        self.assertEqual(len(report["chapters"]["unassigned"]), 50)
        self.assertEqual(report["stages"], dict(formal=1, reviewed=1, text=1, source=2))
        works[2].update(stage="text", study="c.md")
        after = mozi.overview(works, self.sections)
        self.assertEqual(after["chapters"], report["chapters"])
        self.assertEqual(after["stages"]["source"], 1)

    def test_invalid_chapters_cannot_inflate_coverage(self):
        with self.assertRaisesRegex(ValueError, "主篇名"):
            mozi.overview([dict(id="x", chapter="墨经", stage="source")], self.sections)
        names = next(iter(self.sections.values()))
        names[0] = names[1]
        with self.assertRaisesRegex(ValueError, "53"):
            mozi.overview([], self.sections)

    def test_written_and_cli_content_match(self):
        data = library.load()
        report = phi.progress(data, "mozi")
        pages = library.views(data)
        page = pages["research/mozi.md"]
        info = report["research"]
        by_author = phi.progress(data, author="墨家", audit=True)
        self.assertEqual(info, by_author["research"])
        self.assertEqual(info["stages"], by_author["stages"])
        self.assertEqual(info["stages"]["source"], len(by_author["pending"]))
        self.assertIn("research/mozi.md", pages["LIBRARY.md"])
        self.assertEqual(len(info["topics"]), sum(info["stages"].values()))
        for line in mozi.summary(info):
            self.assertIn(line, page)
        findings = {r["unit"] for r in report["findings"]}
        for w in info["topics"]:
            self.assertIn(w["question"], page)
            self.assertIn(w["location"], page)
            if "summary" in w:
                self.assertIn(w["summary"], page)
            if w["stage"] == "source":
                self.assertIn(w["test"], page)
                self.assertNotIn(w["id"], findings)
        self.assertNotIn("research", phi.progress(data, "hume"))


if __name__ == "__main__":
    unittest.main()
