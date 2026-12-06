-- 03 · Genre by genre
-- Difficulty: 2 of 5
-- Concepts: group by, count, avg, round
--
-- For each genre, show the genre, how many books it has as book_count, and
-- their average page count rounded to a whole number as avg_pages.
-- Most books first; break ties by genre A to Z.
--
-- Output columns: genre, book_count, avg_pages
-- Order matters: yes
--
-- Why it works:
--   Each aggregate summarises the books in its genre. The second sort key only
--   decides between genres with the same count.

select genre,
       count(*)          as book_count,
       round(avg(pages)) as avg_pages
from books
group by genre
order by book_count desc, genre;
