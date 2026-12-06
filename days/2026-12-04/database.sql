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

-- Data

insert into users (id, name, email, country, is_active, created_at) values
  (1,  'Ava Patel',     'ava@example.com',   'US', 1, '2025-03-14 09:30'),
  (2,  'Ben Okafor',    'ben@example.com',   'NG', 1, '2025-04-02 18:05'),
  (3,  'Chloe Martin',  'chloe@example.com', 'FR', 1, '2025-05-21 11:12'),
  (4,  'Diego Ramos',   'diego@example.com', 'MX', 0, '2025-06-09 07:45'),
  (5,  'Emma Schulz',   'emma@example.com',  'DE', 1, '2025-07-30 14:20'),
  (6,  'Farah Khan',    'farah@example.com', 'US', 1, '2025-09-11 20:02'),
  (7,  'Gus Lindqvist', 'gus@example.com',   'SE', 0, '2025-10-03 08:15'),
  (8,  'Hana Sato',     'hana@example.com',  'JP', 1, '2025-11-18 23:40'),
  (9,  'Ivan Petrov',   'ivan@example.com',  'US', 1, '2026-01-07 10:00'),
  (10, 'Jade Nguyen',   'jade@example.com',  'FR', 1, '2026-02-14 16:35'),
  (11, 'Kofi Mensah',   'kofi@example.com',  'NG', 1, '2026-03-22 12:10'),
  (12, 'Lena Vogel',    'lena@example.com',  'DE', 0, '2026-04-05 09:55');

insert into posts (id, user_id, title, status, views, created_at) values
  (1,  1,  'Getting started with Postgres',   'published', 1840, '2025-03-20 10:00'),
  (2,  1,  'Indexes explained',               'published', 2310, '2025-05-02 09:00'),
  (3,  1,  'Why LEFT JOIN matters',           'published',  960, '2025-08-15 12:30'),
  (4,  1,  'Notes on window functions',       'draft',        0, '2026-02-01 08:00'),
  (5,  2,  'My first API in Node',            'published',  720, '2025-04-10 19:00'),
  (6,  2,  'Async/await pitfalls',            'published', 1290, '2025-07-04 15:45'),
  (7,  2,  'Testing database code',           'draft',        0, '2026-01-19 21:10'),
  (8,  3,  'A gentle intro to CSS grid',      'published', 3050, '2025-06-01 13:00'),
  (9,  3,  'Dark mode done right',            'published', 1475, '2025-12-12 17:25'),
  (10, 4,  'Moving to Kotlin',                'published',  410, '2025-06-20 06:30'),
  (11, 5,  'Data modelling basics',           'published', 1120, '2025-08-02 11:00'),
  (12, 5,  'Normal forms without tears',      'published', 2675, '2025-10-28 10:40'),
  (13, 5,  'Draft: sharding notes',           'draft',        0, '2026-03-03 09:15'),
  (14, 5,  'CTEs vs subqueries',              'published', 1590, '2026-04-18 14:00'),
  (15, 6,  'Designing a REST API',            'published',  880, '2025-09-25 16:00'),
  (16, 6,  'GraphQL in practice',             'draft',        0, '2025-11-02 13:20'),
  (17, 7,  'Rust for web devs',               'published',  530, '2025-10-10 09:05'),
  (18, 8,  'Learning SQL in 30 days',         'published', 4120, '2025-12-01 07:00'),
  (19, 8,  'Counting things correctly',       'published', 2240, '2026-01-25 20:30'),
  (20, 8,  'Date math in SQL',                'draft',        0, '2026-05-09 18:00'),
  (21, 10, 'Shipping side projects',          'published',  640, '2026-03-01 12:00'),
  (22, 10, 'What I learned from code review', 'published', 1015, '2026-06-14 10:30');
