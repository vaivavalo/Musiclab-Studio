-- Copia documentale: già applicata al progetto Musiclab-Studio.
create table public.music_projects (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 120),
  state jsonb not null check (jsonb_typeof(state)='object' and octet_length(state::text)<2000000),
  updated_at timestamptz not null default now()
);
create index music_projects_owner_updated_idx on public.music_projects(user_id,updated_at desc);
alter table public.music_projects enable row level security;
revoke all on public.music_projects from anon, authenticated;
grant select,insert,update,delete on public.music_projects to authenticated;
create policy music_projects_select on public.music_projects for select to authenticated using ((select auth.uid())=user_id);
create policy music_projects_insert on public.music_projects for insert to authenticated with check ((select auth.uid())=user_id);
create policy music_projects_update on public.music_projects for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create policy music_projects_delete on public.music_projects for delete to authenticated using ((select auth.uid())=user_id);
