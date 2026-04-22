-- Run this once in the Supabase SQL editor for this project.
-- Creates the generic key-value store used by the serverless API, and
-- seeds the row the countdown app reads/writes.

create table if not exists app_state (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz not null default now()
);

insert into app_state (key, value) values ('countdowns', '[]'::jsonb)
  on conflict (key) do nothing;
