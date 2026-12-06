-- 15 · Beating their own average  (Intermediate)
-- Concepts: CTE or window avg, round
--
-- Find posts that got more views than their author's average
-- across all of that author's posts. Show the title, views, and the
-- author's average rounded to 1 decimal place as author_avg.
--
-- Output columns: title, views, author_avg
-- Order matters: no
--
-- Why it works:
--   Comparing a row to its own group needs the group figure on every row:
--   either joined back from a grouped CTE or computed with a window function.
--   Compare against the unrounded average; round only for display.

with author_avg as (
  select user_id, avg(views) as avg_views
  from posts
  group by user_id
)
select p.title, p.views,
       round(a.avg_views, 1) as author_avg
from posts p
join author_avg a on a.user_id = p.user_id
where p.views > a.avg_views;
