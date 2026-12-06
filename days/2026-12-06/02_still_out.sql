-- Difficulty: 1 of 5
--
-- Which loans haven't been returned yet? Show the loan id, book_id and
-- borrowed_on, oldest loan first.
--
-- Output columns: id, book_id, borrowed_on

select id, book_id, borrowed_on
from loans
where returned_on is null
order by borrowed_on asc