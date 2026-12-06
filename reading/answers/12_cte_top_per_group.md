# 12 · Top post per author with a CTE

```sql
with ranked as (
  select user_id, title, views,
         row_number() over (
           partition by user_id
           order by views desc
         ) as rn
  from posts
)
select u.name, r.title, r.views
from ranked r
join users u on u.id = r.user_id
where r.rn = 1
order by r.views desc
limit 3;
```

## Output

| name | title | views |
|---|---|---:|
| Hana Sato | Learning SQL in 30 days | 4120 |
| Chloe Martin | A gentle intro to CSS grid | 3050 |
| Emma Schulz | Normal forms without tears | 2675 |

3 rows

**Why:** Read a CTE top to bottom: step one builds a temporary table, and the final `select` uses it like any other table.
