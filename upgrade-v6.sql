-- Sheet, Singil! upgrade v6. Run in Supabase: SQL Editor > New query > Run. Safe to run again.
-- Class fund fairness: every withdrawal is shared among students, and each student keeps a balance.
-- Run this BEFORE you upload the new website files (after upgrade-v5.sql).
alter table fund_entries add column if not exists split text not null default 'all';
alter table fund_entries add column if not exists share_ids jsonb not null default '[]';
alter table students add column if not exists fund_carry numeric(12,2) not null default 0;
