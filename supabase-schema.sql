-- World Flags Flashcards — cloud sync schema for Supabase
--
-- Run this once in your Supabase project's SQL editor (Project → SQL Editor → New query).
-- It creates the table the flashcards app reads/writes spaced-repetition progress to.
--
-- Security note: this app has no real login. "Who you are" is just a sync code you
-- type into the app's Sync settings panel — anyone who knows your sync code (and the
-- project's public anon key) can read or overwrite that row. That's an acceptable
-- tradeoff for a personal study-progress table, but don't reuse a sync code that's
-- meaningful/secret elsewhere, and don't store anything sensitive in this table.

create table if not exists public.flashcard_progress (
  sync_code        text not null,
  card_code        text not null,
  ease             numeric not null default 2.5,
  interval_days    numeric not null default 0,
  reps             integer not null default 0,
  due_at           timestamptz not null default now(),
  correct_count    integer not null default 0,
  wrong_count      integer not null default 0,
  last_reviewed_at timestamptz,
  updated_at       timestamptz not null default now(),
  primary key (sync_code, card_code)
);

alter table public.flashcard_progress enable row level security;

-- Anyone holding the project's anon public key can read/write any row (scoped only
-- by the sync_code they choose to query for). See the security note above.
drop policy if exists "flags anon select" on public.flashcard_progress;
create policy "flags anon select" on public.flashcard_progress
  for select using (true);

drop policy if exists "flags anon insert" on public.flashcard_progress;
create policy "flags anon insert" on public.flashcard_progress
  for insert with check (true);

drop policy if exists "flags anon update" on public.flashcard_progress;
create policy "flags anon update" on public.flashcard_progress
  for update using (true);
