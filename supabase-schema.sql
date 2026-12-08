-- Teacher Report AI — Supabase setup
-- Supabase Dashboard > SQL Editor > New query > Paste > Run

create table if not exists public.teacher_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.reports (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null default '',
  status text not null default 'draft',
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create index if not exists reports_user_updated_idx
on public.reports(user_id, updated_at desc);

alter table public.teacher_profiles enable row level security;
alter table public.reports enable row level security;

drop policy if exists "profile select own" on public.teacher_profiles;
drop policy if exists "profile insert own" on public.teacher_profiles;
drop policy if exists "profile update own" on public.teacher_profiles;
drop policy if exists "profile delete own" on public.teacher_profiles;

create policy "profile select own"
on public.teacher_profiles for select
to authenticated
using (auth.uid() = user_id);

create policy "profile insert own"
on public.teacher_profiles for insert
to authenticated
with check (auth.uid() = user_id);

create policy "profile update own"
on public.teacher_profiles for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "profile delete own"
on public.teacher_profiles for delete
to authenticated
using (auth.uid() = user_id);

drop policy if exists "reports select own" on public.reports;
drop policy if exists "reports insert own" on public.reports;
drop policy if exists "reports update own" on public.reports;
drop policy if exists "reports delete own" on public.reports;

create policy "reports select own"
on public.reports for select
to authenticated
using (auth.uid() = user_id);

create policy "reports insert own"
on public.reports for insert
to authenticated
with check (auth.uid() = user_id);

create policy "reports update own"
on public.reports for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "reports delete own"
on public.reports for delete
to authenticated
using (auth.uid() = user_id);


create table if not exists public.prompt_settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.prompt_settings enable row level security;

drop policy if exists "prompt settings select own" on public.prompt_settings;
drop policy if exists "prompt settings insert own" on public.prompt_settings;
drop policy if exists "prompt settings update own" on public.prompt_settings;
drop policy if exists "prompt settings delete own" on public.prompt_settings;

create policy "prompt settings select own"
on public.prompt_settings for select to authenticated
using (auth.uid() = user_id);

create policy "prompt settings insert own"
on public.prompt_settings for insert to authenticated
with check (auth.uid() = user_id);

create policy "prompt settings update own"
on public.prompt_settings for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "prompt settings delete own"
on public.prompt_settings for delete to authenticated
using (auth.uid() = user_id);