# SQL practice

Practice SQL against a small blog database of `users` and `posts`, in two stages:

1. **Read** (`reading/`): 12 queries that are already written. Predict the output
   table each one returns, then reveal the real one and compare.
2. **Write** (`exercises/`): 15 tasks (ten beginner, five intermediate). Write the
   query yourself and the checker tells you whether your output is right.

You only need Python 3. SQLite comes built in, so there is nothing to install.
Look at `db/schema.sql` first so you know what columns the tables have.

## Stage 1: read

```sh
python3 read.py      # list the reading examples
python3 read.py 1    # show 01, pause while you predict, then reveal the output
```

Each file in `reading/` is one query. Before looking at the answer, write down the
table you think it returns: which columns, how many rows, and what's in them. There's
space at the bottom of each file for that. The real output is a markdown table in
`reading/answers/`, with a one-line note on why it comes out that way.

| #  | Reading                             | What it teaches you to see               |
|----|-------------------------------------|------------------------------------------|
| 01 | Filtering rows                      | `where`; no `order by` means no order    |
| 02 | Sorting and limiting                | `order by` runs before `limit`           |
| 03 | Grouping                            | `group by` collapses rows                |
| 04 | Labelling rows with case            | `case` stops at the first match          |
| 05 | and versus or                       | `and` binds tighter than `or`            |
| 06 | Inner join                          | joins multiply and drop rows             |
| 07 | Left join                           | where the nulls come from                |
| 08 | count(*) versus count(column)       | the bug from the original query          |
| 09 | A where that undoes the left join   | a filter that turns left into inner      |
| 10 | Subquery in where                   | inner query runs first                   |
| 11 | Window functions keep the rows      | `over (partition by …)`                  |
| 12 | Top post per author with a CTE      | `with` + `row_number()`                  |

The reading examples cover the same ideas as the writing exercises, so finish
reading before you write.

## Stage 2: write

```sh
python3 check.py          # check all fifteen
python3 check.py 6        # check one exercise
python3 check.py 6 --show # also print what your query returned
python3 check.py 6 --expected   # print the answer's output (not the SQL)
```

The checker builds a fresh database from `db/schema.sql` and `db/seed.sql` every time
it runs, so your queries can't break anything.

## The exercises

| #  | Level        | Exercise                   | Practises                         |
|----|--------------|----------------------------|-----------------------------------|
| 01 | Beginner     | Active members             | `select`, `where`, `order by`     |
| 02 | Beginner     | Top five posts             | `order by … desc`, `limit`        |
| 03 | Beginner     | Users per country          | `group by`, `count`               |
| 04 | Beginner     | Drafts and their authors   | `join`, table aliases             |
| 05 | Beginner     | Countries with a crowd     | `having`                          |
| 06 | Beginner     | Searching text             | `like`, `lower()`                 |
| 07 | Beginner     | A date range               | `>=` / `<` on dates               |
| 08 | Beginner     | Labelling with case        | `case when … then … end`          |
| 09 | Beginner     | Totals for the whole table | aggregates without `group by`     |
| 10 | Beginner     | Each value once            | `distinct`                        |
| 11 | Intermediate | Everyone's post count      | `left join` + `count(column)`     |
| 12 | Intermediate | Never posted               | Subquery, `not exists`            |
| 13 | Intermediate | Published versus drafts    | Conditional aggregation, `filter` |
| 14 | Intermediate | Each author's latest post  | `with` (CTE), `row_number() over` |
| 15 | Intermediate | Beating their own average  | CTE or window `avg`, `round`      |

Files are in `exercises/beginner/` and `exercises/intermediate/`.

## How checking works

- Column **names** don't have to match, but the number of columns and their order do.
- The **rows** must match the expected answer. When the task says
  `Order matters: yes`, the order must match too, and your query must use `order by`.
- Decimals are compared to 2 places.

## Exploring the data

```sh
python3 check.py --build   # writes practice.db
sqlite3 practice.db        # then try: .tables, .schema posts, select * from users;
```

You can also open `practice.db` in a GUI such as DB Browser for SQLite, TablePlus or DBeaver.

## SQLite vs PostgreSQL

The queries are standard SQL. A few PostgreSQL habits need changing here:

| PostgreSQL         | Here (SQLite)          |
|--------------------|------------------------|
| `count(*)::int`    | `cast(count(*) as integer)` (or just `count(*)`) |
| `is_active = true` | `is_active = 1`        |
| `timestamp` column | text, e.g. `'2026-03-14 09:30'` |

`filter (where …)`, CTEs and window functions all work the same.

## Answers

`exercises/answers/` has a worked answer for every exercise, with a note on why it works.
Try the hints in the exercise file first.
