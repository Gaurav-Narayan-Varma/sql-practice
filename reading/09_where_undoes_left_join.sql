-- 09 · A where that undoes the left join
-- Concepts: left join, where on the right table
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/09_where_undoes_left_join.md  (or run: python3 read.py 09)

select u.name, count(p.id) as published
from users u
left join posts p on p.user_id = u.id
where p.status = 'published'
group by u.id;

-- My predicted output:
--
--
--
