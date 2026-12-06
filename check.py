#!/usr/bin/env python3
"""Check your answers to the SQL practice exercises.

  python3 check.py              check every exercise
  python3 check.py 3 6          check exercises 03 and 06
  python3 check.py 6 --show     also print your result
  python3 check.py 6 --expected also print the expected result
  python3 check.py --build      write practice.db to explore with the sqlite3 CLI

Needs only Python 3 (SQLite is built in).
"""
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
LEVELS = ("beginner", "intermediate")


def new_db(path=":memory:"):
    db = sqlite3.connect(path)
    for f in ("schema.sql", "seed.sql"):
        db.executescript((ROOT / "db" / f).read_text())
    db.commit()
    return db


def exercises():
    out = []
    for lvl in LEVELS:
        for f in sorted((ROOT / "exercises" / lvl).glob("*.sql")):
            out.append((f.name[:2], lvl, f))
    return out


def strip_comments(sql):
    sql = re.sub(r"/\*.*?\*/", "", sql, flags=re.S)
    return "\n".join(l for l in sql.splitlines() if not l.strip().startswith("--")).strip()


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
    if "--build" in argv:
        target = ROOT / "practice.db"
        target.unlink(missing_ok=True)
        new_db(str(target)).close()
        print(f"Wrote {target.name}. Explore it with:  sqlite3 {target.name}")
        return 0

    show, expected = "--show" in argv, "--expected" in argv
    wanted = {a.zfill(2) for a in argv if a.isdigit()}
    todo = [e for e in exercises() if not wanted or e[0] in wanted]
    if not todo:
        print("No matching exercises. Use numbers 1 to 15.")
        return 1

    db = new_db()
    passed = 0
    for num, lvl, path in todo:
        text = path.read_text()
        ordered = bool(re.search(r"^-- Order matters: yes", text, re.M))
        sol_text = (ROOT / "exercises" / "answers" / lvl / path.name).read_text()
        want = run(db, strip_comments(sol_text))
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
