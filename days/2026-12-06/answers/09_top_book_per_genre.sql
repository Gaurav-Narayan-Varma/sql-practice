-- 09 · Most borrowed in each genre
-- Difficulty: 5 of 5
-- Concepts: with (CTE), count, row_number() over
--
-- For each genre that has had any loans, find its most borrowed book. Show genre,
-- title, and the number of loans as times_borrowed. If books tie, pick the one
-- whose title comes first A to Z. One row per genre, sorted by genre.
--
-- Output columns: genre, title, times_borrowed
-- Order matters: yes
--
-- Why it works:
--   You can't put a window function in where, so the ranking happens in one step
--   and the filtering in the next. Adding title to the window's order by settles
--   ties: sci-fi and mystery both have books tied for most loans. rank() instead
--   of row_number() would keep every tied book.

with counts as (
  select b.genre, b.title, count(*) as times_borrowed
  from books b
  join loans l on l.book_id = b.id
  group by b.id
),
ranked as (
  select genre, title, times_borrowed,
         row_number() over (
           partition by genre
           order by times_borrowed desc, title
         ) as rn
  from counts
)
select genre, title, times_borrowed
from ranked
where rn = 1
order by genre;
