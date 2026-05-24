-- Declarative schema: public.profiles
-- The CLI computes the migration needed to make the database match this file.

create table public.profiles (
  id uuid primary key default uuid_generate_v4(),
  username text unique not null,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "profiles are viewable by everyone"
  on public.profiles for select
  using (true);
