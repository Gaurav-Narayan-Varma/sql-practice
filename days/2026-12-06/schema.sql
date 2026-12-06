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
