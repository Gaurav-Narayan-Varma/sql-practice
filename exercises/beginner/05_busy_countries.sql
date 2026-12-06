-- 05 · Countries with a crowd  (Beginner)
-- Concepts: group by, having
--
-- Which countries have at least 2 active users?
-- Show the country and the number of active users as active_users.
--
-- Output columns: country, active_users
-- Order matters: no
--
-- Hint: Filter single rows with where before grouping; filter groups with having after.
-- Hint: having count(*) >= 2
--
-- Check it: python3 check.py 05
-- Write your query below this line.

select country, count(*) as active_users
from users
where is_active = 1 
group by country
having count(*) >= 2;