# sql-practice

Daily SQL practice for one person. Each day starts with **data modelling** (design the
tables for an app or feature) and then moves to **SQL queries** against that design,
easiest first. It is a learning repo, not an app: the user writes the solutions.

## Layout

```
check.py                 the checker (Python 3 + built-in sqlite3, nothing to install)
days/YYYY-MM-DD/
  00_design.md           the brief: an app or new feature, what it must support,
                         and design choices to defend
  00_schema.sql          the user's design (create table …); ships blank
  01_*.sql … NN_*.sql    the challenges, difficulty 1→5; comments state the task and
                         the exact output columns; the user writes the query below
  answers/
    00_schema.sql        reference design, with the reasons for each choice in comments
    data.sql             the rows for the reference design
    NN_*.sql             worked answers: same header + "Why it works:" + the query
```

Older days (before 2026-12-07) have no design step: a single `database.sql` holds the
schema and rows. The checker uses `database.sql` if present, otherwise
`answers/00_schema.sql` + `answers/data.sql`.

## Checker

```
python3 check.py                  check the latest day (design step + challenges)
python3 check.py 0 [--compare]    check the design; --compare prints reference tables beside it
python3 check.py 3 5 --expected   check challenges 03 and 05, print expected output
python3 check.py 2026-12-04       check another day
python3 check.py --build          write practice.db for the sqlite3 CLI
python3 check.py --days           list days
```

Challenges are graded by running `answers/NN_*.sql` on the reference database and
comparing results: column count, values, row count, and order only if the answer ends
in `order by`. Decimals compare to 2 places. The design step is graded on whether it
builds and its references are sound, plus advisory notes (missing primary key,
`_id` column without `references`, junction table without a unique pair).

## Making a new day

- New folder `days/<date>/`. Pick a fresh, realistic feature with real modelling
  decisions: junction tables that carry their own fields (quantity, role, amount),
  status/time fields, constraints worth enforcing. Don't repeat a past domain.
- `00_design.md`: the feature in plain product terms (no table names), a numbered
  list of questions the app must answer (these become the challenges), and a
  "decide, and be ready to say why" list. Don't give the schema away.
- `answers/00_schema.sql`: the reference design, with comments explaining each choice
  and what the schema can't enforce. `answers/data.sql`: rows that create the edge
  cases the challenges test (rows with no matches, ties, nulls, a broken record).
- Challenge files: `-- Difficulty: N of 5`, the task, `-- Output columns: …`, then a
  blank area. Answers repeat that header and add `-- Why it works:`. Give every
  ordered challenge a full tiebreak so the expected order is unique.
- SQLite dialect. Dates as `'YYYY-MM-DD'` text; money as integer cents.
- Before finishing, run `python3 check.py <date> --expected` to confirm every
  answer runs and the results look right, and copy `answers/00_schema.sql` into
  `00_schema.sql` temporarily to confirm `check.py 0` passes with no notes. Then
  restore the blank file.

## Don't

- Don't fill in the user's `00_schema.sql` or challenge queries, or point them at
  `answers/`, unless they ask.
- Don't edit past days the user has worked on except to fix a bug in them.
