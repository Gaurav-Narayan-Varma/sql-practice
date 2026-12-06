-- 08 · Every member's tally
-- Difficulty: 4 of 5
-- Concepts: left join, count(column), filter
--
-- Show EVERY member, including anyone who has never borrowed, with:
-- their name, their total number of loans as loans, and how many books they
-- have out right now as books_out. Sort by name.
--
-- Output columns: name, loans, books_out
-- Order matters: yes
--
-- Why it works:
--   The left join keeps Noah, who has never borrowed, as one row with null loan
--   columns. count(l.id) skips nulls so he gets 0, where count(*) would give 1.
--   filter narrows one aggregate to some rows of the group, without a second query.

select m.name,
       count(l.id)                                     as loans,
       count(l.id) filter (where l.returned_on is null) as books_out
from members m
left join loans l on l.member_id = m.id
group by m.id
order by m.name;
