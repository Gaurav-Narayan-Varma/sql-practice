-- Difficulty: 3 of 5
-- Tables: answers/00_schema.sql (design step first). Amounts are integer cents.
--
-- Find the expenses whose shares don't add up to the expense's amount, including
-- any expense with no shares at all. Show the group name, description,
-- amount_cents, and the shares' total as split_cents (0 when there are none).
-- Oldest first.
--
-- Output columns: group_name, description, amount_cents, split_cents

--
-- Why it works:
--   An inner join would drop Chalk, which has no shares. The left join keeps it,
--   but sum() over nothing is null, and amount <> null is unknown, not true: the
--   having would drop it anyway. coalesce turns the null into 0 in both places.

select g.name as group_name, e.description, e.amount_cents,
       coalesce(sum(s.share_cents), 0) as split_cents
from expenses e
join groups g on g.id = e.group_id
left join expense_shares s on s.expense_id = e.id
group by e.id
having e.amount_cents <> coalesce(sum(s.share_cents), 0)
order by e.spent_on;
