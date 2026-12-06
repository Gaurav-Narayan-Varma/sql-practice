# 02 · Sorting and limiting

```sql
select name, created_at
from users
order by created_at desc
limit 3;
```

## Output

| name | created_at |
|---|---|
| Lena Vogel | 2026-04-05 09:55 |
| Kofi Mensah | 2026-03-22 12:10 |
| Jade Nguyen | 2026-02-14 16:35 |

3 rows

**Why:** `order by` runs before `limit`, so `limit` keeps the top of the sorted list.
