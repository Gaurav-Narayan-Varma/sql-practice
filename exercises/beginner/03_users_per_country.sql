-- 03 · Users per country  (Beginner)
-- Concepts: group by, count
--
-- For each country, count how many users live there.
-- Show the country and the count as user_count, biggest count first;
-- break ties by country A to Z.
--
-- Output columns: country, user_count
-- Order matters: yes
--
-- Hint: group by country collapses users into one row per country.
-- Hint: You can sort by two things: order by user_count desc, country
--
-- Check it: python3 check.py 03
-- Write your query below this line.

select country, count(*) as user_count
from users
group by country
order by user_count desc, country
