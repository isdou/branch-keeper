create extension if not exists pgcrypto;

create table if not exists branch_keeper_records (
  id uuid primary key default gen_random_uuid(),
  record_type text not null,
  record_key text not null,
  user_id text,
  payload jsonb not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (record_type, record_key)
);

create index if not exists branch_keeper_records_user_type_idx
  on branch_keeper_records (user_id, record_type);

create index if not exists branch_keeper_records_type_idx
  on branch_keeper_records (record_type);

alter table branch_keeper_records enable row level security;

-- The service-role key is used only by the server-side MCP function.
-- No browser or plugin client should receive it.
