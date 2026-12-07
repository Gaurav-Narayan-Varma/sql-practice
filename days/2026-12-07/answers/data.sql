-- Rows for the reference design. "Today" is 2026-12-07.

insert into users (id, name, email, created_on) values
  (1, 'Maya Chen',   'maya@example.com',  '2025-03-02'),
  (2, 'Tom Walsh',   'tom@example.com',   '2025-03-02'),
  (3, 'Priya Nair',  'priya@example.com', '2025-06-18'),
  (4, 'Omar Haddad', 'omar@example.com',  '2025-07-01'),
  (5, 'Sofia Rossi', 'sofia@example.com', '2026-08-14'),
  (6, 'Liam Byrne',  'liam@example.com',  '2026-09-11'),
  (7, 'Aisha Bello', 'aisha@example.com', '2026-11-30');   -- signed up, no groups yet

insert into groups (id, name, currency, created_by, created_on) values
  (1, 'Lisbon trip',   'EUR', 1, '2026-09-01'),
  (2, 'Flat 4B',       'GBP', 3, '2026-08-15'),
  (3, 'Climbing club', 'GBP', 4, '2026-07-01');

insert into group_members (group_id, user_id, role, joined_on) values
  (1, 1, 'admin',  '2026-09-01'),
  (1, 2, 'member', '2026-09-01'),
  (1, 3, 'member', '2026-09-02'),
  (1, 4, 'member', '2026-09-03'),
  (2, 3, 'admin',  '2026-08-15'),
  (2, 5, 'member', '2026-08-15'),
  (2, 6, 'member', '2026-10-01'),
  (3, 4, 'admin',  '2026-07-01'),
  (3, 2, 'admin',  '2026-07-03'),
  (3, 1, 'member', '2026-07-10'),
  (3, 6, 'member', '2026-09-12');

insert into expenses (id, group_id, paid_by, description, amount_cents, spent_on) values
  ( 1, 1, 1, 'Flights',           84000, '2026-09-10'),
  ( 2, 1, 2, 'Apartment',        120000, '2026-09-12'),
  ( 3, 1, 2, 'Taxi from airport',  2400, '2026-10-01'),
  ( 4, 1, 3, 'Tram passes',        3200, '2026-10-02'),
  ( 5, 1, 1, 'Dinner at Taberna',  9000, '2026-10-03'),
  ( 6, 1, 4, 'Pastéis de nata',    1260, '2026-10-04'),
  ( 7, 1, 3, 'Fado tickets',      10000, '2026-10-05'),
  ( 8, 2, 3, 'Internet November',  3000, '2026-11-01'),
  ( 9, 2, 5, 'Cleaning supplies',  2350, '2026-11-05'),
  (10, 2, 3, 'Electricity October',14700, '2026-11-08'),
  (11, 2, 5, 'Pizza night',        4200, '2026-11-21'),
  (12, 3, 4, 'Rope',              18000, '2026-07-20'),
  (13, 3, 2, 'Gym day passes',     4800, '2026-09-20'),
  (14, 3, 4, 'Chalk',              1500, '2026-11-30'),
  (15, 3, 2, 'Van fuel',           6000, '2026-12-01');

insert into expense_shares (expense_id, user_id, share_cents) values
  ( 1, 1, 21000), ( 1, 2, 21000), ( 1, 3, 21000), ( 1, 4, 21000),
  ( 2, 1, 30000), ( 2, 2, 30000), ( 2, 3, 30000), ( 2, 4, 30000),
  ( 3, 2,   800), ( 3, 4,  1600),
  ( 4, 1,   800), ( 4, 2,   800), ( 4, 3,   800), ( 4, 4,   800),
  ( 5, 1,  3000), ( 5, 2,  3000), ( 5, 3,  3000),
  ( 6, 1,   315), ( 6, 2,   315), ( 6, 3,   315), ( 6, 4,   315),
  ( 7, 1,  2500), ( 7, 2,  2500), ( 7, 3,  2500), ( 7, 4,  2500),
  ( 8, 3,  1000), ( 8, 5,  1000), ( 8, 6,  1000),
  ( 9, 3,   784), ( 9, 5,   783), ( 9, 6,   783),
  (10, 3,  4900), (10, 5,  4900), (10, 6,  4800),          -- adds up to 14600, not 14700
  (11, 3,  2100), (11, 5,  2100),
  (12, 4,  6000), (12, 2,  6000), (12, 1,  6000),
  (13, 2,  1200), (13, 1,  1200), (13, 6,  1200), (13, 4,  1200),
  (15, 2,  2000), (15, 6,  2000), (15, 1,  2000);
  -- expense 14 (Chalk) has no shares: the split was never saved

insert into settlements (id, group_id, from_user, to_user, amount_cents, settled_on) values
  (1, 1, 3, 2, 30000, '2026-10-20'),
  (2, 1, 4, 1, 20000, '2026-10-22'),
  (3, 1, 3, 1,  5000, '2026-11-02'),
  (4, 2, 6, 3,  3000, '2026-11-25'),
  (5, 3, 1, 4,  6000, '2026-11-10');
