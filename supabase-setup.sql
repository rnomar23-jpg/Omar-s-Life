create table public.app_docs (
  user_id uuid not null default auth.uid()
    references auth.users(id) on delete cascade,
  doc_id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, doc_id)
);

alter table public.app_docs enable row level security;

grant select, insert, update, delete
on table public.app_docs
to authenticated;

create policy "Users manage own docs"
on public.app_docs
for all
to authenticated
using (user_id = (select auth.uid()))
with check (user_id = (select auth.uid()));

alter publication supabase_realtime add table public.app_docs;
