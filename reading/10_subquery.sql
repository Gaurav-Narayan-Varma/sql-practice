-- 10 · Subquery in where
-- Concepts: scalar subquery
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/10_subquery.md  (or run: python3 read.py 10)

select title, views
from posts
where views > (select avg(views) from posts)
order by views;

-- My predicted output:
--
--
--
