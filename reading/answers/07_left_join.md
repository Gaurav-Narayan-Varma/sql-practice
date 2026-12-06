# 07 · Left join

```sql
select u.name, p.title
from users u
left join posts p on p.user_id = u.id
where u.country = 'US';
```

## Output

| name | title |
|---|---|
| Ava Patel | Getting started with Postgres |
| Ava Patel | Indexes explained |
| Ava Patel | Notes on window functions |
| Ava Patel | Why LEFT JOIN matters |
| Farah Khan | Designing a REST API |
| Farah Khan | GraphQL in practice |
| Ivan Petrov | null |

7 rows. There's no `order by`, so the rows could come back in any order.

**Why:** `left join` = "keep everything on the left, match what you can". The nulls show you where nothing matched.
