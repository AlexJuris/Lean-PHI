"""Separate coverage of original texts from coverage of selected questions."""
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import hume
import library
import phi


class HumeCorpus(unittest.TestCase):
    def setUp(self):
        self.index = library.read_json(ROOT / "research/hume-corpus.json")

    def test_sections_and_author_report(self):
        data = library.load()
        report = phi.progress(data, author="休谟", audit=True)
        info = report["corpus"]
        self.assertEqual(info, phi.progress(data, group="hume")["corpus"])
        self.assertNotIn("corpus", phi.progress(data, group="mozi"))
        items = {w["key"]: w for g in info["groups"] for w in g["items"]}
        for prefix, n in (("e/", 12), ("m/", 9), ("m/app", 4), ("p/", 6),
                          ("n/", 15), ("d/", 12), ("h/", 71), ("h/app", 4)):
            for i in range(1, n + 1):
                self.assertIn(prefix + str(i), items)
        for key in ("t/ad1739", "t/0", "t/app", "m/d", "d/0", "n/0", "a", "l",
                    "is", "su", "mol", "fd/ad1757", "empw/im"):
            self.assertIn(key, items)
        self.assertTrue({"hume-repetition", "hume-induction"}.issubset(
            {q["id"] for q in items["e/4"]["questions"]}))
        self.assertEqual(len(items), info["total"])
        self.assertEqual(info["without_study"], info["queued_only"] + info["unassigned"])
        self.assertEqual(info["total"], info["without_study"] + info["with_study"])
        self.assertEqual(info["total"], info["surveyed"] + info["unsurveyed"])
        self.assertEqual(report["total"], sum(len(w["questions"]) for w in items.values()))
        page = library.views(data)["research/hume-corpus.md"]
        self.assertIn(hume.summary(info), page)
        for label, count in report["counts"].items():
            self.assertIn(f"**{label}** {count}", page)

    def test_multiple_editions_and_fragments_count_once(self):
        def make(uid, key, stage):
            return dict(id=uid, title=uid, author="休谟", url=hume.BASE + key, stage=stage)

        questions = [make("first", "empl2/bt#9", "formal"),
                     make("same", "pld/bt#11", "source"),
                     make("other", "m/3#1", "source")]
        self.index["surveys"] = {}
        info = hume.overview(questions, self.index)
        self.assertEqual((info["with_study"], info["queued_only"], info["surveyed"]), (1, 1, 0))
        questions[1]["stage"] = "reviewed"
        self.assertEqual(hume.overview(questions, self.index)["with_study"], 1)
        with self.assertRaisesRegex(ValueError, "主定位"):
            hume.overview([make("wrong", "h/doesnotexist", "source")], self.index)

    def test_inconsistent_entries_are_rejected(self):
        self.index["aliases"]["bogus"] = "missing"
        with self.assertRaisesRegex(ValueError, "重收入口"):
            hume.overview([], self.index)
        del self.index["aliases"]["bogus"]
        self.index["parts"].append({"name": "重复", "items": {"h/1": "duplicate"}})
        with self.assertRaisesRegex(ValueError, "重复"):
            hume.overview([], self.index)

    def test_reading_log_needs_every_paragraph(self):
        for spans in ([[1, 1, "甲"], [3, 3, "乙"]], [[1, 2, "甲"], [2, 3, "乙"]],
                      [[1, 2, "甲"]], [[1, 3, ""]]):
            self.index["surveys"]["n/1"] = {"last": 3, "ranges": spans}
            with self.subTest(spans=spans), self.assertRaisesRegex(ValueError, "初筛"):
                hume.overview([], self.index)
