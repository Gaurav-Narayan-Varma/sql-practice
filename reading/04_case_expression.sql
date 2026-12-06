-- 04 · Labelling rows with case
-- Concepts: case when ... then ... else ... end
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/04_case_expression.md  (or run: python3 read.py 04)

select name,
       case
         when is_active = 0 then 'inactive'
         when created_at >= '2026-01-01' then 'new'
         else 'regular'
       end as kind
from users
where country in ('DE', 'US');

-- My predicted output:
--
--
--
