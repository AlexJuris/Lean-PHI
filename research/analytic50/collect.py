"""Read public metadata. No article bodies, credentials or network calls on import."""
import argparse
import csv
import datetime as dt
import gzip
import json
from pathlib import Path
import time
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode
from urllib.request import Request, urlopen

HERE = Path(__file__).resolve().parent
CACHE = HERE.parents[1] / ".research" / "analytic50-20261217"
START = "1976-01-01"
END = "2026-12-17"
PERIODS = [
    (START, "2025-12-31"), ("2021-01-01", "2025-12-31"), ("2026-01-01", END),
]
with (HERE / "journals.csv").open(encoding="utf-8", newline="") as f:
    JOURNALS = {r["issn"]: r for r in csv.DictReader(f)}


def get(url):
    req = Request(url, headers={"User-Agent": "Lean-PHI/1.0 (bibliography research)",
                                "Accept": "application/json", "Accept-Encoding": "gzip"})
    for attempt in range(4):
        try:
            with urlopen(req, timeout=65) as resp:
                body = resp.read()
                if resp.headers.get("Content-Encoding") == "gzip":
                    body = gzip.decompress(body)
                return json.loads(body)
        except (TimeoutError, URLError, OSError, ValueError) as exc:
            if attempt == 3 or (isinstance(exc, HTTPError) and exc.code < 500
                                and exc.code not in (408, 429)):
                raise
            pause = 4 * 2**attempt
            if isinstance(exc, HTTPError) and exc.code == 429:
                pause = max(30, pause)
            print("retry", exc, flush=True)
            time.sleep(pause)


def cache(path, payload):
    payload["retrieved_utc"] = dt.datetime.now(dt.timezone.utc).isoformat()
    tmp = path.with_suffix(".tmp")
    tmp.write_text(json.dumps(payload, ensure_ascii=False, separators=(",", ":")), "utf-8")
    tmp.replace(path)


def crossref(issn, folder, page_size=1000):
    path = folder / f"cr-{issn}.json"
    if path.exists():
        return
    base = f"https://api.crossref.org/journals/{issn}/works?"
    query = {"filter": f"type:journal-article,from-pub-date:{START},until-pub-date:{END}",
             "rows": page_size, "select": "DOI,title,published,volume,issue,page,author,container-title"}
    initial = base + urlencode(query, safe=",:") + "&cursor=*"
    cursor, items, total = "*", [], None
    while True:
        url = base + urlencode(dict(query, cursor=cursor), safe=",:*")
        msg = get(url)["message"]
        if total is None:
            total = msg["total-results"]
        items.extend(msg["items"])
        print(issn, len(items), "/", total, flush=True)
        if not msg["items"] or len(items) == total:
            break
        if len(items) > total:
            raise ValueError(f"{issn} total changed")
        cursor = msg["next-cursor"]
        time.sleep(1)
    if len(items) != total or len({r["DOI"].strip().lower() for r in items}) != total:
        if page_size == 1000:
            return crossref(issn, folder, 500)
        raise ValueError(f"{issn} incomplete or duplicate page")
    cache(path, {"url": initial, "total": total, "items": items})


def coverage(folder):
    """Check whether secondary ISSNs retrieve additional records before fetching them."""
    secondary = [i for j in JOURNALS.values() for i in j["other_issn"].split("|") if i]
    probes = []
    for label, keys in [("primary", list(JOURNALS)), ("union", list(JOURNALS) + secondary)]:
        path = folder / f"coverage-{label}.json"
        if not path.exists():
            search = ",".join("issn:" + i for i in keys)
            url = ("https://api.crossref.org/works?filter=" + search +
                   f",type:journal-article,from-pub-date:{START},until-pub-date:{END}"
                   "&rows=0&facet=issn:100")
            msg = get(url)["message"]
            counts = {k.rsplit("/", 1)[-1]: n for k, n in msg["facets"]["issn"]["values"].items()}
            cache(path, {"url": url, "total": msg["total-results"], "counts": counts})
            time.sleep(1)
        probes.append(json.loads(path.read_text("utf-8")))
    for i in secondary:
        if probes[1]["counts"].get(i, 0) > probes[0]["counts"].get(i, 0):
            print("additional ISSN", i, flush=True)
            crossref(i, folder)
            time.sleep(1)


def openalex(folder):
    issns = "|".join(JOURNALS)
    for start, end in PERIODS:
        for flags, label in [("", "all"), (",is_oa:true", "oa"),
                             (",has_abstract:true", "abstract")]:
            path = folder / f"oa-{start[:4]}-{label}.json"
            if path.exists():
                continue
            filters = (f"primary_location.source.issn:{issns},type:article,"
                       f"from_publication_date:{start},to_publication_date:{end}{flags}")
            url = "https://api.openalex.org/works?" + urlencode({
                "filter": filters, "group_by": "primary_location.source.id"}, safe=",:")
            data = get(url)
            count, groups = data["meta"]["count"], data["group_by"]
            if sum(r["count"] for r in groups) != count:
                raise ValueError(f"truncated grouping for {url}")
            print(path.name, count, [r["key_display_name"] for r in groups], flush=True)
            cache(path, {"url": url, "total": count, "groups": groups})
            time.sleep(1)


def recent(folder):
    """Keep stable IDs and links only, without the nested copies of source records."""
    fields = ("id,doi,title,publication_date,primary_location,open_access,"
              "best_oa_location,is_paratext,is_retracted,primary_topic")
    filters = (f"primary_location.source.issn:{'|'.join(JOURNALS)},type:article,"
               f"from_publication_date:2021-01-01,to_publication_date:{END}")
    params = {"filter": filters, "select": fields, "per_page": 200}
    prefix = "https://api.openalex.org/works?"
    seen, total = set(), None
    page = 0
    while page < 50:
        page += 1
        path = folder / f"list-{page:03d}.json"
        url = prefix + urlencode(dict(params, page=page), safe=",:")
        if not path.exists():
            data = get(url)
            items = []
            for r in data["results"]:
                loc = r["best_oa_location"] or {}
                source = (r["primary_location"] or {})["source"]
                items.append({
                    "openalex": r["id"], "doi": (r["doi"] or "").removeprefix("https://doi.org/"),
                    "source": source["id"], "date": r["publication_date"], "title": r["title"],
                    "topic": (r["primary_topic"] or {}).get("display_name"),
                    "is_paratext": r["is_paratext"], "is_retracted": r["is_retracted"],
                    "is_oa": r["open_access"]["is_oa"], "oa_status": r["open_access"]["oa_status"],
                    "oa_url": r["open_access"]["oa_url"],
                    "version": loc.get("version"), "license": loc.get("license"),
                })
            cache(path, {"url": url, "total": data["meta"]["count"], "items": items})
            time.sleep(1)
        saved = json.loads(path.read_text("utf-8"))
        if total is None:
            total = saved["total"]
        if saved["url"] != url or saved["total"] != total:
            raise ValueError("changed query or count, use a new cache folder")
        for r in saved["items"]:
            if r["openalex"] in seen:
                raise ValueError("overlapping pages")
            seen.add(r["openalex"])
        print(page, len(seen), "/", total, flush=True)
        if len(seen) == total:
            break
    if len(seen) != total:
        raise ValueError("incomplete recent list")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("provider", choices=["crossref", "openalex", "recent", "coverage"])
    parser.add_argument("--folder", type=Path, default=CACHE)
    args = parser.parse_args()
    args.folder.mkdir(parents=True, exist_ok=True)
    if args.provider == "coverage":
        coverage(args.folder)
    elif args.provider == "recent":
        recent(args.folder)
    elif args.provider == "openalex":
        openalex(args.folder)
    else:
        failed = []
        for issn in JOURNALS:
            if (args.folder / f"cr-{issn}.json").exists():
                continue
            try:
                crossref(issn, args.folder)
            except (OSError, KeyError, ValueError) as exc:
                print(issn, exc, flush=True)
                failed.append(issn)
            time.sleep(1)
        if failed:
            raise SystemExit("incomplete, retry this command: " + ", ".join(failed))
        coverage(args.folder)


if __name__ == "__main__":
    main()
