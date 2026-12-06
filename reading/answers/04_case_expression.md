# 04 · Labelling rows with case

```sql
select name,
       case
         when is_active = 0 then 'inactive'
         when created_at >= '2026-01-01' then 'new'
         else 'regular'
       end as kind
from users
where country in ('DE', 'US');
```

## Output

| name | kind |
|---|---|
| Ava Patel | regular |
| Emma Schulz | regular |
| Farah Khan | regular |
| Ivan Petrov | new |
| Lena Vogel | inactive |

5 rows. There's no `order by`, so the rows could come back in any order.

**Why:** Think of `case` as an if / else-if / else that runs once per row. The order of the branches matters.
