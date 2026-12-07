-- Difficulty: 4 of 5
-- Tables: answers/00_schema.sql (design step first). Amounts are integer cents.
--
-- Which members have never paid for an expense in a group they belong to? Show
-- the group name and the member's name, sorted by group name then member name.
--
-- Output columns: group_name, name

--
-- Why it works:
--   Start from memberships, not users: the question is about a person in a group.
--   Maya has paid in the Lisbon trip but never in the Climbing club, so a check on
--   paid_by alone would miss her. The subquery has to match both columns.

select g.name as group_name, u.name
from group_members gm
join groups g on g.id = gm.group_id
join users  u on u.id = gm.user_id
where not exists (
  select 1 from expenses e
  where e.group_id = gm.group_id and e.paid_by = gm.user_id
)
order by g.name, u.name;
