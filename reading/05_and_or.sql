-- 05 · and versus or
-- Concepts: where with and / or
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/05_and_or.md  (or run: python3 read.py 05)

select title, views
from posts
where status = 'published' and views > 2000
   or user_id = 2;

-- My predicted output:
--
--
--
