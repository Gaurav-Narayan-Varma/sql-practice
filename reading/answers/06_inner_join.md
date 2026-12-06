# 06 · Inner join

```sql
select u.name, p.title
from users u
join posts p on p.user_id = u.id
where u.country = 'US';
```

## Output

| name | title |
|---|---|
| Ava Patel | Getting started with Postgres |
| Ava Patel | Indexes explained |
| Ava Patel | Why LEFT JOIN matters |
| Ava Patel | Notes on window functions |
| Farah Khan | Designing a REST API |
| Farah Khan | GraphQL in practice |

6 rows. There's no `order by`, so the rows could come back in any order.

**Why:** An inner join can multiply rows (one per match) and drop rows (no match).
