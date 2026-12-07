-- Reference design: splitting the bill
--
-- Six tables. Read the diagram, then the reasons beside each table.
--
--   users 1 ──< group_members >── 1 groups
--                    │  (group_id, user_id)
--                    ├──< expenses      (group_id, paid_by)
--                    └──< settlements   (group_id, from_user) and (group_id, to_user)
--
--   expenses 1 ──< expense_shares >── 1 users
--
--   group_members   users × groups, plus role and joined_on
--   expense_shares  expenses × users, plus share_cents
--
-- Both junction tables carry facts of their own. A role isn't a fact about a
-- person (Tom is an admin in one group, not another) or about a group; it's a fact
-- about that person IN that group, so it lives on the pair. Same for a share.
--
-- Money is integer cents. Floats can't hold 0.1 exactly, and sums of them drift.
-- The currency is on groups, since every amount in a group uses it.
--
-- Not stored: balances, totals, "settled" flags. They follow from the rows, and a
-- stored copy goes stale the first time someone edits an expense.
--
-- Note: groups is a keyword in some databases (MySQL 8 reserves it). SQLite and
-- Postgres accept it as a table name; elsewhere you'd quote it or pick another name.

create table users (
  id          integer primary key,
  name        text    not null,
  email       text    not null unique,     -- one email, one account
  created_on  text    not null             -- 'YYYY-MM-DD'
);

create table groups (
  id          integer primary key,
  name        text    not null,
  currency    text    not null,            -- 'EUR', 'GBP': one per group
  created_by  integer not null references users(id),
  created_on  text    not null
);

-- Membership. The pair is the key, so nobody can join the same group twice, and no
-- surrogate id is needed. Who created the group is on groups; who is an admin now is
-- here, because admins can change.
create table group_members (
  group_id    integer not null references groups(id),
  user_id     integer not null references users(id),
  role        text    not null default 'member' check (role in ('admin', 'member')),
  joined_on   text    not null,
  primary key (group_id, user_id)
);

-- paid_by isn't a plain reference to users: (group_id, paid_by) must be a row of
-- group_members, so the database itself refuses a payer who isn't in the group.
-- A composite foreign key can do that because group_members' key is the pair.
create table expenses (
  id            integer primary key,
  group_id      integer not null references groups(id),
  paid_by       integer not null,
  description   text    not null,
  amount_cents  integer not null check (amount_cents > 0),
  spent_on      text    not null,
  foreign key (group_id, paid_by) references group_members(group_id, user_id)
);

-- One row per person in the split, with that person's part. Splits are uneven, so a
-- list of who's in isn't enough: the amount goes on the row. Splitting equally is
-- just the app filling in equal amounts.
--
-- What the schema can't enforce: that the shares add up to the expense's amount (a
-- rule across rows, which needs the app or a trigger), or that each person is in the
-- expense's group (shares has no group_id to pair with; you could copy it here and
-- use another composite key, at the cost of storing it twice). Challenge 05 hunts for
-- the first kind of slip.
create table expense_shares (
  expense_id   integer not null references expenses(id),
  user_id      integer not null references users(id),
  share_cents  integer not null check (share_cents >= 0),
  primary key (expense_id, user_id)
);

-- A settlement could be squeezed into expenses ("an expense Tom paid, all of it
-- Maya's share"), and some apps do that. A table of its own keeps reports of spending
-- honest: paying back a friend isn't spending. Both people must be in the group.
create table settlements (
  id            integer primary key,
  group_id      integer not null references groups(id),
  from_user     integer not null,
  to_user       integer not null,
  amount_cents  integer not null check (amount_cents > 0),
  settled_on    text    not null,
  check (from_user <> to_user),
  foreign key (group_id, from_user) references group_members(group_id, user_id),
  foreign key (group_id, to_user)   references group_members(group_id, user_id)
);
