# 11 · Window functions keep the rows

```sql
select title,
       views,
       sum(views) over (partition by user_id) as author_total,
       rank()     over (partition by user_id order by views desc) as rnk
from posts
where user_id in (1, 3);
```

## Output

| title | views | author_total | rnk |
|---|---:|---:|---:|
| Indexes explained | 2310 | 5110 | 1 |
| Getting started with Postgres | 1840 | 5110 | 2 |
| Why LEFT JOIN matters | 960 | 5110 | 3 |
| Notes on window functions | 0 | 5110 | 4 |
| A gentle intro to CSS grid | 3050 | 4525 | 1 |
| Dark mode done right | 1475 | 4525 | 2 |

6 rows

**Why:** `over (partition by ...)` computes a per-group value but keeps every row, so each row can see its group's total.
