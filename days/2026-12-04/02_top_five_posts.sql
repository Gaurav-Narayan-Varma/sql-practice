-- Difficulty: 1 of 5
--
-- Find the 5 most-viewed published posts.
-- Show the title and views, highest views first.
--
-- Output columns: title, views

select title, views
from posts
where status = 'published'
order by views desc
limit 5
