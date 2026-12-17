-- Family stockings: shared data for the Christmas 2026 devotional activity.
-- No sign-in: anyone with the page link can read and write these two tables.

create table if not exists public.family_stockings (
  name text primary key check (name in ('katie','erika','taylor','dad','mom','hannah','carson')),
  color text not null check (color ~ '^#[0-9a-f]{6}$'),
  pattern int not null default 0 check (pattern between 0 and 2),
  updated_at timestamptz not null default now()
);

create table if not exists public.family_notes (
  recipient text primary key check (recipient in ('katie','erika','taylor','dad','mom','hannah','carson')),
  body text not null check (char_length(body) between 1 and 280),
  updated_at timestamptz not null default now()
);

alter table public.family_stockings enable row level security;
alter table public.family_notes enable row level security;

create policy "family can read stockings" on public.family_stockings for select to anon, authenticated using (true);
create policy "family can add stockings" on public.family_stockings for insert to anon, authenticated with check (true);
create policy "family can change stockings" on public.family_stockings for update to anon, authenticated using (true) with check (true);
create policy "family can clear stockings" on public.family_stockings for delete to anon, authenticated using (true);

create policy "family can read notes" on public.family_notes for select to anon, authenticated using (true);
create policy "family can add notes" on public.family_notes for insert to anon, authenticated with check (true);
create policy "family can change notes" on public.family_notes for update to anon, authenticated using (true) with check (true);
create policy "family can clear notes" on public.family_notes for delete to anon, authenticated using (true);

grant select, insert, update, delete on public.family_stockings, public.family_notes to anon, authenticated;
