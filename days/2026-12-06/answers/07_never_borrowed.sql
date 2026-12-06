-- 07 · Never borrowed
-- Difficulty: 4 of 5
-- Concepts: not exists or left join ... is null
--
-- Which books have never been lent out, not even once?
-- Show the title and author.
--
-- Output columns: title, author
-- Order matters: no
--
-- Why it works:
--   The subquery is checked once per book: "is there any loan for this book?"
--   left join loans ... where l.id is null gives the same answer: the books whose
--   join found nothing have nulls on the loans side.

select b.title, b.author
from books b
where not exists (
  select 1 from loans l where l.book_id = b.id
);
