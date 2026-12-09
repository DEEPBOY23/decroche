-- Décroché : à coller dans Supabase > SQL Editor > New query, puis "Run"
create table if not exists public.calls (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  t bigint not null,
  name text not null,
  domain text,
  sub text,
  stars smallint,
  cb bigint,
  ask text,
  phone text,
  contact text,
  email text,
  mto text,
  obs text,
  recap text,
  amel text,
  qa jsonb,
  pin bigint,
  outcome text,
  rdv boolean not null default false,
  del boolean not null default false,
  u bigint not null default 0,
  updated_at timestamptz not null default now()
);
alter table public.calls enable row level security;
create policy "Chacun ne voit que ses appels" on public.calls
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create or replace function public.calls_touch() returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end $$;
create trigger calls_touch before insert or update on public.calls
  for each row execute function public.calls_touch();
create index if not exists calls_user_updated on public.calls (user_id, updated_at);

-- Si la table existe déjà :
alter table public.calls add column if not exists stars smallint;
alter table public.calls add column if not exists cb bigint;
alter table public.calls add column if not exists ask text;
alter table public.calls add column if not exists phone text;
alter table public.calls add column if not exists contact text;
alter table public.calls add column if not exists email text;
alter table public.calls add column if not exists mto text;
alter table public.calls add column if not exists obs text;
alter table public.calls add column if not exists recap text;
alter table public.calls add column if not exists qa jsonb;
alter table public.calls add column if not exists amel text;
alter table public.calls add column if not exists pin bigint;
