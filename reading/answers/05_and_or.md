# 05 · and versus or

```sql
select title, views
from posts
where status = 'published' and views > 2000
   or user_id = 2;
```

## Output

| title | views |
|---|---:|
| Indexes explained | 2310 |
| My first API in Node | 720 |
| Async/await pitfalls | 1290 |
| Testing database code | 0 |
| A gentle intro to CSS grid | 3050 |
| Normal forms without tears | 2675 |
| Learning SQL in 30 days | 4120 |
| Counting things correctly | 2240 |

8 rows. There's no `order by`, so the rows could come back in any order.

**Why:** When you mix `and` with `or`, add parentheses, even when you think you don't need them.
