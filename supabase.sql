-- Yalnızca bu uygulamaya ait quick_tasks tablosunu ve izinlerini kurar.
-- Supabase Dashboard > SQL Editor > New query > Run
begin;

create table if not exists public.quick_tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  title text not null check (char_length(btrim(title)) between 1 and 200),
  done boolean not null default false,
  created_at timestamptz not null default now()
);

create index if not exists quick_tasks_owner_date_idx
  on public.quick_tasks (user_id, created_at desc);

alter table public.quick_tasks enable row level security;
revoke all on public.quick_tasks from anon;
revoke all on public.quick_tasks from authenticated;
grant select, delete on public.quick_tasks to authenticated;
grant insert (user_id, title) on public.quick_tasks to authenticated;
grant update (done) on public.quick_tasks to authenticated;

drop policy if exists "quick_tasks_read_own" on public.quick_tasks;
create policy "quick_tasks_read_own" on public.quick_tasks
  for select to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "quick_tasks_insert_own" on public.quick_tasks;
create policy "quick_tasks_insert_own" on public.quick_tasks
  for insert to authenticated with check ((select auth.uid()) = user_id);

drop policy if exists "quick_tasks_update_own" on public.quick_tasks;
create policy "quick_tasks_update_own" on public.quick_tasks
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "quick_tasks_delete_own" on public.quick_tasks;
create policy "quick_tasks_delete_own" on public.quick_tasks
  for delete to authenticated using ((select auth.uid()) = user_id);

commit;
