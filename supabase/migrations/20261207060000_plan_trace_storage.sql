-- Run once in a Supabase project dedicated to this platform (NOT the Kacha project).
create table if not exists pt_docs (name text primary key, body jsonb not null, updated_at timestamptz default now());
alter table pt_docs enable row level security;  -- no policies: only the service-role key (server) can read or write
insert into storage.buckets (id, name, public) values ('plans', 'plans', false) on conflict do nothing;
revoke all on table public.pt_docs from anon, authenticated;
