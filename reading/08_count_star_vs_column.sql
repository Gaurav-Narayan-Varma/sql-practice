-- 08 · count(*) versus count(column)
-- Concepts: left join, group by, count
--
-- Read the query and predict the output table: the columns, the rows,
-- and the values in them. Write it below, then compare with
-- reading/answers/08_count_star_vs_column.md  (or run: python3 read.py 08)

select u.name,
       count(*)    as a,
       count(p.id) as b
from users u
left join posts p on p.user_id = u.id
where u.country in ('US', 'NG')
group by u.id;

-- My predicted output:
--
--
--
