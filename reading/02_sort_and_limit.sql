-- 02 · Sorting and limiting
-- Concepts: order by, desc, limit
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/02_sort_and_limit.md  (or run: python3 read.py 02)

select name, created_at
from users
order by created_at desc
limit 3;

-- My predicted output:
--
--
--
