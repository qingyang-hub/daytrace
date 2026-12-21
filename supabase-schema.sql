-- 在 Supabase Dashboard -> SQL Editor 中执行一次。
create table if not exists public.daytrace_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{"plans":[],"logs":{}}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.daytrace_data enable row level security;

drop policy if exists "Users can read their own Daytrace data" on public.daytrace_data;
create policy "Users can read their own Daytrace data"
  on public.daytrace_data for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own Daytrace data" on public.daytrace_data;
create policy "Users can insert their own Daytrace data"
  on public.daytrace_data for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own Daytrace data" on public.daytrace_data;
create policy "Users can update their own Daytrace data"
  on public.daytrace_data for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
