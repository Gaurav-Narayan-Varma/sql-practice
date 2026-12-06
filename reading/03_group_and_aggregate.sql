-- 03 · Grouping
-- Concepts: group by, count, sum, max
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/03_group_and_aggregate.md  (or run: python3 read.py 03)

select status,
       count(*)   as n,
       sum(views) as total_views,
       max(views) as best
from posts
group by status;

-- My predicted output:
--
--
--
