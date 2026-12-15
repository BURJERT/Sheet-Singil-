-- Sheet, Singil! upgrade v5. Run in Supabase: SQL Editor > New query > Run. Safe to run again.
-- Adds the class fund: a "class fund" tick on contributions, and a table for withdrawals (and extra money in).
-- Run this BEFORE you upload the new website files.

alter table contributions add column if not exists fund boolean not null default false;

create table if not exists fund_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  kind text not null default 'out' check (kind in ('out','in')),   -- out = withdrawal, in = extra money added
  date date not null,
  amount numeric(12,2) not null check (amount > 0),
  purpose text not null default '',
  note text not null default '',
  created_at timestamptz default now()
);
alter table fund_entries enable row level security;
drop policy if exists "own rows" on fund_entries;
create policy "own rows" on fund_entries for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
