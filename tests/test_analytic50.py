"""Offline tests for the journal audit. No external requests or local cache required."""
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

BASE = Path(__file__).resolve().parents[1] / "research" / "analytic50"
sys.path.insert(0, str(BASE))
import collect
import summarize
sys.path.pop(0)


class Analytic50(unittest.TestCase):
    def test_short_page_does_not_end_a_cursor(self):
        pages = [{"message": {"total-results": 2, "items": [{"DOI": "10.1/a"}],
                             "next-cursor": "cursor+"}},
                 {"message": {"total-results": 2, "items": [{"DOI": "10.1/b"}]}}]
        with tempfile.TemporaryDirectory() as d, patch.object(collect, "get", side_effect=pages), \
                patch.object(collect.time, "sleep"), patch("builtins.print"):
            collect.crossref("0003-2638", Path(d))
            self.assertEqual(summarize.read(Path(d) / "cr-0003-2638.json")["total"], 2)

    def test_aliases_overlap_without_merging_different_dois(self):
        def item(doi):
            return {"DOI": doi, "title": ["Same lengthy title"], "author": [{"family": "Lee"}],
                    "published": {"date-parts": [[2008]]}}
        with tempfile.TemporaryDirectory() as d, patch.object(summarize, "JOURNALS", {
                "p": {"journal": "Example", "other_issn": "e"}}):
            root = Path(d)
            collect.cache(root / "coverage-primary.json", {"total": 1, "counts": {"e": 1}})
            collect.cache(root / "coverage-union.json", {"total": 2, "counts": {"e": 2}})
            collect.cache(root / "cr-p.json", {"total": 1, "items": [item("10.1/A")]})
            collect.cache(root / "cr-e.json", {"total": 2, "items": [item("10.1/a"), item("10.1/b")]})
            recs = summarize.bibliographic(root)
            self.assertEqual([(r["doi"], r["found_via"], r["check_title"]) for r in recs],
                             [("10.1/a", "p", 1), ("10.1/b", "e", 1)])

    def test_sampling_is_stable_and_retains_small_strata(self):
        data = [{"key": t} for t in ("a1", "a2", "a3", "b1")]
        def draw(records):
            return summarize.sample(records, lambda r: r["key"][0], "key", 2)
        self.assertEqual(draw(data), draw(reversed(data)))
        self.assertEqual([r["size"] for r in draw(data)], [3, 3, 1])

    def test_snapshot_accounting(self):
        folder = BASE / "snapshot"
        groups = summarize.rows(folder / "counts.csv")
        queries = summarize.read(folder / "queries.json")
        for start, end in collect.PERIODS:
            subset = [r for r in groups if (r["start"], r["end"]) == (start, end)]
            self.assertEqual({r["issn"] for r in subset}, set(collect.JOURNALS))
            for column, name in [("articles", "all"), ("is_oa", "oa"), ("has_abstract", "abstract")]:
                self.assertEqual(sum(int(r[column]) for r in subset),
                                 queries[f"oa-{start[:4]}-{name}"]["total"])
        self.assertEqual(sum(int(r["crossref"]) for r in groups if not r["start"].startswith("2021")),
                         queries["coverage-union"]["total"])
        for table, key in [("historical", "doi"), ("recent100", "openalex")]:
            picks = summarize.rows(folder / f"{table}.csv")
            self.assertEqual(len(picks), len({r[key] for r in picks}))
        issue = summarize.rows(folder / "issue.csv")
        self.assertEqual([{k: r[k] for k in ("doi", "section", "issue_year")} for r in issue],
                         summarize.rows(BASE / "analysis-86-1.csv"))

    def test_metadata_cannot_close_the_data_element(self):
        bad = "</script><script>example()</script>"
        row = dict(journal="Journal", date="2025-01-01", title=bad, doi="", openalex="a",
                   is_oa=False, version=None, oa_url=None, license=None, first_family="", topic=None)
        with tempfile.TemporaryDirectory() as d:
            path = Path(d) / "page.html"
            summarize.reader([row], path)
            text = path.read_text("utf-8")
            self.assertNotIn(bad, text)
            payload = text.split('type="application/json">')[1].split("</script>")[0]
            self.assertEqual(json.loads(payload)[0][2], bad)
