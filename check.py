#!/usr/bin/env python3
"""Daily SQL challenges.

Each morning there's a folder in days/ named by date, e.g. days/2026-12-06/:
  database.sql the tables and their rows: read this first
  01_*.sql …   the challenges, easiest first. Write your query under the comments.
  answers/     worked answers (try the hints first)

Some days start with a design step instead of a ready-made database:
  00_design.md  the brief: an app or a new feature, and what it has to support
  00_schema.sql design the tables here (create table …), before reading anything else
  answers/00_schema.sql  the reference design, with the reasons for each choice
  The challenges then run on the reference design and its rows (answers/data.sql),
  so compare your design with it before starting 01.

  python3 check.py                     check every challenge in the latest day
  python3 check.py 3 5                 check challenges 03 and 05 in the latest day
  python3 check.py 2026-12-04          check every challenge from another day
  python3 check.py 2026-12-04 7        check one challenge from another day
  python3 check.py 3 --show            also print what your query returned
  python3 check.py 3 --expected        also print the expected output (not the SQL)
  python3 check.py 0                   check your design: does it build, are the references sound
  python3 check.py 0 --compare         also print the reference design's tables next to yours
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


DESIGN = "00_schema.sql"


def db_files(day):
    """The reference database: database.sql, or on a design day the reference
    schema plus its rows."""
    if (day / "database.sql").exists():
        return [day / "database.sql"]
    return [day / "answers" / DESIGN, day / "answers" / "data.sql"]


def new_db(day, path=":memory:"):
    db = sqlite3.connect(path)
    for f in db_files(day):
        db.executescript(f.read_text())
    db.commit()
    return db


def challenges(day):
    return [(f.name[:2], f) for f in sorted(day.glob("[0-9][0-9]_*.sql")) if f.name[:2] != "00"]


def describe(db):
    """{table: [(column, type, is_pk, (ref_table, ref_column) or None, is_unique)]}, plus
    {table: [(from_columns, ref_table, to_columns)]} for foreign keys over several columns."""
    tables = [r[0] for r in db.execute(
        "select name from sqlite_master where type = 'table' and name not like 'sqlite_%' order by rowid")]
    out, composite = {}, {}
    for t in tables:
        groups = {}
        for r in db.execute(f'pragma foreign_key_list("{t}")'):
            groups.setdefault(r[0], []).append(r)
        fks, composite[t] = {}, []
        for rows in groups.values():
            if len(rows) == 1:  # from column -> (table, to column; None means its primary key)
                fks[rows[0][3]] = (rows[0][2], rows[0][4])
            else:
                composite[t].append(([r[3] for r in rows], rows[0][2], [r[4] for r in rows]))
        uniques = set()
        for idx in db.execute(f'pragma index_list("{t}")'):
            if idx[2]:
                cols = [c[2] for c in db.execute(f'pragma index_info("{idx[1]}")')]
                if len(cols) == 1:
                    uniques.add(cols[0])
        out[t] = [(c[1], c[2] or "?", c[5] > 0, fks.get(c[1]), c[1] in uniques)
                  for c in db.execute(f'pragma table_info("{t}")')]
    return out, composite


def show_schema(described, indent="    "):
    schema, composite = described
    lines = []
    for t, cols in schema.items():
        lines.append(f"{indent}{t}")
        for name, typ, pk, ref, uniq in cols:
            tags = (["pk"] if pk else []) + (["unique"] if uniq else []) + \
                   ([f"-> {ref[0]}" + (f".{ref[1]}" if ref[1] else "")] if ref else [])
            lines.append(f"{indent}  {name:<16} {typ.lower():<9} {' '.join(tags)}".rstrip())
        for frm, rt, to in composite[t]:
            lines.append(f"{indent}  ({', '.join(frm)}) -> {rt}({', '.join(c or '?' for c in to)})")
    return "\n".join(lines)


def lint(db, described):
    """Problems (the design is broken) and notes (worth a second look)."""
    schema, composite = described
    problems, notes = [], []
    in_composite = {(t, c) for t, fks in composite.items() for frm, _, _ in fks for c in frm}
    for t, fks in composite.items():
        for frm, rt, to in fks:
            if rt not in schema:
                problems.append(f"{t}({', '.join(frm)}) references {rt}, which isn't a table")
            else:
                missing = [c for c in to if c and c not in {x[0] for x in schema[rt]}]
                if missing:
                    problems.append(f"{t}({', '.join(frm)}) references {rt}({', '.join(missing)}), "
                                    "which isn't a column")
    pks = {t: [c[0] for c in cols if c[2]] for t, cols in schema.items()}
    for t, cols in schema.items():
        if not pks[t]:
            notes.append(f"{t} has no primary key: what identifies one row?")
        names = {c[0] for c in cols}
        for name, _, _, ref, _ in cols:
            if ref:
                rt, rc = ref
                if rt not in schema:
                    problems.append(f"{t}.{name} references {rt}, which isn't a table")
                elif rc and rc not in {c[0] for c in schema[rt]}:
                    problems.append(f"{t}.{name} references {rt}.{rc}, which isn't a column")
            elif (t, name) in in_composite:
                pass
            elif name.lower().endswith("_id") or (name.lower().endswith("id") and name.lower() != "id"
                                                  and name[-3:-2] == "_"):
                notes.append(f"{t}.{name} looks like a reference but has no references clause")
        refs = [c for c in cols if c[3]]
        if len(refs) >= 2 and len(pks[t]) == 1 and pks[t][0] not in {c[0] for c in refs}:
            uniq = any(i[2] and len(list(db.execute(f'pragma index_info("{i[1]}")'))) > 1
                       for i in db.execute(f'pragma index_list("{t}")'))
            if not uniq:
                notes.append(f"{t} links {' and '.join(c[3][0] for c in refs)}: can the same pair appear "
                             "twice? If not, say so with a unique (…) or a composite primary key")
    return problems, notes


def check_design(day, compare):
    path = day / DESIGN
    sql = strip_comments(path.read_text())
    if not sql:
        print(f"  -  00 design: not attempted yet (the brief is in 00_design.md)")
        return False
    db = sqlite3.connect(":memory:")
    try:
        db.executescript(sql)
    except sqlite3.Error as e:
        print(f"  ✗  00 design: SQL error: {e}")
        return False
    described = describe(db)
    schema, composite = described
    if not schema:
        print("  ✗  00 design: no tables created")
        return False
    problems, notes = lint(db, described)
    nrefs = sum(1 for cols in schema.values() for c in cols if c[3]) + \
            sum(len(fks) for fks in composite.values())
    summary = f"{len(schema)} tables, {nrefs} references"
    if problems:
        print(f"  ✗  00 design: {summary}, but:")
    else:
        print(f"  ✓  00 design: builds, {summary}")
    for p in problems:
        print(f"       ✗ {p}")
    for n in notes:
        print(f"       ? {n}")
    if compare:
        ref = sqlite3.connect(":memory:")
        ref.executescript((day / "answers" / DESIGN).read_text())
        print("  Yours:\n" + show_schema(described))
        print("  Reference (the reasons are in answers/00_schema.sql):\n" + show_schema(describe(ref)))
    elif not problems:
        print("       Compare with the reference: python3 check.py 0 --compare")
    return not problems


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
            design = " + a design step" if (d / DESIGN).exists() else ""
            print(f"  {d.name}  {len(challenges(d))} challenges{design}")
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
    side_by_side = "--compare" in argv
    wanted = {a.zfill(2) for a in argv if a.isdigit()}
    design = (day / DESIGN).exists() and (not wanted or "00" in wanted)
    todo = [c for c in challenges(day) if not wanted or c[0] in wanted]
    if not todo and not design:
        print(f"No matching challenges in {day.name}.")
        return 1

    print(f"{day.name}\n")
    passed = total = 0
    if design:
        total += 1
        passed += check_design(day, side_by_side or expected)
        if todo:
            print()
    db = new_db(day)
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

    total += len(todo)
    print(f"\n{passed} of {total} passing.")
    return 0 if passed == total else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
