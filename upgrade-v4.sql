-- Sheet, Singil! upgrade v4. Run in Supabase: SQL Editor > New query > Run. Safe to run again.
-- Adds regular (weekly) payments to contributions. Run this BEFORE you upload the new website files.
alter table contributions add column if not exists kind text not null default 'once';
alter table contributions add column if not exists weeks integer not null default 0;
