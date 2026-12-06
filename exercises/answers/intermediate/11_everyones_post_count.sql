-- 11 · Everyone's post count  (Intermediate)
-- Concepts: left join, count(column)
--
-- Show every user's id, name and how many posts they have written
-- as post_count, INCLUDING users with zero posts. Sort by id.
--
-- Output columns: id, name, post_count
-- Order matters: yes
--
-- Why it works:
--   The left join keeps users with no posts as one row whose post columns are null.
--   count(p.id) skips nulls, so those users get 0 rather than 1.
--   Grouping by the primary key alone is allowed because name depends on it.

select u.id, u.name, count(p.id) as post_count
from users u
left join posts p on p.user_id = u.id
group by u.id
order by u.id;
