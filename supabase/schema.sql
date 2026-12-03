-- Optional: cloud saves for CRAFTVERSE (not used by the current build; run in the Supabase SQL editor)
create table if not exists public.world_saves (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  world_id text not null,
  name text not null,
  meta jsonb not null default '{}',
  data jsonb not null default '{}',
  updated_at timestamptz not null default now(),
  unique (user_id, world_id)
);
alter table public.world_saves enable row level security;
create policy "own saves select" on public.world_saves for select using (auth.uid() = user_id);
create policy "own saves insert" on public.world_saves for insert with check (auth.uid() = user_id);
create policy "own saves update" on public.world_saves for update using (auth.uid() = user_id);
create policy "own saves delete" on public.world_saves for delete using (auth.uid() = user_id);
