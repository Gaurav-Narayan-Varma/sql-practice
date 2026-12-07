-- Difficulty: 5 of 5
-- Tables: answers/00_schema.sql (design step first). Amounts are integer cents.
--
-- Maya's balance in the Lisbon trip, step by step. One row per expense or
-- settlement in that group that changes her balance (she paid it, has a share in
-- it, or sent or received the settlement):
--   happened_on   the expense's spent_on or the settlement's settled_on
--   what          the expense's description, or 'settle up' for a settlement
--   change_cents  how that one row moves her balance (same rules as 07)
--   running_cents her balance after it
-- In date order; on the same day, expenses before settlements.
--
-- Output columns: happened_on, what, change_cents, running_cents

--
-- Why it works:
--   Collapse each event to one signed change first (an expense she paid AND has a
--   share in nets out on one row), then a window sum with an order by adds up
--   everything up to and including the current row. The kind column is only there
--   to sort same-day events; the outer query leaves it out.

with events as (
  select e.spent_on as happened_on, e.description as what, 0 as kind, e.id,
         (case when e.paid_by = 1 then e.amount_cents else 0 end)
         - coalesce(s.share_cents, 0) as change_cents
  from expenses e
  left join expense_shares s on s.expense_id = e.id and s.user_id = 1
  where e.group_id = 1 and (e.paid_by = 1 or s.user_id is not null)
  union all
  select settled_on, 'settle up', 1, id,
         case when from_user = 1 then amount_cents else -amount_cents end
  from settlements
  where group_id = 1 and 1 in (from_user, to_user)
)
select happened_on, what, change_cents,
       sum(change_cents) over (order by happened_on, kind, id) as running_cents
from events
order by happened_on, kind, id;
