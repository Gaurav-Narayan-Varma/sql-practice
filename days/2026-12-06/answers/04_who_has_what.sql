-- 04 · Who has what
-- Difficulty: 2 of 5
-- Concepts: joining three tables
--
-- For every book that is out right now, show who has it (the member's name),
-- the book's title, and its due_on date. Earliest due date first.
--
-- Output columns: name, title, due_on
-- Order matters: yes
--
-- Why it works:
--   Start from the table in the middle (loans) and join out to each side.
--   Each join adds the columns of one more table to every loan row.

select m.name, b.title, l.due_on
from loans l
join members m on m.id = l.member_id
join books   b on b.id = l.book_id
where l.returned_on is null
order by l.due_on;
