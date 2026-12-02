-- The Pause: shared customer activity records
-- Run in Supabase Dashboard > SQL Editor if the table/policies are not already present.
create table if not exists public.pause_activity (
  id text primary key,
  created_at timestamptz not null default now(),
  customer text not null default 'Guest',
  activity text not null,
  item text not null default '',
  details text not null default ''
);

alter table public.pause_activity enable row level security;

drop policy if exists "Allow public activity inserts" on public.pause_activity;
create policy "Allow public activity inserts"
  on public.pause_activity for insert
  to anon, authenticated
  with check (true);

drop policy if exists "Allow public activity reads" on public.pause_activity;
create policy "Allow public activity reads"
  on public.pause_activity for select
  to anon, authenticated
  using (true);

grant usage on schema public to anon, authenticated;
grant insert, select on public.pause_activity to anon, authenticated;
notify pgrst, 'reload schema';