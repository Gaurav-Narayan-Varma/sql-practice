-- 04 · Drafts and their authors  (Beginner)
-- Concepts: inner join, table aliases
--
-- List every draft post with the name of the person who wrote it.
-- Show the post title and the author's name as author.
--
-- Output columns: title, author
-- Order matters: no
--
-- Hint: The author's name lives in users; each post points to it with posts.user_id.
-- Hint: join users u on u.id = p.user_id, then filter on p.status.
--
-- Check it: python3 check.py 04
-- Write your query below this line.

select p.title, u.name as author
from users u
join posts p on u.id = p.user_id
where p.status = 'draft'