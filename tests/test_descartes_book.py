"""Coverage of the text and links to separate evidence, without inferring proof from a row."""
import json
import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
BOOK = ROOT / "research" / "meditations.md"


class MeditationsTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.text = BOOK.read_text(encoding="utf-8")
        catalogue = json.loads((ROOT / "catalog" / "descartes.json").read_text(encoding="utf-8"))
        cls.cases = {u["case"]: u for u in catalogue["works"] if "case" in u}

    def test_numbered_paragraphs(self):
        sections = re.split(r'<a id="m(\d+)"></a>', self.text)
        self.assertEqual(sections[1::2], list("123456"))
        for i, size in enumerate([12, 16, 39, 17, 16, 24], 1):
            with self.subTest(meditation=i):
                chapter = sections[2 * i].split('<a id="links">')[0]
                self.assertIn(self.cases[f"D{i:02}"]["url"] + ">", chapter)
                rows = [line.split("|")[1:-1] for line in chapter.splitlines()
                        if re.match(r"^\|\s*\d+", line)]
                self.assertEqual([int(row[0]) for row in rows], list(range(1, size + 1)))
                for row in rows:
                    self.assertEqual(len(row), 3)
                    self.assertTrue(row[1].strip() and row[2].strip(), row)

    def test_topics_point_to_their_own_evidence(self):
        notes = dict(re.findall(r"\[(D\d\d[A-Z]?)\]\(\.\./(studies/[^)]+)\)", self.text))
        references = set(re.findall(r"\bD\d\d[A-Z]?\b", self.text))
        self.assertTrue(references <= self.cases.keys(), references - self.cases.keys())
        chapters = set()
        for case, path in notes.items():
            with self.subTest(case=case):
                unit = self.cases[case]
                self.assertEqual(unit["study"], path)
                self.assertTrue(unit.get("proofs"))
                self.assertIn(unit["stage"], ("formal", "reviewed"))
                chapters.add(int(case[1:3]))
        self.assertEqual(chapters, set(range(1, 7)))
        for case in references - notes.keys():
            self.assertIn("../LIBRARY.md#" + self.cases[case]["id"] + ")", self.text)

    def test_anchors_and_links(self):
        self.assertIn("meditations.md", (BOOK.parent / "descartes.md").read_text(encoding="utf-8"))
        for link in re.findall(r"\]\(([^)]+)\)", self.text):
            if link.startswith("<https://"):
                self.assertTrue(link.endswith(">"), link)
                continue
            relpath, _, anchor = link.partition("#")
            target = BOOK.parent / relpath if relpath else BOOK
            with self.subTest(link=link):
                self.assertTrue(target.is_file())
                if anchor:
                    self.assertIn(f'<a id="{anchor}">', target.read_text(encoding="utf-8"))
