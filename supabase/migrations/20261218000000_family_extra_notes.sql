-- Extra notes: anyone can leave more than one note in a family member's stocking.
-- Same open access as the other two tables: no sign-in.

create table if not exists public.family_extra_notes (
  id bigint generated always as identity primary key,
  recipient text not null check (recipient in ('katie','erika','taylor','dad','mom','hannah','carson')),
  body text not null check (char_length(body) between 1 and 280),
  created_at timestamptz not null default now()
);

alter table public.family_extra_notes enable row level security;

create policy "family can read extra notes" on public.family_extra_notes for select to anon, authenticated using (true);
create policy "family can add extra notes" on public.family_extra_notes for insert to anon, authenticated with check (true);
create policy "family can clear extra notes" on public.family_extra_notes for delete to anon, authenticated using (true);

grant select, insert, delete on public.family_extra_notes to anon, authenticated;
