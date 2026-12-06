# 01 · Filtering rows

```sql
select name, country
from users
where country = 'US';
```

## Output

| name | country |
|---|---|
| Ava Patel | US |
| Farah Khan | US |
| Ivan Petrov | US |

3 rows. There's no `order by`, so the rows could come back in any order.

**Why:** `where` decides which rows survive. Without `order by`, the order is not guaranteed.
