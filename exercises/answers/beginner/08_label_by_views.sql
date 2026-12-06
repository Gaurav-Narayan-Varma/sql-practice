-- 08 · Labelling with case  (Beginner)
-- Concepts: case when ... then ... else ... end
--
-- Label every published post by its views: 'hit' for 2000 or more,
-- 'solid' for 1000 to 1999, and 'quiet' for anything less.
-- Show title, views and the label as label, most views first.
--
-- Output columns: title, views, label
-- Order matters: yes
--
-- Why it works:
--   Because case stops at the first branch that is true, the second branch
--   doesn't need "and views < 2000": any post over 2000 was already labelled 'hit'.

select title,
       views,
       case
         when views >= 2000 then 'hit'
         when views >= 1000 then 'solid'
         else 'quiet'
       end as label
from posts
where status = 'published'
order by views desc;
