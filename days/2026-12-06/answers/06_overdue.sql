-- 06 · Overdue
-- Difficulty: 3 of 5
-- Concepts: date arithmetic, and, cast
--
-- Today is 2026-12-06. List the loans that are still out AND past their due
-- date: the member's name, the book's title, and how many whole days overdue
-- as days_overdue. Most overdue first.
--
-- Output columns: name, title, days_overdue
-- Order matters: yes
--
-- Why it works:
--   Two conditions must both hold: not returned, and due before today. Using <
--   rather than <= leaves out the book due today. Dates stored as 'YYYY-MM-DD'
--   text compare correctly as text, which is why < works on them.

select m.name,
       b.title,
       cast(julianday('2026-12-06') - julianday(l.due_on) as integer) as days_overdue
from loans l
join members m on m.id = l.member_id
join books   b on b.id = l.book_id
where l.returned_on is null
  and l.due_on < '2026-12-06'
order by days_overdue desc;
