-- Difficulty: 2 of 5
--
-- For each country, count how many users live there.
-- Show the country and the count as user_count, biggest count first;
-- break ties by country A to Z.
--
-- Output columns: country, user_count

select country, count(*) as user_count
from users
group by country
order by user_count desc, country
