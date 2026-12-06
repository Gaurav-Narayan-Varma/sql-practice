-- 14 · Each author's latest post  (Intermediate)
-- Concepts: CTE (with), row_number() over
--
-- For each user who has written anything, show their name,
-- the title of their most recent post as latest_title,
-- and when it was created as created_at. Sort by name.
--
-- Output columns: name, latest_title, created_at
-- Order matters: yes
--
-- Why it works:
--   A window function numbers rows without collapsing them the way group by would,
--   so each post keeps its title. The CTE names that step so the query reads top to bottom.

with ranked as (
  select user_id, title, created_at,
         row_number() over (
           partition by user_id
           order by created_at desc
         ) as rn
  from posts
)
select u.name, r.title as latest_title, r.created_at
from users u
join ranked r on r.user_id = u.id
where r.rn = 1
order by u.name;
