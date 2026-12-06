-- 05 · Big borrowers
-- Difficulty: 3 of 5
-- Concepts: join, group by, having
--
-- Which members have borrowed at least 5 times in total (returned or not)?
-- Show their name and the number of loans as loan_count.
--
-- Output columns: name, loan_count
-- Order matters: no
--
-- Why it works:
--   where filters single rows before grouping; having filters the groups after,
--   which is where conditions on count() belong.

select m.name, count(*) as loan_count
from members m
join loans l on l.member_id = m.id
group by m.id
having count(*) >= 5;
