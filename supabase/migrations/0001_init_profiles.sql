-- Shared enum for CEFR levels, reused by profiles and the level test.
create type cefr_level as enum ('A1', 'A2', 'B1', 'B2', 'C1', 'C2');

create table profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  display_name text not null default '',
  native_language text,
  target_level cefr_level,
  interests text[] not null default '{}',
  timezone text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table profiles enable row level security;

create policy "profiles are viewable by owner"
  on profiles for select
  using (auth.uid() = id);

create policy "profiles are editable by owner"
  on profiles for update
  using (auth.uid() = id);

-- A profile row is created automatically for every new auth user so the app
-- only ever has to distinguish "profile incomplete" (display_name = '') from
-- "profile missing" never occurring.
create function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id)
  values (new.id);
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

create function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger profiles_set_updated_at
  before update on profiles
  for each row execute function public.set_updated_at();
