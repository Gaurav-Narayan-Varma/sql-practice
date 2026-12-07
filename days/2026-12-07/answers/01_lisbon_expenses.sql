-- Difficulty: 1 of 5
-- Tables: answers/00_schema.sql (design step first). Amounts are integer cents.
--
-- Every expense in the Lisbon trip (group 1), newest first: description,
-- amount_cents and spent_on.
--
-- Output columns: description, amount_cents, spent_on

--
-- Why it works:
--   Filtering on the foreign key is enough when you know the id. With only the
--   name you'd join groups, or use where group_id = (select id from groups where …).

select description, amount_cents, spent_on
from expenses
where group_id = 1
order by spent_on desc;
