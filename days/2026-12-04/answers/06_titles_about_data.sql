-- Difficulty: 2 of 5
--
-- Find every post whose title contains the word "data" anywhere in it,
-- in any capitalisation ("Data", "database" ...). Show just the title.
--
-- Output columns: title
--
-- Why it works:
--   % stands for any run of characters, including none, so '%data%' finds
--   "data" at the start, middle or end. SQLite's like ignores case anyway,
--   but PostgreSQL's does not: lower() (or Postgres's ilike) makes it work in both.

select title
from posts
where lower(title) like '%data%';
