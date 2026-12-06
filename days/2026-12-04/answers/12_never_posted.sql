-- Difficulty: 3 of 5
--
-- Find the names of users who have never written a post.
--
-- Output columns: name
--
-- Why it works:
--   The correlated subquery runs once per user and checks for any post by them.
--   left join ... where p.id is null gives the same answer.
--   Be careful with not in on a column that may hold nulls: one null makes it match nothing.

select u.name
from users u
where not exists (
  select 1 from posts p where p.user_id = u.id
);
