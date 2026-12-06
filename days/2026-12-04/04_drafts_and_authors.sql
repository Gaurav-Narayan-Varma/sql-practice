-- Difficulty: 2 of 5
--
-- List every draft post with the name of the person who wrote it.
-- Show the post title and the author's name as author.
--
-- Output columns: title, author

select p.title, u.name as author
from users u
join posts p on u.id = p.user_id
where p.status = 'draft'
