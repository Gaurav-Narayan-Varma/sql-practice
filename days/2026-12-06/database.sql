-- 2026-12-06 · A small town library
--
-- Three tables: who borrows (members), what they borrow (books),
-- and each time a book goes out (loans).
--
--   members 1 ──< loans >── 1 books
--
-- A member can have many loans, and a book can be lent many times.
-- Loans run 21 days. "Today" for these challenges is 2026-12-06.

create table members (
  id         integer primary key,
  name       text    not null,
  city       text    not null,
  joined_on  text    not null    -- 'YYYY-MM-DD'
);

create table books (
  id              integer primary key,
  title           text    not null,
  author          text    not null,
  genre           text    not null,   -- fiction, sci-fi, mystery, cooking, science
  published_year  integer not null,
  pages           integer not null
);

create table loans (
  id           integer primary key,
  member_id    integer not null references members(id),
  book_id      integer not null references books(id),
  borrowed_on  text    not null,   -- 'YYYY-MM-DD'
  due_on       text    not null,   -- borrowed_on + 21 days
  returned_on  text                -- null while the book is still out
);

-- Data

insert into members (id, name, city, joined_on) values
  (1, 'Maya Chen',    'Leeds',      '2024-02-11'),
  (2, 'Tom Walsh',    'York',       '2023-09-30'),
  (3, 'Priya Nair',   'Leeds',      '2025-01-15'),
  (4, 'Omar Haddad',  'Manchester', '2025-06-02'),
  (5, 'Sofia Rossi',  'York',       '2026-03-19'),
  (6, 'Liam Byrne',   'Leeds',      '2026-08-07'),
  (7, 'Aisha Bello',  'Manchester', '2024-11-23'),
  (8, 'Noah Fischer', 'York',       '2026-10-01');

insert into books (id, title, author, genre, published_year, pages) values
  ( 1, 'The Salt Orchard',      'Ines Varga',   'fiction', 2019, 312),
  ( 2, 'Night Trains',          'Ruth Okoye',   'fiction', 2022, 268),
  ( 3, 'A Map of Small Rivers', 'Daniel Price', 'fiction', 2015, 401),
  ( 4, 'Orbit of Glass',        'K. M. Holt',   'sci-fi',  2021, 455),
  ( 5, 'The Last Relay',        'K. M. Holt',   'sci-fi',  2024, 388),
  ( 6, 'Cold Signal',           'Ana Duarte',   'sci-fi',  2018, 297),
  ( 7, 'Saltwater Engines',     'Leo March',    'sci-fi',  2025, 342),
  ( 8, 'Bread at Home',         'Hana Ito',     'cooking', 2020, 224),
  ( 9, 'One Pot Winter',        'Sam Greer',    'cooking', 2023, 190),
  (10, 'The Spice Ledger',      'Hana Ito',     'cooking', 2016, 256),
  (11, 'How Bridges Stand',     'Mira Kovac',   'science', 2017, 330),
  (12, 'The Patient Atom',      'Joel Abara',   'science', 2021, 288),
  (13, 'Tidewater',             'Ruth Okoye',   'mystery', 2020, 350),
  (14, 'The Quiet Witness',     'Paul Mercer',  'mystery', 2023, 372),
  (15, 'Lantern Street',        'Paul Mercer',  'mystery', 2018, 318),
  (16, 'Field Notes on Moss',   'Mira Kovac',   'science', 2024, 176);

insert into loans (id, member_id, book_id, borrowed_on, due_on, returned_on) values
  ( 1, 1,  1, '2026-09-02', '2026-09-23', '2026-09-18'),
  ( 2, 1,  4, '2026-09-20', '2026-10-11', '2026-10-05'),
  ( 3, 1,  5, '2026-10-08', '2026-10-29', '2026-10-25'),
  ( 4, 1, 13, '2026-11-02', '2026-11-23', null),
  ( 5, 1,  7, '2026-11-28', '2026-12-19', null),
  ( 6, 2, 13, '2026-09-05', '2026-09-26', '2026-09-21'),
  ( 7, 2, 14, '2026-09-25', '2026-10-16', '2026-10-10'),
  ( 8, 2, 15, '2026-10-14', '2026-11-04', '2026-10-30'),
  ( 9, 2,  4, '2026-11-10', '2026-12-01', null),
  (10, 3,  8, '2026-09-03', '2026-09-24', '2026-09-15'),
  (11, 3,  9, '2026-09-17', '2026-10-08', '2026-10-01'),
  (12, 3, 10, '2026-10-04', '2026-10-25', '2026-10-20'),
  (13, 3,  8, '2026-10-25', '2026-11-15', '2026-11-08'),
  (14, 3,  2, '2026-11-20', '2026-12-11', null),
  (15, 4, 11, '2026-09-10', '2026-10-01', '2026-10-02'),
  (16, 4, 12, '2026-10-05', '2026-10-26', '2026-10-29'),
  (17, 4,  4, '2026-10-12', '2026-11-02', '2026-10-30'),
  (18, 4,  5, '2026-11-01', '2026-11-22', '2026-11-19'),
  (19, 5,  1, '2026-09-22', '2026-10-13', '2026-10-12'),
  (20, 5,  2, '2026-10-15', '2026-11-05', '2026-11-03'),
  (21, 5, 15, '2026-11-05', '2026-11-26', '2026-11-20'),
  (22, 5,  3, '2026-11-09', '2026-11-30', null),
  (23, 6, 14, '2026-10-12', '2026-11-02', '2026-10-26'),
  (24, 6,  5, '2026-11-25', '2026-12-16', null),
  (25, 7,  9, '2026-10-03', '2026-10-24', '2026-10-17'),
  (26, 7,  8, '2026-11-12', '2026-12-03', '2026-11-26'),
  (27, 7, 12, '2026-11-15', '2026-12-06', null),
  (28, 2,  1, '2026-11-22', '2026-12-13', null);
