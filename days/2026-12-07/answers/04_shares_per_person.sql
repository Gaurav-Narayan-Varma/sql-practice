-- Difficulty: 3 of 5
-- Tables: answers/00_schema.sql (design step first). Amounts are integer cents.
--
-- How much does each person's share of expenses come to, in each group they're
-- in? Show the group name, the person's name, and the sum as share_cents.
-- Sort by group name, then share_cents biggest first, then name.
--
-- Output columns: group_name, name, share_cents

--
-- Why it works:
--   expense_shares has no group_id, so the group comes through expenses. Group by
--   the pair (group, person): grouping by person alone would add up Tom's shares
--   in euros and in pounds together.

select g.name as group_name, u.name, sum(s.share_cents) as share_cents
from expense_shares s
join expenses e on e.id = s.expense_id
join groups   g on g.id = e.group_id
join users    u on u.id = s.user_id
group by g.id, u.id
order by g.name, share_cents desc, u.name;
