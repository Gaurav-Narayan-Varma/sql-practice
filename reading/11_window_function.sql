-- 11 · Window functions keep the rows
-- Concepts: sum() over, rank() over
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/11_window_function.md  (or run: python3 read.py 11)

select title,
       views,
       sum(views) over (partition by user_id) as author_total,
       rank()     over (partition by user_id order by views desc) as rnk
from posts
where user_id in (1, 3);

-- My predicted output:
--
--
--
