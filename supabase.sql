-- Spusť v Supabase: SQL Editor -> New query -> vlož -> Run.
-- Tabulka s výsledky žáků. Každý uživatel vidí a ukládá jen své vlastní řádky.

create table if not exists public.results (
  id         bigint generated always as identity primary key,
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  cont       text not null,
  scope      text not null,
  topics     text not null default '',
  mode       text not null,
  score      int  not null check (score >= 0),
  total      int  not null check (total > 0),
  created_at timestamptz not null default now(),
  check (score <= total)
);

create index if not exists results_user_idx on public.results (user_id, created_at desc);

alter table public.results enable row level security;

drop policy if exists "results_select_own" on public.results;
create policy "results_select_own" on public.results
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "results_insert_own" on public.results;
create policy "results_insert_own" on public.results
  for insert to authenticated with check (auth.uid() = user_id);

-- Úmyslně není povolen update ani delete.

grant select, insert on public.results to authenticated;
