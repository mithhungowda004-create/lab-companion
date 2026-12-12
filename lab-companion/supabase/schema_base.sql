-- LAB COMPANION database. Run once in Supabase > SQL Editor.
create table if not exists programs (
  id uuid primary key default gen_random_uuid(),
  program_number int not null unique check (program_number between 1 and 999),
  title text not null,
  language text not null default 'C',
  description text not null default '',
  source_code text not null default '',
  is_reserved boolean not null default false,
  is_published boolean not null default false,
  updated_at timestamptz not null default now()
);
create table if not exists admins (user_id uuid primary key references auth.users(id) on delete cascade);

alter table programs enable row level security;
alter table admins enable row level security;

create policy "public reads published" on programs for select using (is_published);
create policy "admins read own row" on admins for select using (user_id = auth.uid());
create policy "admins manage programs" on programs for all
  using (exists (select 1 from admins a where a.user_id = auth.uid()))
  with check (exists (select 1 from admins a where a.user_id = auth.uid()));
