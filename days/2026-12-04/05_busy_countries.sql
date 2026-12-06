-- Difficulty: 2 of 5
--
-- Which countries have at least 2 active users?
-- Show the country and the number of active users as active_users.
--
-- Output columns: country, active_users

select country, count(*) as active_users
from users
where is_active = 1 
group by country
having count(*) >= 2;
