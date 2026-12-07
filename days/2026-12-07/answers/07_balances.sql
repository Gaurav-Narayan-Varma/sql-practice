-- Difficulty: 4 of 5
-- Tables: answers/00_schema.sql (design step first). Amounts are integer cents.
--
-- Each member's balance in each group, as balance_cents:
--   what they paid for expenses − their shares
--   + settlements they paid − settlements they received
-- Positive means the group owes them; negative means they owe. Include every
-- member. Sort by group name, then balance biggest first, then name.
--
-- Output columns: group_name, name, balance_cents
--
-- Careful: joining expenses, shares and settlements all onto members at once
-- multiplies rows, and sums count things more than once. Check one person by hand.

--
-- Why it works:
--   Each source becomes rows of (group, person, signed amount) first, stacked with
--   union all, so every amount appears exactly once; then one group by adds them
--   up. union (without all) would merge two identical amounts into one. The left
--   join from group_members keeps anyone with no activity, at 0. A group's balances
--   should add up to 0; they do for Lisbon, but not where 05 found a broken split.
--   Maya's Lisbon balance here is where 08's running total ends.

with ledger as (
  select group_id, paid_by as user_id, amount_cents as cents from expenses
  union all
  select e.group_id, s.user_id, -s.share_cents
  from expense_shares s join expenses e on e.id = s.expense_id
  union all
  select group_id, from_user, amount_cents from settlements
  union all
  select group_id, to_user, -amount_cents from settlements
)
select g.name as group_name, u.name,
       coalesce(sum(l.cents), 0) as balance_cents
from group_members gm
join groups g on g.id = gm.group_id
join users  u on u.id = gm.user_id
left join ledger l on l.group_id = gm.group_id and l.user_id = gm.user_id
group by gm.group_id, gm.user_id
order by g.name, balance_cents desc, u.name;
