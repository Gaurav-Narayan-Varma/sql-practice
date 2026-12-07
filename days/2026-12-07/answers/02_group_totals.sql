-- Difficulty: 2 of 5
-- Tables: answers/00_schema.sql (design step first). Amounts are integer cents.
--
-- For each group: its name, currency, how many expenses as expense_count, and the
-- total spent in whole units (euros, pounds) as total, e.g. 2300.50. Biggest total first.
--
-- Output columns: name, currency, expense_count, total

--
-- Why it works:
--   Sum the integers, then divide once at the end. Dividing by 100 (an integer)
--   would throw the cents away in SQLite; 100.0 keeps them.

select g.name, g.currency,
       count(*)                   as expense_count,
       sum(e.amount_cents) / 100.0 as total
from groups g
join expenses e on e.group_id = g.id
group by g.id
order by total desc;
