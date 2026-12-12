-- انسخ هذا كله في Supabase > SQL Editor ثم اضغط Run
create table if not exists public.docs (
  col text not null,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (col, id)
);
alter table public.docs enable row level security;
drop policy if exists "signed in users manage docs" on public.docs;
create policy "signed in users manage docs" on public.docs
  for all to authenticated using (true) with check (true);
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.docs to authenticated;
notify pgrst, 'reload schema';
