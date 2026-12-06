# 10 · Subquery in where

```sql
select title, views
from posts
where views > (select avg(views) from posts)
order by views;
```

## Output

| title | views |
|---|---:|
| Async/await pitfalls | 1290 |
| Dark mode done right | 1475 |
| CTEs vs subqueries | 1590 |
| Getting started with Postgres | 1840 |
| Counting things correctly | 2240 |
| Indexes explained | 2310 |
| Normal forms without tears | 2675 |
| A gentle intro to CSS grid | 3050 |
| Learning SQL in 30 days | 4120 |

9 rows

**Why:** A subquery that returns one value can go anywhere a single value can.
