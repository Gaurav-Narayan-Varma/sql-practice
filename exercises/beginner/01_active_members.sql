-- 01 · Active members  (Beginner)
-- Concepts: select, where, order by
--
-- List the name and email of every active user,
-- sorted alphabetically by name.
--
-- Output columns: name, email
-- Order matters: yes
--
-- Hint: Active users have is_active = 1.
--
-- Check it: python3 check.py 01
-- Write your query below this line.

select name, email
from users
where is_active = 1
order by name asc
