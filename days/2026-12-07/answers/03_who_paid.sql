-- Difficulty: 2 of 5
-- Tables: answers/00_schema.sql (design step first). Amounts are integer cents.
--
-- Who paid for what in Flat 4B? Show spent_on, the description, and the payer's
-- name as paid_by. Oldest first.
--
-- Output columns: spent_on, description, paid_by

--
-- Why it works:
--   paid_by holds a user id; joining users turns it into a name. The column is
--   named for its role (who paid), not for the table it points at, which is why
--   the join reads u.id = e.paid_by rather than u.id = e.user_id.

select e.spent_on, e.description, u.name as paid_by
from expenses e
join groups g on g.id = e.group_id
join users  u on u.id = e.paid_by
where g.name = 'Flat 4B'
order by e.spent_on;
