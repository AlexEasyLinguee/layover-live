-- Layover Live, étape 1 : comptes et profils.
-- À coller une seule fois dans Supabase : SQL Editor > New query > Run.
-- Peut être relancé sans risque (ne supprime aucune donnée).

create table if not exists public.profiles (
  id         uuid primary key references auth.users(id) on delete cascade,
  airline    text  not null default '' check (char_length(airline) <= 80),
  home       text  not null default '' check (char_length(home) <= 80),
  interests  jsonb not null default '[]'::jsonb check (jsonb_typeof(interests) = 'array' and octet_length(interests::text) <= 40000),
  network    jsonb not null default '[]'::jsonb check (jsonb_typeof(network)   = 'array' and octet_length(network::text)   <= 20000),
  stays      jsonb not null default '[]'::jsonb check (jsonb_typeof(stays)     = 'array' and octet_length(stays::text)     <= 40000),
  updated_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

-- Chaque utilisateur ne voit et ne modifie que sa propre ligne.
alter table public.profiles enable row level security;

drop policy if exists "profil: lire le sien"      on public.profiles;
drop policy if exists "profil: créer le sien"     on public.profiles;
drop policy if exists "profil: modifier le sien"  on public.profiles;
drop policy if exists "profil: supprimer le sien" on public.profiles;

create policy "profil: lire le sien"      on public.profiles for select to authenticated using ((select auth.uid()) = id);
create policy "profil: créer le sien"     on public.profiles for insert to authenticated with check ((select auth.uid()) = id);
create policy "profil: modifier le sien"  on public.profiles for update to authenticated using ((select auth.uid()) = id) with check ((select auth.uid()) = id);
create policy "profil: supprimer le sien" on public.profiles for delete to authenticated using ((select auth.uid()) = id);

revoke all on public.profiles from anon;
grant select, insert, update, delete on public.profiles to authenticated;

-- Bouton « Delete my account » : supprime le compte de l'appelant ; son profil part avec (on delete cascade).
create or replace function public.delete_my_account()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from auth.users where id = (select auth.uid());
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
