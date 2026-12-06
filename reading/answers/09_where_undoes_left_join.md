# 09 · A where that undoes the left join

```sql
select u.name, count(p.id) as published
from users u
left join posts p on p.user_id = u.id
where p.status = 'published'
group by u.id;
```

## Output

| name | published |
|---|---:|
| Ava Patel | 3 |
| Ben Okafor | 2 |
| Chloe Martin | 2 |
| Diego Ramos | 1 |
| Emma Schulz | 3 |
| Farah Khan | 1 |
| Gus Lindqvist | 1 |
| Hana Sato | 2 |
| Jade Nguyen | 2 |

9 rows. There's no `order by`, so the rows could come back in any order.

**Why:** A `where` condition on the right-hand table of a left join removes the rows the left join was there to keep.
