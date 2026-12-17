"""Initial readings should not disclose the project's answer in prose or JSON."""
from contextlib import redirect_stdout
import io
import json
from pathlib import Path
import sys
from types import SimpleNamespace
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import library
import method
import phi


class FirstRead(unittest.TestCase):
    def test_first_read_does_not_load_or_print_old_findings(self):
        unit = dict(id="work-a", case="Z01", author="甲", title="甲篇", role="核心",
                    url="https://example.org/source", edition="校本", location="§7",
                    stage="formal", study="studies/OLD.md", proofs={"OLD": ["OLD"]},
                    argument={"premises": ["OLD"], "conclusion": "OLD"}, test="OLD",
                    question="OLD", verdict="不能推出", summary="OLD", terms=["OLD"])
        data = ([dict(id="work", works=[unit])], {unit["id"]: unit}, [])
        args = SimpleNamespace(command="next", first_read=True, group="work", id="Z01",
                               stage="formal", limit=1, json=True)
        with patch("phi.brief", side_effect=AssertionError("loaded existing work")):
            with redirect_stdout(io.StringIO()) as output:
                phi.dispatch(args, data)
            result, = json.loads(output.getvalue())
            self.assertEqual(set(result), {"id", "case", "author", "title", "edition",
                                           "location", "url", "prompt"})
            self.assertIn("§7", result["prompt"])
            self.assertNotIn("OLD", result["prompt"])
            self.assertNotIn(unit["verdict"], result["prompt"])
            args.json = False
            with redirect_stdout(io.StringIO()) as output:
                phi.dispatch(args, data)
            self.assertEqual(output.getvalue().strip(), result["prompt"])
        self.assertEqual(data[1]["work-a"]["summary"], "OLD")

    def test_reader_and_cli_share_instructions_across_catalogue(self):
        data = library.load()
        html = library.views(data)["site/index.html"]
        reader = json.loads(html.split('id="data">')[1].split("</script>")[0])
        self.assertEqual(reader["firstRead"], method.FIRST_READ)
        for unit in data[1].values():
            entry = method.first_read(unit)
            self.assertIn(unit["url"], entry["prompt"])
            self.assertTrue(entry["prompt"].endswith(reader["firstRead"]))
            self.assertEqual(entry.get("access", "text"), unit.get("access", "text"))


if __name__ == "__main__":
    unittest.main()
