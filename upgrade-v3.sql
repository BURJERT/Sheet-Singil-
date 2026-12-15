-- Sheet, Singil! upgrade v3. Run in Supabase: SQL Editor > New query > Run. Safe to run again.
-- Adds the class time to attendance records. Run this BEFORE you upload the new website files.
alter table attendance add column if not exists session_time text not null default '';
