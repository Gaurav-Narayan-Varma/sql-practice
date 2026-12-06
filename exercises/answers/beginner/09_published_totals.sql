-- 09 · Totals for the whole table  (Beginner)
-- Concepts: count, sum, avg, round without group by
--
-- In one row, show figures for published posts only: how many there are
-- as post_count, their total views as total_views, and their average views
-- rounded to 1 decimal place as avg_views.
--
-- Output columns: post_count, total_views, avg_views
-- Order matters: no
--
-- Why it works:
--   With no group by, every row that survives the where becomes one big group,
--   so you get exactly one row back. where runs first, so drafts never reach
--   the averages.

select count(*)              as post_count,
       sum(views)            as total_views,
       round(avg(views), 1)  as avg_views
from posts
where status = 'published';
