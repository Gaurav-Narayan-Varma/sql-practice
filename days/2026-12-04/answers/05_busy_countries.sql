-- Difficulty: 2 of 5
--
-- Which countries have at least 2 active users?
-- Show the country and the number of active users as active_users.
--
-- Output columns: country, active_users
--
-- Why it works:
--   where runs on single rows before grouping, so it can't see count.
--   having runs on the groups, so conditions on aggregates go there.

select country, count(*) as active_users
from users
where is_active = 1
group by country
having count(*) >= 2;
