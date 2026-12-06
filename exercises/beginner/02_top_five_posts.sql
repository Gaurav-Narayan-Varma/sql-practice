-- 02 · Top five posts  (Beginner)
-- Concepts: order by ... desc, limit
--
-- Find the 5 most-viewed published posts.
-- Show the title and views, highest views first.
--
-- Output columns: title, views
-- Order matters: yes
--
-- Hint: Only posts with status = 'published' count.
-- Hint: Sort descending, then keep the first rows with limit.
--
-- Check it: python3 check.py 02
-- Write your query below this line.

select title, views
from posts
where status = 'published'
order by views desc
limit 5