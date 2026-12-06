# 03 · Grouping

```sql
select status,
       count(*)   as n,
       sum(views) as total_views,
       max(views) as best
from posts
group by status;
```

## Output

| status | n | total_views | best |
|---|---:|---:|---:|
| draft | 5 | 0 | 0 |
| published | 17 | 26865 | 4120 |

2 rows. There's no `order by`, so the rows could come back in any order.

**Why:** `group by` turns many rows into one row per group. Each aggregate summarises that group.
