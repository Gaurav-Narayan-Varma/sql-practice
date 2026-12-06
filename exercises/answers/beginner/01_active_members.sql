-- 01 · Active members  (Beginner)
-- Concepts: select, where, order by
--
-- List the name and email of every active user,
-- sorted alphabetically by name.
--
-- Output columns: name, email
-- Order matters: yes
--
-- Why it works:
--   where keeps only the matching rows; order by runs last and sorts what is left.

select name, email
from users
where is_active = 1
order by name;
