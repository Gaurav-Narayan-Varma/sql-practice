# 08 · count(*) versus count(column)

```sql
select u.name,
       count(*)    as a,
       count(p.id) as b
from users u
left join posts p on p.user_id = u.id
where u.country in ('US', 'NG')
group by u.id;
```

## Output

| name | a | b |
|---|---:|---:|
| Ava Patel | 4 | 4 |
| Ben Okafor | 3 | 3 |
| Farah Khan | 2 | 2 |
| Ivan Petrov | 1 | 0 |
| Kofi Mensah | 1 | 0 |

5 rows. There's no `order by`, so the rows could come back in any order.

**Why:** After a left join, count a column from the right-hand table, not `*`. This is the bug from the original query you looked at.
