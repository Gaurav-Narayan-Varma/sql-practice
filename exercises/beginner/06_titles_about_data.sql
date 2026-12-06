-- 06 · Searching text  (Beginner)
-- Concepts: like, wildcards, lower()
--
-- Find every post whose title contains the word "data" anywhere in it,
-- in any capitalisation ("Data", "database" ...). Show just the title.
--
-- Output columns: title
-- Order matters: no
--
-- Hint: like with % matches any run of characters: '%data%' means "data" anywhere.
-- Hint: Compare lowercase to lowercase: lower(title) like '%data%'
--
-- Check it: python3 check.py 06
-- Write your query below this line.

select title
from posts
where lower(title) like '%data%'