-- 02 · Top five posts  (Beginner)
-- Concepts: order by ... desc, limit
--
-- Find the 5 most-viewed published posts.
-- Show the title and views, highest views first.
--
-- Output columns: title, views
-- Order matters: yes
--
-- Why it works:
--   limit is applied after sorting, so you get the top of the sorted list.
--   Without order by, "top 5" would just be whichever 5 rows came back first.

select title, views
from posts
where status = 'published'
order by views desc
limit 5;
