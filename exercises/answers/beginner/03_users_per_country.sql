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
-- Why it works:
--   Each group becomes one output row and count(*) counts the rows in it.
--   The second sort key only matters when the first one ties.

select country, count(*) as user_count
from users
group by country
order by user_count desc, country;
