-- 10 · Each value once  (Beginner)
-- Concepts: distinct, join
--
-- Which countries have at least one user with a draft post?
-- List each country once, A to Z.
--
-- Output columns: country
-- Order matters: yes
--
-- Why it works:
--   The join makes one row per draft, so a country with two drafts shows up twice.
--   distinct keeps one copy of each row in the output. group by u.country
--   would give the same answer.

select distinct u.country
from users u
join posts p on p.user_id = u.id
where p.status = 'draft'
order by u.country;
