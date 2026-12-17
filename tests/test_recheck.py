"""The original-inference backlog is separate from proof and review status."""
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
import worker


class RecheckTests(unittest.TestCase):
    def setUp(self):
        def work(uid, stage, verdict=None):
            item = dict(id=uid, stage=stage, role="核心", author="甲", title="甲书",
                        edition="甲版", url="https://example.org", location="第一段")
            if verdict:
                item.update(verdict=verdict, summary="旧判定")
            return item
        self.works = [
            work("new", "source"), work("pending", "text", "尚未判定"),
            work("proved", "formal"), work("done", "reviewed"),
            *(work("case-" + str(i), "formal", v)
              for i, v in enumerate(method.VERDICTS) if v != "尚未判定"),
        ]
        self.groups = [dict(id="test", works=self.works)]
        self.data = self.groups, {w["id"]: w for w in self.works}, []

    def test_recheck_uses_verdict_not_machine_status(self):
        def chosen(**filters):
            return [w["id"] for w in worker.queue(self.groups, recheck=True, **filters)]
        self.assertEqual(chosen(), ["pending", "proved"])
        self.assertEqual(chosen(stage="formal"), ["proved"])
        self.assertEqual(chosen(gid="test", uid="pending"), ["pending"])
        self.assertNotEqual(method.recheck_reason(self.works[1]), method.recheck_reason(self.works[2]))
        self.works[2]["verdict"] = "读者追问"
        self.assertEqual(chosen(), ["pending"])
        self.assertEqual(self.works[2]["stage"], "formal")
        self.assertTrue(worker.queue(self.groups, uid="proved"))

    def test_first_read_filters_without_disclosing_the_previous_judgement(self):
        args = SimpleNamespace(command="next", id=None, group="test", limit=5,
                               stage=None, recheck=True, first_read=True, json=True)
        with contextlib.redirect_stdout(io.StringIO()) as output:
            phi.dispatch(args, self.data)
        items = json.loads(output.getvalue())
        self.assertEqual([w["id"] for w in items], ["pending", "proved"])
        for item in items:
            self.assertFalse({"verdict", "study", "summary", "proofs"} & item.keys())
            self.assertNotIn("旧判定", item["prompt"])
        args.stage = "source"
        with self.assertRaisesRegex(ValueError, "回查"):
            phi.dispatch(args, self.data)

    def test_reader_and_cli_offer_the_same_cases(self):
        data = library.load()
        html = library.views(data)["site/index.html"]
        payload = json.loads(html.split('id="data">')[1].split("</script>")[0])
        candidates = worker.queue(data[0], recheck=True)
        self.assertEqual(set(payload["rechecks"]), {w["id"] for w in candidates})
        for w in candidates:
            self.assertIn(payload["rechecks"][w["id"]], worker.brief(w))
        self.assertIn('value="recheck"', html)


if __name__ == "__main__":
    unittest.main()
