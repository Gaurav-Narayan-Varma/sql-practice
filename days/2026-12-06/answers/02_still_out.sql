-- Difficulty: 1 of 5
--
-- Which loans haven't been returned yet? Show the loan id, book_id and
-- borrowed_on, oldest loan first.
--
-- Output columns: id, book_id, borrowed_on
--
-- Why it works:
--   null means "no value", so null = null isn't true, it's unknown, and where
--   drops the row. is null and is not null are the only reliable tests.

select id, book_id, borrowed_on
from loans
where returned_on is null
order by borrowed_on;
