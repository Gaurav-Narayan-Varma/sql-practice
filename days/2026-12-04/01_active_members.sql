-- Difficulty: 1 of 5
--
-- List the name and email of every active user,
-- sorted alphabetically by name.
--
-- Output columns: name, email

select name, email
from users
where is_active = 1
order by name asc
