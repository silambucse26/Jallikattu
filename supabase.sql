-- Run this once in Supabase Dashboard -> SQL Editor -> New query
create table if not exists public.runs (
  id bigint generated always as identity primary key,
  bull text not null,
  owner text not null default 'Guest',
  village text not null default '',
  breed text not null default '',
  fur text not null default '#13883b',
  pts integer not null default 0 check (pts >= 0 and pts <= 99999),
  m integer not null default 0 check (m >= 0 and m <= 1000),
  tm integer not null default 0 check (tm >= 0 and tm <= 999),
  win boolean not null default false,
  secs integer not null default 0 check (secs >= 0 and secs <= 36000),
  coins integer not null default 0 check (coins >= 0 and coins <= 99999),
  device text not null default 'desktop',
  played_at timestamptz not null default now()
);

create index if not exists runs_pts_idx on public.runs (pts desc, m desc);
create index if not exists runs_played_at_idx on public.runs (played_at desc);

alter table public.runs enable row level security;

-- Allow anyone playing the game to view the leaderboard and submit runs
drop policy if exists "Public read runs" on public.runs;
create policy "Public read runs"
  on public.runs for select
  using (true);

drop policy if exists "Public insert runs" on public.runs;
create policy "Public insert runs"
  on public.runs for insert
  with check (char_length(bull) between 1 and 24 and char_length(owner) <= 30);

drop policy if exists "Public delete runs" on public.runs;
create policy "Public delete runs"
  on public.runs for delete
  using (true);
