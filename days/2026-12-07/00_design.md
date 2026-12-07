# 2026-12-07 · Design first: splitting the bill

You're the first backend engineer at **Tabby**, an app for friends who share costs:
a trip, a flat, a club. Before any queries, design the tables. Write your
`create table` statements in `00_schema.sql`, then run `python3 check.py 0`.

Don't open `answers/` until you've committed to a design.

## The feature

- People sign up with a name and an email. One email, one account.
- Anyone can start a **group** ("Lisbon trip", "Flat 4B"). Each group uses one
  currency. People join groups; a person can be in many groups. The person who
  starts a group is its admin, and admins can make other members admins.
  The app shows when each person joined each group.
- Any member can log an **expense** in a group: what it was, the amount, the day it
  was spent, and which member paid.
- An expense is **split** between some of the group's members, not always all of
  them, and not always equally: "Dinner, 90.00, Maya paid; Maya 30, Tom 30, Priya 30",
  or "Taxi, 24.00, Tom paid; Tom 8, Omar 16". The payer may or may not be in the split.
- Members **settle up** by paying each other back outside the app ("Tom paid
  Maya 40.00") and record it so balances go down.

## What the app has to answer

Your design should make each of these one query (they become today's challenges):

1. Every expense in a group, newest first.
2. How much each group has spent in total.
3. Who paid for what, by name.
4. How much each person's share comes to, per group.
5. Expenses whose split doesn't add up to the amount (bugs happen).
6. Members who have never paid for anything in a group they belong to.
7. Each member's balance in a group: are they owed money, or do they owe?
8. One person's running balance over time.

## Decide, and be ready to say why

- Where does a member's role and join date live? Not on `users`, why?
- How do you store money?
- What stops the same person from being in a group twice, or in one split twice?
- Can someone pay for an expense in a group they aren't in? Can your schema refuse it?
- Is a settlement a kind of expense, or its own table?
- What should you *not* store, because it can be computed?

When `check.py 0` is happy, run `python3 check.py 0 --compare` and read
`answers/00_schema.sql`. The challenges use that design, not yours.
