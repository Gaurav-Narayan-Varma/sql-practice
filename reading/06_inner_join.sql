-- 06 · Inner join
-- Concepts: join ... on
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/06_inner_join.md  (or run: python3 read.py 06)

select u.name, p.title
from users u
join posts p on p.user_id = u.id
where u.country = 'US';

-- My predicted output:
--
--
--
