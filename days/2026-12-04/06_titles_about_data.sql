-- Difficulty: 2 of 5
--
-- Find every post whose title contains the word "data" anywhere in it,
-- in any capitalisation ("Data", "database" ...). Show just the title.
--
-- Output columns: title

select title
from posts
where lower(title) like '%data%'
