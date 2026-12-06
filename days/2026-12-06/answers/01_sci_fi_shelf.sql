-- Difficulty: 1 of 5
--
-- List every sci-fi book: its title and published_year, newest first.
--
-- Output columns: title, published_year
--
-- Why it works:
--   where picks the rows; order by ... desc puts the biggest year first.

select title, published_year
from books
where genre = 'sci-fi'
order by published_year desc;
