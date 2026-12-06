-- A tiny blog database: people (users) and the things they write (posts).
-- posts.user_id points to users.id.

create table users (
  id          integer primary key,
  name        text    not null,
  email       text    not null,
  country     text    not null,   -- two-letter country code
  is_active   integer not null,   -- 1 = active, 0 = inactive
  created_at  text    not null    -- 'YYYY-MM-DD HH:MM'
);

create table posts (
  id          integer primary key,
  user_id     integer not null references users(id),
  title       text    not null,
  status      text    not null,   -- 'published' or 'draft'
  views       integer not null,
  created_at  text    not null
);
