-- 07 · Left join
-- Concepts: left join, null
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/07_left_join.md  (or run: python3 read.py 07)

select u.name, p.title
from users u
left join posts p on p.user_id = u.id
where u.country = 'US';

-- My predicted output:
--
--
--
