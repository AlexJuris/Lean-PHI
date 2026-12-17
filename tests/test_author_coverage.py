"""Cross-group author coverage, keeping new questions separate from results."""
import contextlib
import io
import json
from pathlib import Path
import sys
from types import SimpleNamespace
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import library
import method
import phi


class AuthorCoverage(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = library.load()
        cls.author = "亚里士多德"

    def test_report_covers_both_groups_and_excludes_testimonies(self):
        report = phi.progress(self.data, author=self.author, audit=True)
        studies = {w["id"]: w for w in report["studies"]}
        pending = {w["id"]: w for w in report["pending"]}
        matched = {uid for uid, w in self.data[1].items() if w["author"] == self.author}
        self.assertEqual(matched, studies.keys() | pending.keys())
        self.assertFalse(studies.keys() & pending.keys())
        self.assertEqual(report["total"], sum(report["stages"].values()))
        self.assertEqual(len(pending), report["stages"]["source"])
        self.assertIn("aristotle-wall", studies)
        self.assertIn("peripatetic-physics", matched)
        self.assertTrue({"peripatetic-constitution", "presocratic-motion",
                         "pythagorean-number"}.isdisjoint(matched))
        self.assertTrue(all(w.get("question") and w.get("location") for w in studies.values()))
        self.assertTrue(all(w.get("test") and not w.get("verdict") for w in pending.values()))
        rows = library.read_findings(self.data[1])
        self.assertEqual(report["counts"], library.counts([r for r in rows if r["unit"] in matched]))

    def test_combined_filter_and_no_partial_names(self):
        subset = phi.progress(self.data, group="peripatetic", author=self.author, audit=True)
        self.assertLess(subset["total"], phi.progress(self.data, author=self.author)["total"])
        self.assertNotIn("aristotle-wall", {w["id"] for w in subset["studies"]})
        with self.assertRaisesRegex(ValueError, "署名"):
            phi.progress(self.data, author="亚里士")

    def test_author_queue_and_first_read(self):
        args = SimpleNamespace(command="next", author=self.author, group=None, limit=1,
                               stage=None, id="peripatetic-physics", first_read=True, json=True)
        with contextlib.redirect_stdout(io.StringIO()) as out:
            phi.dispatch(args, self.data)
        unit, = json.loads(out.getvalue())
        self.assertEqual(unit["author"], self.author)
        self.assertNotIn("question", unit)
        self.assertNotIn(self.data[1][unit["id"]]["test"], unit["prompt"])
        args.id = "peripatetic-constitution"
        with self.assertRaises(ValueError):
            phi.dispatch(args, self.data)

    def test_page_and_followup_instructions(self):
        page = library.views(self.data)["research/aristotle.md"]
        for uid, w in self.data[1].items():
            if w["author"] == self.author:
                self.assertEqual(1, page.count("#" + uid + ")"), uid)
                self.assertIn(w["question"], page)
                self.assertIn(w.get("summary", w["test"]), page)
        self.assertIn("研究内容", method.INSTRUCTIONS)
        for path in ["AGENTS.md", "templates/study.md", "research/README.md"]:
            self.assertIn("研究内容", (ROOT / path).read_text(encoding="utf8"))

    def test_author_pages_show_scoped_counts_and_separate_open_questions(self):
        pages = library.views(self.data)
        for slug, author in (("hume", "休谟"), ("aristotle", self.author), ("descartes", "笛卡尔")):
            path = f"research/{slug}.md"
            self.assertIn(path, pages["LIBRARY.md"])
            report = phi.progress(self.data, author=author, audit=True)
            page = pages[path]
            pending, studied = page.split("## 已有研究的内容与判定")
            self.assertEqual("均已有研读笔记" in pending, report["stages"]["source"] == 0)
            self.assertIn(f"**{report['total']} 个选读单元**", page)
            for label, n in report["counts"].items():
                self.assertIn(f"**{label}** {n} ", page.replace("\n", " "))
            for stage, n in report["stages"].items():
                self.assertIn(f"**{library.STAGES[stage]}** {n} ", page.replace("\n", " "))
            for section, items in ((pending, report["pending"]), (studied, report["studies"])):
                for w in items:
                    anchor = "#" + w["id"] + ")"
                    self.assertEqual(page.count(anchor), 1)
                    self.assertIn(anchor, section)
                    self.assertIn(w["location"], section)
                    self.assertIn(w["question"], section)
            for w in report["pending"]:
                self.assertIn(w["test"], pending)
            for w in report["studies"]:
                self.assertIn(w["study"], studied)
                if "argument" in w:
                    for premise in w["argument"]["premises"]:
                        self.assertIn(premise, studied)
                    self.assertIn(w["argument"]["conclusion"], studied)


if __name__ == "__main__":
    unittest.main()
