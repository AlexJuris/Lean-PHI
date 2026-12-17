"""Coverage of the text and links to separate evidence, without inferring proof from a row."""
import json
import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
BOOK = ROOT / "research" / "meditations.md"
CORPUS = ROOT / "research" / "descartes-corpus.md"


class MeditationsTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.text = BOOK.read_text(encoding="utf-8")
        cls.corpus = CORPUS.read_text(encoding="utf-8")
        catalogue = json.loads((ROOT / "catalog" / "descartes.json").read_text(encoding="utf-8"))
        cls.cases = {u["case"]: u for u in catalogue["works"] if "case" in u}

    def test_contiguous_article_ranges(self):
        limits = {"p1": (1, 76), "p2": (1, 64), "p3": (1, 157), "p4": (1, 207),
                  "a1": (1, 50), "a2": (51, 148), "a3": (149, 212)}
        for section, (first, last) in limits.items():
            with self.subTest(section=section):
                mark = f'<a id="{section}"></a>'
                self.assertEqual(self.corpus.count(mark), 1)
                body = self.corpus.split(mark)[1].split('<a id="')[0]
                numbers = []
                for line in body.splitlines():
                    if not re.match(r"^\| \d", line):
                        continue
                    label, claim, check = line.split("|")[1:-1]
                    self.assertTrue(claim.strip() and check.strip())
                    ends = [int(v) for v in label.split("–")]
                    self.assertLessEqual(len(ends), 2)
                    self.assertLessEqual(ends[0], ends[-1])
                    numbers.extend(range(ends[0], ends[-1] + 1))
                self.assertEqual(numbers, list(range(first, last + 1)))

    def test_dialogue_and_method_sections(self):
        self.assertEqual(re.findall(r"^### 第(.)组", self.corpus, re.M), list("一二三四五六七"))
        for section in re.split(r"^### 第.组", self.corpus, flags=re.M)[1:]:
            table = section.split('<a id="method">')[0]
            self.assertIn("| 反驳者追问 | 笛卡尔如何回答 | 审查结果与限制 |", table)
            rows = [s.split("|")[1:-1] for s in table.splitlines() if s.startswith("| ")][2:]
            self.assertGreaterEqual(len(rows), 1)
            for row in rows:
                self.assertEqual(len(row), 3)
                self.assertTrue(all(x.strip() for x in row))
        parts = re.findall(r"^\| \[([IV]+)\]\(<https://fr\.wikisource\.org/", self.corpus, re.M)
        self.assertEqual(list(dict.fromkeys(parts)), ["I", "II", "III", "IV", "V", "VI"])

    def test_corpus_links_to_studies(self):
        self.assertIn(CORPUS.name, (BOOK.parent / "descartes.md").read_text(encoding="utf-8"))
        for path in re.findall(r"\]\((?!<)([^)]+)\)", self.corpus):
            name, _, fragment = path.partition("#")
            target = CORPUS.parent / name if name else CORPUS
            self.assertTrue(target.is_file(), path)
            if fragment:
                self.assertIn(f'<a id="{fragment}">', target.read_text(encoding="utf-8"), path)
        for case, unit in self.cases.items():
            if "proofs" in unit:
                self.assertIn("../" + unit["study"], self.corpus + self.text, case)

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
