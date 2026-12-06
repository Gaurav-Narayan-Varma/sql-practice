-- 07 · A date range  (Beginner)
-- Concepts: comparing dates, half-open ranges
--
-- List the posts created from 10 October 2025 through 12 December 2025,
-- including both of those days. Show title and created_at, oldest first.
--
-- Output columns: title, created_at
-- Order matters: yes
--
-- Why it works:
--   '2025-12-12 17:25' sorts after '2025-12-12', so between ... and '2025-12-12'
--   drops posts from later that day. "From the start of day one, up to but not
--   including the day after" is the reliable way to ask for whole days.

select title, created_at
from posts
where created_at >= '2025-10-10'
  and created_at <  '2025-12-13'
order by created_at;
