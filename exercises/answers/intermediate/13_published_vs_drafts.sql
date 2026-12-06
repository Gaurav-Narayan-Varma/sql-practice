-- 13 · Published versus drafts  (Intermediate)
-- Concepts: conditional aggregation, filter
--
-- For each user who has at least one post, show their name,
-- the number of published posts as published and the number of drafts as drafts,
-- in ONE row per user. Sort by name.
--
-- Output columns: name, published, drafts
-- Order matters: yes
--
-- Why it works:
--   filter lets each aggregate look at only some rows of the group,
--   so both counts come from a single pass over the table.
--   The inner join leaves out users with no posts, as asked.

select u.name,
       count(*) filter (where p.status = 'published') as published,
       count(*) filter (where p.status = 'draft')     as drafts
from users u
join posts p on p.user_id = u.id
group by u.id
order by u.name;
