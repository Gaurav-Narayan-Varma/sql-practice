#!/usr/bin/env python3
"""Daily SQL challenges.

Each morning there's a folder in days/ named by date, e.g. days/2026-12-06/:
  schema.sql   the tables for the day: read this first
  seed.sql     the rows in them
  01_*.sql …   the challenges, easiest first. Write your query under the comments.
  answers/     worked answers (try the hints first)

  python3 check.py                     check every challenge in the latest day
  python3 check.py 3 5                 check challenges 03 and 05 in the latest day
  python3 check.py 2026-12-04          check every challenge from another day
  python3 check.py 2026-12-04 7        check one challenge from another day
  python3 check.py 3 --show            also print what your query returned
  python3 check.py 3 --expected        also print the expected output (not the SQL)
  python3 check.py --build             write the latest day's practice.db for the sqlite3 CLI
  python3 check.py --days              list the days

Column names don't have to match; the number of columns, the values and the row count
do, and the order too when the challenge asks for one (the answer sorts). Decimals are compared
to 2 places. Needs only Python 3 (SQLite is built in).
"""
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DAYS = ROOT / "days"
DATE = re.compile(r"\d{4}-\d{2}-\d{2}")


def all_days():
    if not DAYS.is_dir():
        return []
    return sorted(d for d in DAYS.iterdir() if d.is_dir() and DATE.fullmatch(d.name))


def new_db(day, path=":memory:"):
    db = sqlite3.connect(path)
    for f in ("schema.sql", "seed.sql"):
        db.executescript((day / f).read_text())
    db.commit()
    return db


def challenges(day):
    return [(f.name[:2], f) for f in sorted(day.glob("[0-9][0-9]_*.sql"))]


def strip_comments(sql):
    sql = re.sub(r"/\*.*?\*/", "", sql, flags=re.S)
    return "\n".join(l for l in sql.splitlines() if not l.strip().startswith("--")).strip()


def sorts_output(sql):
    """True if the query's final order by sorts the output (not one inside over (...))."""
    m = list(re.finditer(r"\border\s+by\b", sql, re.I))
    return bool(m) and "(" not in sql[m[-1].end():] and ")" not in sql[m[-1].end():]


def run(db, sql):
    cur = db.execute(sql)
    cols = [d[0] for d in cur.description] if cur.description else []
    return cols, cur.fetchall()


def norm(v):
    if v is None:
        return "null"
    if isinstance(v, float):
        v = round(v, 2)
        return str(int(v)) if v.is_integer() else str(v)
    return str(v)


def compare(got, want, ordered):
    (gc, g), (wc, w) = got, want
    if len(gc) != len(wc):
        return False, f"expected {len(wc)} columns ({', '.join(wc)}), got {len(gc)}"
    if len(g) != len(w):
        tip = "a filter or join condition may be missing" if len(g) > len(w) else \
              "a filter may be too strict, or a join is dropping rows"
        return False, f"expected {len(w)} rows, got {len(g)}: {tip}"
    gk = [tuple(map(norm, r)) for r in g]
    wk = [tuple(map(norm, r)) for r in w]
    if gk == wk:
        return True, ""
    if sorted(gk) == sorted(wk):
        return (False, "right rows, wrong order") if ordered else (True, "")
    if sorted(tuple(sorted(r)) for r in gk) == sorted(tuple(sorted(r)) for r in wk):
        return False, "right values, but the columns are in a different order"
    bad = next(i for i, r in enumerate(gk) if r not in wk)
    return False, f"some values differ (your row {bad + 1}: {', '.join(gk[bad])})"


def table(cols, rows, limit=30):
    cells = [cols] + [[norm(v) for v in r] for r in rows[:limit]]
    widths = [max(len(r[i]) for r in cells) for i in range(len(cols))]
    line = lambda r: "  | " + " | ".join(c.ljust(w) for c, w in zip(r, widths))
    out = [line(cols), "  |-" + "-|-".join("-" * w for w in widths)]
    out += [line(r) for r in cells[1:]]
    more = f", first {limit} shown" if len(rows) > limit else ""
    out.append(f"  ({len(rows)} row{'s' if len(rows) != 1 else ''}{more})")
    return "\n".join(out)


def main(argv):
    days = all_days()
    if not days:
        print("No days yet: add a folder like days/2026-12-06/.")
        return 1
    if "--days" in argv:
        for d in days:
            print(f"  {d.name}  {len(challenges(d))} challenges")
        return 0

    named = [a for a in argv if DATE.fullmatch(a)]
    day = DAYS / named[0] if named else days[-1]
    if not day.is_dir():
        print(f"No folder days/{day.name}. Days available: {', '.join(d.name for d in days)}")
        return 1

    if "--build" in argv:
        target = day / "practice.db"
        target.unlink(missing_ok=True)
        new_db(day, str(target)).close()
        rel = target.relative_to(ROOT)
        print(f"Wrote {rel}. Explore it with:  sqlite3 {rel}")
        return 0

    show, expected = "--show" in argv, "--expected" in argv
    wanted = {a.zfill(2) for a in argv if a.isdigit()}
    todo = [c for c in challenges(day) if not wanted or c[0] in wanted]
    if not todo:
        print(f"No matching challenges in {day.name}.")
        return 1

    print(f"{day.name}\n")
    db = new_db(day)
    passed = 0
    for num, path in todo:
        text = path.read_text()
        answer = strip_comments((day / "answers" / path.name).read_text())
        ordered = sorts_output(answer)
        want = run(db, answer)
        sql = strip_comments(text)
        name = path.stem[3:].replace("_", " ")
        if not sql:
            print(f"  -  {num} {name}: not attempted yet")
            if expected:
                print(table(*want))
            continue
        try:
            got = run(db, sql)
        except sqlite3.Error as e:
            print(f"  ✗  {num} {name}: SQL error: {e}")
            if expected:
                print(table(*want))
            continue
        ok, why = compare(got, want, ordered)
        if ok and ordered and not re.search(r"\border\s+by\b", sql, re.I):
            # Rows can come back in the right order by luck; only order by guarantees it.
            ok, why = False, "right rows, but without order by the order is only luck"
        passed += ok
        print(f"  {'✓' if ok else '✗'}  {num} {name}" + ("" if ok else f": {why}"))
        if show:
            print("  Your result:\n" + table(*got))
        if expected:
            print("  Expected:\n" + table(*want))

    print(f"\n{passed} of {len(todo)} passing.")
    return 0 if passed == len(todo) else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
