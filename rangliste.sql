-- Weltweite Rangliste für Freekick Batu (im Supabase-Projekt unter "SQL Editor" einmal ausführen)
create table public.scores (
  id bigint generated always as identity primary key,
  n text not null check (char_length(btrim(n)) between 1 and 12),
  p integer not null check (p between 1 and 5000000),
  l text not null check (char_length(l) <= 20),
  created_at timestamptz not null default now()
);
create index scores_p on public.scores (p desc);
alter table public.scores enable row level security;
-- Alle dürfen lesen und eintragen, niemand darf über die Webseite ändern oder löschen
revoke all on public.scores from anon, authenticated;
grant select (id, n, p, l), insert (n, p, l) on public.scores to anon;
create policy lesen on public.scores for select to anon using (true);
create policy eintragen on public.scores for insert to anon with check (true);
