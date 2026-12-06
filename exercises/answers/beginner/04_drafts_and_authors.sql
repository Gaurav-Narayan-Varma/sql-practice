-- 04 · Drafts and their authors  (Beginner)
-- Concepts: inner join, table aliases
--
-- List every draft post with the name of the person who wrote it.
-- Show the post title and the author's name as author.
--
-- Output columns: title, author
-- Order matters: no
--
-- Why it works:
--   An inner join pairs each post with its matching user.
--   Aliases (p, u) keep column references short and unambiguous.

select p.title, u.name as author
from posts p
join users u on u.id = p.user_id
where p.status = 'draft';
