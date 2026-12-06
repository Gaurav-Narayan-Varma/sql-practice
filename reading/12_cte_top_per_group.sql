-- 12 · Top post per author with a CTE
-- Concepts: with, row_number() over
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/12_cte_top_per_group.md  (or run: python3 read.py 12)

with ranked as (
  select user_id, title, views,
         row_number() over (
           partition by user_id
           order by views desc
         ) as rn
  from posts
)
select u.name, r.title, r.views
from ranked r
join users u on u.id = r.user_id
where r.rn = 1
order by r.views desc
limit 3;

-- My predicted output:
--
--
--
