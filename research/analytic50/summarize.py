"""Check the cached data, export compact metadata and draw two screening lists."""
import argparse
from collections import Counter, defaultdict
import csv
import hashlib
import html
import json
from pathlib import Path
import re
import unicodedata

from collect import CACHE, END, HERE, JOURNALS, PERIODS

SOURCES = {j["openalex"]: i for i, j in JOURNALS.items()}


def read(path):
    return json.loads(path.read_text("utf-8"))


def rows(path):
    with path.open(encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))


def clean(text):
    return " ".join(html.unescape(re.sub(r"<[^>]+>", "", text or "")).split())


def write(path, records):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8-sig") as f:
        out = csv.DictWriter(f, fieldnames=list(records[0]), lineterminator="\n")
        out.writeheader()
        for r in records:
            # Spreadsheet readers may interpret untrusted metadata as a formula.
            out.writerow({k: "'" + v if isinstance(v, str) and v.lstrip().startswith(
                ("=", "+", "-", "@")) else v for k, v in r.items()})


def normal(t):
    return "".join(c for c in unicodedata.normalize("NFKC", t).casefold() if c.isalnum())


def require(valid, msg):
    if not valid:
        raise ValueError(msg)


def bibliographic(folder):
    result, seen, same = [], set(), Counter()
    base = read(folder / "coverage-primary.json")
    union = read(folder / "coverage-union.json")
    for issn, journal in JOURNALS.items():
        identifiers = [issn] + [v for v in journal["other_issn"].split("|")
                                if union["counts"].get(v, 0) > base["counts"].get(v, 0)]
        merged = {}
        for identifier in identifiers:
            doc = read(folder / f"cr-{identifier}.json")
            require(len(doc["items"]) == doc["total"], f"incomplete Crossref file for {identifier}")
            for item in doc["items"]:
                merged.setdefault(item["DOI"].lower().strip(), (identifier, item))
        for identifier, i in merged.values():
            doi = i["DOI"].lower().strip()
            require(doi and doi not in seen, f"empty or repeated DOI {doi}")
            seen.add(doi)
            title = clean((i.get("title") or [""])[0])
            first = (i.get("author") or [{}])[0]
            name = clean(first.get("family") or first.get("name"))
            date = i["published"]["date-parts"][0]
            require(1976 <= date[0] <= 2026, f"out of window {doi}")
            key = (issn, normal(title), normal(name))
            if len(key[1]) >= 12 and key[2]:
                same[key] += 1
            result.append(dict(issn=issn, found_via=identifier, journal=journal["journal"], year=date[0],
                               published="-".join(f"{p:02d}" for p in date),
                               doi=doi, url="https://doi.org/" + doi, title=title,
                               first_family=name, volume=i.get("volume"), issue=i.get("issue"),
                               pages=i.get("page"), check_title=key))
    require(len(result) == union["total"], "combined DOI count differs from Crossref union")
    require(sum(r["issn"] == r["found_via"] for r in result) == base["total"],
            "combined DOI count differs from Crossref primary query")
    for r in result:
        r["check_title"] = int(same[r["check_title"]] > 1)
    return sorted(result, key=lambda r: (r["issn"], r["year"], r["doi"]))


def recent(folder, cr):
    papers, seen = [], set()
    by_doi = {r["doi"]: r for r in cr}
    for f in sorted(folder.glob("list-*.json")):
        data = read(f)
        for r in data["items"]:
            require(r["openalex"] not in seen, "repeated OpenAlex ID")
            seen.add(r["openalex"])
            issn = SOURCES[r["source"].split("/")[-1]]
            r["doi"] = r["doi"].lower().strip()
            r["title"] = clean(r["title"])
            require("2021-01-01" <= r["date"] <= END, f"out of scope {r['date']}")
            other = by_doi.get(r["doi"], {})
            papers.append(dict(issn=issn, journal=JOURNALS[issn]["journal"], **r,
                               crossref_year=other.get("year"), first_family=other.get("first_family"),
                               crossref_issn=other.get("issn")))
    require(papers and len(papers) == data["total"], "recent pages incomplete")
    return sorted(papers, key=lambda r: (r["issn"], r["date"], r["openalex"]))


def grouped(folder, cr, papers):
    result = []
    for start, end in PERIODS:
        key = start[:4]
        counts = {}
        for label in ("all", "oa", "abstract"):
            doc = read(folder / f"oa-{key}-{label}.json")
            counts[label] = Counter({SOURCES[g["key"].split("/")[-1]]: g["count"]
                                     for g in doc["groups"]})
            require(sum(counts[label].values()) == doc["total"], f"incomplete {key}-{label}")
        c = Counter(r["issn"] for r in cr if int(key) <= r["year"] <= int(end[:4]))
        if key != "1976":
            for label in ("all", "oa"):
                actual = Counter(r["issn"] for r in papers if start <= r["date"] <= end
                                 and (label == "all" or r["is_oa"]))
                require(actual == counts[label], f"OpenAlex list differs from {key}-{label}")
        for issn, j in JOURNALS.items():
            n, oa, abstract = (counts[k][issn] for k in ("all", "oa", "abstract"))
            require(0 <= oa <= n and 0 <= abstract <= n, "invalid subset")
            result.append(dict(start=start, end=end, **j, crossref=c[issn],
                               articles=n, is_oa=oa, has_abstract=abstract))
    return result


def sample(data, group, key, k):
    """Fixed-size deterministic sample per nonempty stratum. No title screening."""
    buckets = defaultdict(list)
    for r in data:
        buckets[group(r)].append(r)
    picks = []
    for stratum, bucket in sorted(buckets.items()):
        def priority(r):
            return hashlib.sha256(("Lean-PHI-1976|" + r[key]).encode()).digest()
        for rank, r in enumerate(sorted(bucket, key=priority)[:k], 1):
            picks.append(dict(stratum=stratum, size=len(bucket), rank=rank, **r))
    return picks


def reader(papers, target):
    data = [[r["journal"], r["date"][:4], r["title"], r["doi"], r["openalex"],
             (r["version"] or "unknown") if r["is_oa"] else "closed",
             r["oa_url"], r["license"], r["first_family"], r["topic"]]
            for r in sorted(papers, key=lambda x: x["date"], reverse=True)]
    payload = json.dumps(data, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
    template = (HERE / "reader.html").read_text("utf-8")
    require(template.count("__PAPERS__") == 1, "invalid reader template")
    target.write_text(template.replace("__PAPERS__", payload), "utf-8")


def export(folder, dest):
    cr = bibliographic(folder)
    papers = recent(folder, cr)
    stats = grouped(folder, cr, papers)
    historical = [r for r in cr if r["year"] < 2026]
    recent_oa = [r for r in papers if r["date"] < "2026" and r["is_oa"]
                 and r["oa_url"] and not r["is_paratext"] and not r["is_retracted"]]
    def stratum(r):
        y = 1976 + ((r["year"] - 1976) // 10) * 10
        return f"{r['issn']}/{y}-{y+9}"
    check = sample(historical, stratum, "doi", 2)
    pilot = sample(recent_oa, lambda r: r["issn"], "openalex", 5)
    issue = rows(HERE / "analysis-86-1.csv")
    cr_issue = {r["doi"]: r for r in cr if r["issn"] == "0003-2638"
                and r["volume"] == "86" and r["issue"] == "1"}
    require(set(cr_issue) == {r["doi"] for r in issue}, "issue coverage changed, review TOC")
    oa_dates = {r["doi"]: r["date"] for r in papers if r["doi"]}
    audit = [dict(**r, cr_year=cr_issue[r["doi"]]["year"],
                  oa_article_date=oa_dates.get(r["doi"])) for r in issue]
    topics = Counter(r["topic"] or "(missing)" for r in papers)
    top = [{"topic": t, "records": n} for t, n in sorted(topics.items(), key=lambda p: (-p[1], p[0]))]
    compact = dict(counts=stats, issue=audit, recent100=pilot, historical=check,
                   topics=top)
    out = folder / "exports"
    for name, records in compact.items():
        write(dest / f"{name}.csv", records)
    write(out / "crossref.csv", cr)
    write(out / "recent.csv", papers)
    reader(papers, out / "recent.html")
    sources = {}
    for pattern in ["oa-*.json", "cr-*.json", "coverage-*.json", "list-001.json"]:
        for f in sorted(folder.glob(pattern)):
            d = read(f)
            sources[f.stem] = {k: d[k] for k in ["url", "retrieved_utc", "total"]}
    (dest / "queries.json").write_text(json.dumps(sources, indent=2) + "\n", encoding="utf-8")
    for start, _ in PERIODS:
        subset = [r for r in stats if r["start"] == start]
        print(start, {k: sum(r[k] for r in subset) for k in
                      ("crossref", "articles", "is_oa", "has_abstract")})
    print("recent linked to Crossref by DOI", sum(bool(r["crossref_year"]) for r in papers))
    print("screening samples", len(check), len(pilot))
    print("issue", Counter((r["section"], bool(r["oa_article_date"])) for r in audit))
    print("local CSV bytes", {f.name: f.stat().st_size for f in out.glob("*.csv")})


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--folder", type=Path, default=CACHE)
    parser.add_argument("--snapshot", type=Path)
    args = parser.parse_args()
    export(args.folder, args.snapshot or args.folder / "summary")
